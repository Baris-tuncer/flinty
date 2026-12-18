import React, { createContext, useContext, useEffect, useState, useCallback } from 'react';
import { supabase } from '../lib/supabase';
import { useAuth } from './AuthContext';

interface UnreadContextType {
  unreadMessages: number;
  pendingRequests: number;
  pendingLikes: number;
  refreshCounts: () => void;
}

const UnreadContext = createContext<UnreadContextType>({
  unreadMessages: 0,
  pendingRequests: 0,
  pendingLikes: 0,
  refreshCounts: () => {},
});

export function UnreadProvider({ children }: { children: React.ReactNode }) {
  const { user } = useAuth();
  const [unreadMessages, setUnreadMessages] = useState(0);
  const [pendingRequests, setPendingRequests] = useState(0);
  const [pendingLikes, setPendingLikes] = useState(0);

  const fetchCounts = useCallback(async () => {
    if (!user?.id) return;

    // Get user's conversation IDs
    const { data: convos } = await supabase
      .from('conversations')
      .select('id')
      .or(`participant_1.eq.${user.id},participant_2.eq.${user.id}`);

    if (convos && convos.length > 0) {
      const convoIds = convos.map((c) => c.id);
      const { count } = await supabase
        .from('messages')
        .select('*', { count: 'exact', head: true })
        .in('conversation_id', convoIds)
        .neq('sender_id', user.id)
        .eq('is_read', false);
      setUnreadMessages(count ?? 0);
    } else {
      setUnreadMessages(0);
    }

    // Pending incoming requests
    const { count: reqCount } = await supabase
      .from('match_requests')
      .select('*', { count: 'exact', head: true })
      .eq('receiver_id', user.id)
      .eq('status', 'pending');
    setPendingRequests(reqCount ?? 0);

    // Likes received
    const { count: likesCount } = await supabase
      .from('likes')
      .select('*', { count: 'exact', head: true })
      .eq('liked_id', user.id);
    setPendingLikes(likesCount ?? 0);
  }, [user?.id]);

  useEffect(() => {
    fetchCounts();
  }, [fetchCounts]);

  // Realtime: messages, match requests, likes — single channel
  useEffect(() => {
    if (!user?.id) return;

    const channel = supabase
      .channel(`unread_${user.id}_${Date.now()}`)
      .on(
        'postgres_changes',
        { event: '*', schema: 'public', table: 'messages' },
        () => { fetchCounts(); }
      )
      .on(
        'postgres_changes',
        {
          event: '*',
          schema: 'public',
          table: 'match_requests',
          filter: `receiver_id=eq.${user.id}`,
        },
        () => { fetchCounts(); }
      )
      .on(
        'postgres_changes',
        {
          event: '*',
          schema: 'public',
          table: 'likes',
          filter: `liked_id=eq.${user.id}`,
        },
        () => { fetchCounts(); }
      )
      .subscribe();

    return () => { supabase.removeChannel(channel); };
  }, [user?.id, fetchCounts]);

  return (
    <UnreadContext.Provider value={{ unreadMessages, pendingRequests, pendingLikes, refreshCounts: fetchCounts }}>
      {children}
    </UnreadContext.Provider>
  );
}

export const useUnread = () => useContext(UnreadContext);
