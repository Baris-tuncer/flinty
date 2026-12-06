import React, { useState, useEffect, useCallback } from 'react';
import {
  View,
  Text,
  FlatList,
  StyleSheet,
  TouchableOpacity,
  Image,
  Alert,
  Modal,
  TextInput,
  RefreshControl,
  ActivityIndicator,
  ScrollView,
} from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { useRouter } from 'expo-router';
import {
  ArrowLeft,
  Search,
  Users,
  AlertTriangle,
  Shield,
  Ban,
  CheckCircle,
  Eye,
  MessageCircle,
  Bug,
} from 'lucide-react-native';
import {
  Colors,
  FontSize,
  FontWeight,
  BorderRadius,
  Spacing,
  Shadow,
} from '../../src/constants/theme';
import { supabase } from '../../src/lib/supabase';
import { useAuth } from '../../src/contexts/AuthContext';
import { Profile, UserBlockReport, ProblemReport } from '../../src/types/database';

type Tab = 'users' | 'reports' | 'problems';

interface ReportWithProfiles extends UserBlockReport {
  reporter: Profile | null;
  reported: Profile | null;
}

export default function AdminScreen() {
  const router = useRouter();
  const { profile: currentProfile, loading: authLoading } = useAuth();

  const [activeTab, setActiveTab] = useState<Tab>('users');
  const [users, setUsers] = useState<Profile[]>([]);
  const [reports, setReports] = useState<ReportWithProfiles[]>([]);
  const [loading, setLoading] = useState(true);
  const [refreshing, setRefreshing] = useState(false);
  const [searchQuery, setSearchQuery] = useState('');
  const [togglingUserId, setTogglingUserId] = useState<string | null>(null);
  const [selectedUser, setSelectedUser] = useState<Profile | null>(null);
  const [problemReports, setProblemReports] = useState<(ProblemReport & { reporter?: Profile })[]>([]);
  const [selectedProblem, setSelectedProblem] = useState<(ProblemReport & { reporter?: Profile }) | null>(null);
  const [updatingProblemId, setUpdatingProblemId] = useState<string | null>(null);

  const [seedUnreadCount, setSeedUnreadCount] = useState(0);

  const totalUsers = users.length;
  const activeUsers = users.filter((u) => u.is_active).length;
  const totalReports = reports.length;
  const openProblems = problemReports.filter((p) => p.status === 'open' || p.status === 'in_progress').length;

  const fetchUsers = useCallback(async () => {
    const { data, error } = await supabase
      .from('profiles')
      .select('*')
      .order('created_at', { ascending: false });

    if (!error && data) {
      setUsers(data as Profile[]);
    }
  }, []);

  const fetchReports = useCallback(async () => {
    const { data, error } = await supabase
      .from('user_blocks_reports')
      .select('*')
      .eq('action_type', 'report')
      .order('created_at', { ascending: false });

    if (!error && data) {
      const reportItems = data as UserBlockReport[];
      const reporterIds = [...new Set(reportItems.map((r) => r.reporter_id))];
      const reportedIds = [...new Set(reportItems.map((r) => r.reported_id))];
      const allIds = [...new Set([...reporterIds, ...reportedIds])];

      let profilesMap: Record<string, Profile> = {};
      if (allIds.length > 0) {
        const { data: profilesData } = await supabase
          .from('profiles')
          .select('*')
          .in('id', allIds);

        if (profilesData) {
          (profilesData as Profile[]).forEach((p) => {
            profilesMap[p.id] = p;
          });
        }
      }

      const enriched: ReportWithProfiles[] = reportItems.map((r) => ({
        ...r,
        reporter: profilesMap[r.reporter_id] ?? null,
        reported: profilesMap[r.reported_id] ?? null,
      }));

      setReports(enriched);
    }
  }, []);

  const fetchProblemReports = useCallback(async () => {
    const { data, error } = await supabase
      .from('problem_reports')
      .select('*')
      .order('created_at', { ascending: false });

    if (!error && data) {
      const items = data as ProblemReport[];
      const reporterIds = [...new Set(items.map((r) => r.reporter_id))];

      let profilesMap: Record<string, Profile> = {};
      if (reporterIds.length > 0) {
        const { data: profilesData } = await supabase
          .from('profiles')
          .select('*')
          .in('id', reporterIds);

        if (profilesData) {
          (profilesData as Profile[]).forEach((p) => {
            profilesMap[p.id] = p;
          });
        }
      }

      setProblemReports(
        items.map((r) => ({ ...r, reporter: profilesMap[r.reporter_id] }))
      );
    }
  }, []);

  const fetchSeedUnread = useCallback(async () => {
    const { data } = await supabase.rpc('get_seed_unread_count');
    if (typeof data === 'number') {
      setSeedUnreadCount(data);
    }
  }, []);

  const fetchData = useCallback(async () => {
    await Promise.all([fetchUsers(), fetchReports(), fetchProblemReports(), fetchSeedUnread()]);
  }, [fetchUsers, fetchReports, fetchProblemReports, fetchSeedUnread]);

  useEffect(() => {
    setLoading(true);
    fetchData().finally(() => setLoading(false));
  }, [fetchData]);

  const handleRefresh = useCallback(async () => {
    setRefreshing(true);
    await fetchData();
    setRefreshing(false);
  }, [fetchData]);

  const handleToggleActive = useCallback(
    async (userId: string, currentIsActive: boolean) => {
      const newStatus = !currentIsActive;
      const actionLabel = newStatus ? 'activate' : 'deactivate';

      Alert.alert(
        `${newStatus ? 'Activate' : 'Deactivate'} User`,
        `Are you sure you want to ${actionLabel} this user?`,
        [
          { text: 'Cancel', style: 'cancel' },
          {
            text: newStatus ? 'Activate' : 'Deactivate',
            style: newStatus ? 'default' : 'destructive',
            onPress: async () => {
              setTogglingUserId(userId);
              const { error } = await supabase
                .from('profiles')
                .update({ is_active: newStatus })
                .eq('id', userId);

              if (error) {
                Alert.alert('Error', 'Failed to update user status.');
              } else {
                setUsers((prev) =>
                  prev.map((u) =>
                    u.id === userId ? { ...u, is_active: newStatus } : u
                  )
                );
              }
              setTogglingUserId(null);
            },
          },
        ]
      );
    },
    []
  );

  const filteredUsers = users.filter((u) => {
    if (!searchQuery.trim()) return true;
    const query = searchQuery.toLowerCase();
    const nameMatch = u.full_name.toLowerCase().includes(query);
    const emailMatch = u.email ? u.email.toLowerCase().includes(query) : false;
    return nameMatch || emailMatch;
  });

  const formatDate = (dateStr: string): string => {
    const date = new Date(dateStr);
    const day = date.getDate().toString().padStart(2, '0');
    const month = (date.getMonth() + 1).toString().padStart(2, '0');
    const year = date.getFullYear();
    return `${day}/${month}/${year}`;
  };

  const formatReasonLabel = (reason: string | null): string => {
    if (!reason) return 'No reason provided';
    return reason
      .split('_')
      .map((word) => word.charAt(0).toUpperCase() + word.slice(1))
      .join(' ');
  };

  if (authLoading) {
    return (
      <SafeAreaView style={styles.container}>
        <View style={styles.centeredContainer}>
          <ActivityIndicator size="large" color={Colors.accent} />
        </View>
      </SafeAreaView>
    );
  }

  if (!currentProfile?.is_admin) {
    return (
      <SafeAreaView style={styles.container}>
        <View style={styles.accessDeniedHeader}>
          <TouchableOpacity
            style={styles.backButton}
            onPress={() => router.replace('/(tabs)/profile')}
          >
            <ArrowLeft size={24} color={Colors.textPrimary} strokeWidth={1.5} />
          </TouchableOpacity>
        </View>
        <View style={styles.centeredContainer}>
          <Shield size={48} color={Colors.textTertiary} strokeWidth={1} />
          <Text style={styles.accessDeniedTitle}>Access Denied</Text>
          <Text style={styles.accessDeniedSubtitle}>
            You do not have administrator privileges to view this page.
          </Text>
        </View>
      </SafeAreaView>
    );
  }

  const renderUserCard = ({ item }: { item: Profile }) => {
    const isToggling = togglingUserId === item.id;

    return (
      <View style={styles.userCard}>
        <View style={styles.userCardRow}>
          {item.photo_urls && item.photo_urls.length > 0 ? (
            <Image
              source={{ uri: item.photo_urls[0] }}
              style={styles.userPhoto}
              resizeMode="cover"
            />
          ) : (
            <View style={[styles.userPhoto, styles.userPhotoPlaceholder]}>
              <Users size={18} color={Colors.textTertiary} strokeWidth={1.5} />
            </View>
          )}

          <View style={styles.userInfo}>
            <View style={styles.userNameRow}>
              <Text style={styles.userName} numberOfLines={1}>
                {item.full_name}
              </Text>
              <View
                style={[
                  styles.statusBadge,
                  item.is_active
                    ? styles.statusBadgeActive
                    : styles.statusBadgeInactive,
                ]}
              >
                <Text
                  style={[
                    styles.statusBadgeText,
                    item.is_active
                      ? styles.statusTextActive
                      : styles.statusTextInactive,
                  ]}
                >
                  {item.is_active ? 'Active' : 'Inactive'}
                </Text>
              </View>
            </View>

            <Text style={styles.userEmail} numberOfLines={1}>
              {item.email ?? 'No email'}
            </Text>

            <View style={styles.userMeta}>
              <Text style={styles.userMetaText}>
                {item.gender ? item.gender.charAt(0).toUpperCase() + item.gender.slice(1).replace(/_/g, ' ') : 'N/A'}
              </Text>
              <View style={styles.metaDot} />
              <Text style={styles.userMetaText}>
                {item.city_name}, {item.country_code}
              </Text>
              <View style={styles.metaDot} />
              <Text style={styles.userMetaText}>
                {formatDate(item.created_at)}
              </Text>
            </View>
          </View>
        </View>

        <View style={styles.userCardActions}>
          <TouchableOpacity
            style={styles.viewButton}
            onPress={() => setSelectedUser(item)}
          >
            <Eye size={16} color={Colors.accent} strokeWidth={1.5} />
            <Text style={styles.viewButtonText}>View</Text>
          </TouchableOpacity>

          <TouchableOpacity
            style={[
              styles.toggleButton,
              item.is_active
                ? styles.toggleButtonDeactivate
                : styles.toggleButtonActivate,
            ]}
            onPress={() => handleToggleActive(item.id, item.is_active)}
            disabled={isToggling}
          >
            {isToggling ? (
              <ActivityIndicator
                size="small"
                color={item.is_active ? Colors.destructive : Colors.success}
              />
            ) : item.is_active ? (
              <>
                <Ban size={14} color={Colors.destructive} strokeWidth={1.5} />
                <Text style={styles.toggleButtonDeactivateText}>
                  Deactivate
                </Text>
              </>
            ) : (
              <>
                <CheckCircle
                  size={14}
                  color={Colors.success}
                  strokeWidth={1.5}
                />
                <Text style={styles.toggleButtonActivateText}>Activate</Text>
              </>
            )}
          </TouchableOpacity>
        </View>
      </View>
    );
  };

  const renderReportCard = ({ item }: { item: ReportWithProfiles }) => {
    return (
      <View style={styles.reportCard}>
        <View style={styles.reportHeader}>
          <AlertTriangle
            size={16}
            color={Colors.warning}
            strokeWidth={1.5}
          />
          <Text style={styles.reportReason}>
            {formatReasonLabel(item.reason)}
          </Text>
          <Text style={styles.reportDate}>{formatDate(item.created_at)}</Text>
        </View>

        <View style={styles.reportParties}>
          <View style={styles.reportParty}>
            <Text style={styles.reportPartyLabel}>Reporter</Text>
            <View style={styles.reportPartyRow}>
              {item.reporter?.photo_urls && item.reporter.photo_urls.length > 0 ? (
                <Image
                  source={{ uri: item.reporter.photo_urls[0] }}
                  style={styles.reportPartyPhoto}
                />
              ) : (
                <View
                  style={[
                    styles.reportPartyPhoto,
                    styles.userPhotoPlaceholder,
                  ]}
                >
                  <Users
                    size={10}
                    color={Colors.textTertiary}
                    strokeWidth={1.5}
                  />
                </View>
              )}
              <Text style={styles.reportPartyName} numberOfLines={1}>
                {item.reporter?.full_name ?? 'Unknown'}
              </Text>
            </View>
          </View>

          <View style={styles.reportArrow}>
            <Text style={styles.reportArrowText}>reported</Text>
          </View>

          <View style={styles.reportParty}>
            <Text style={styles.reportPartyLabel}>Reported</Text>
            <View style={styles.reportPartyRow}>
              {item.reported?.photo_urls && item.reported.photo_urls.length > 0 ? (
                <Image
                  source={{ uri: item.reported.photo_urls[0] }}
                  style={styles.reportPartyPhoto}
                />
              ) : (
                <View
                  style={[
                    styles.reportPartyPhoto,
                    styles.userPhotoPlaceholder,
                  ]}
                >
                  <Users
                    size={10}
                    color={Colors.textTertiary}
                    strokeWidth={1.5}
                  />
                </View>
              )}
              <Text style={styles.reportPartyName} numberOfLines={1}>
                {item.reported?.full_name ?? 'Unknown'}
              </Text>
            </View>
          </View>
        </View>

        {item.details ? (
          <View style={styles.reportDetails}>
            <Text style={styles.reportDetailsLabel}>Details</Text>
            <Text style={styles.reportDetailsText}>{item.details}</Text>
          </View>
        ) : null}
      </View>
    );
  };

  const handleUpdateProblemStatus = async (
    problemId: string,
    newStatus: 'open' | 'in_progress' | 'resolved' | 'closed'
  ) => {
    setUpdatingProblemId(problemId);
    const { error } = await supabase
      .from('problem_reports')
      .update({ status: newStatus })
      .eq('id', problemId);

    if (error) {
      Alert.alert('Error', 'Failed to update status.');
    } else {
      setProblemReports((prev) =>
        prev.map((p) => (p.id === problemId ? { ...p, status: newStatus } : p))
      );
      if (selectedProblem?.id === problemId) {
        setSelectedProblem((prev) => prev ? { ...prev, status: newStatus } : null);
      }
    }
    setUpdatingProblemId(null);
  };

  const getStatusColor = (status: string) => {
    switch (status) {
      case 'open': return Colors.warning;
      case 'in_progress': return Colors.accent;
      case 'resolved': return Colors.success;
      case 'closed': return Colors.textTertiary;
      default: return Colors.textTertiary;
    }
  };

  const getStatusBg = (status: string) => {
    switch (status) {
      case 'open': return '#FFF7ED';
      case 'in_progress': return Colors.accentLight;
      case 'resolved': return '#ECFDF5';
      case 'closed': return Colors.surface;
      default: return Colors.surface;
    }
  };

  const getCategoryLabel = (cat: string) => {
    switch (cat) {
      case 'bug': return 'Bug';
      case 'account_issue': return 'Account';
      case 'feature_request': return 'Feature';
      case 'other': return 'Other';
      default: return cat;
    }
  };

  const renderProblemCard = ({ item }: { item: ProblemReport & { reporter?: Profile } }) => (
    <TouchableOpacity
      style={styles.reportCard}
      onPress={() => setSelectedProblem(item)}
      activeOpacity={0.7}
    >
      <View style={styles.reportHeader}>
        <Bug size={16} color={Colors.accent} strokeWidth={1.5} />
        <Text style={styles.reportReason}>{getCategoryLabel(item.category)}</Text>
        <View style={{ flex: 1 }} />
        <View style={[styles.statusBadge, { backgroundColor: getStatusBg(item.status) }]}>
          <Text style={[styles.statusBadgeText, { color: getStatusColor(item.status) }]}>
            {item.status.replace('_', ' ')}
          </Text>
        </View>
      </View>

      <Text style={styles.problemTitle} numberOfLines={1}>{item.title}</Text>
      <Text style={styles.problemDesc} numberOfLines={2}>{item.description}</Text>

      <View style={styles.problemFooter}>
        <Text style={styles.reportDate}>
          {item.reporter?.full_name ?? 'Unknown'}
        </Text>
        <Text style={styles.reportDate}>{formatDate(item.created_at)}</Text>
      </View>
    </TouchableOpacity>
  );

  const renderProblemDetail = () => {
    if (!selectedProblem) return null;

    const statuses: Array<'open' | 'in_progress' | 'resolved' | 'closed'> = [
      'open', 'in_progress', 'resolved', 'closed',
    ];

    return (
      <Modal
        visible={!!selectedProblem}
        animationType="slide"
        presentationStyle="pageSheet"
      >
        <SafeAreaView style={styles.modalContainer}>
          <View style={styles.modalHeader}>
            <Text style={styles.modalTitle}>Problem Details</Text>
            <TouchableOpacity onPress={() => setSelectedProblem(null)}>
              <Text style={styles.modalDoneText}>Done</Text>
            </TouchableOpacity>
          </View>

          <ScrollView
            style={styles.modalScroll}
            contentContainerStyle={styles.modalScrollContent}
            showsVerticalScrollIndicator={false}
          >
            <View style={styles.detailSection}>
              <DetailRow label="Category" value={getCategoryLabel(selectedProblem.category)} />
              <DetailRow label="Status" value={selectedProblem.status.replace('_', ' ')} />
              <DetailRow label="Reporter" value={selectedProblem.reporter?.full_name ?? 'Unknown'} />
              <DetailRow label="Email" value={selectedProblem.reporter?.email ?? 'N/A'} />
              <DetailRow label="Date" value={formatDate(selectedProblem.created_at)} />
              <DetailRow label="Subject" value={selectedProblem.title} />
              <DetailRow label="Description" value={selectedProblem.description} />
            </View>

            <Text style={styles.problemStatusTitle}>Update Status</Text>
            <View style={styles.problemStatusRow}>
              {statuses.map((s) => (
                <TouchableOpacity
                  key={s}
                  style={[
                    styles.problemStatusBtn,
                    { borderColor: getStatusColor(s) },
                    selectedProblem.status === s && { backgroundColor: getStatusBg(s) },
                  ]}
                  onPress={() => handleUpdateProblemStatus(selectedProblem.id, s)}
                  disabled={updatingProblemId === selectedProblem.id}
                >
                  <Text
                    style={[
                      styles.problemStatusBtnText,
                      { color: getStatusColor(s) },
                    ]}
                  >
                    {s.replace('_', ' ')}
                  </Text>
                </TouchableOpacity>
              ))}
            </View>
          </ScrollView>
        </SafeAreaView>
      </Modal>
    );
  };

  const renderUserDetail = () => {
    if (!selectedUser) return null;

    return (
      <Modal
        visible={!!selectedUser}
        animationType="slide"
        presentationStyle="pageSheet"
      >
        <SafeAreaView style={styles.modalContainer}>
          <View style={styles.modalHeader}>
            <Text style={styles.modalTitle}>User Details</Text>
            <TouchableOpacity onPress={() => setSelectedUser(null)}>
              <Text style={styles.modalDoneText}>Done</Text>
            </TouchableOpacity>
          </View>

          <ScrollView
            style={styles.modalScroll}
            contentContainerStyle={styles.modalScrollContent}
            showsVerticalScrollIndicator={false}
          >
            <View style={styles.modalPhotoSection}>
              {selectedUser.photo_urls && selectedUser.photo_urls.length > 0 ? (
                <Image
                  source={{ uri: selectedUser.photo_urls[0] }}
                  style={styles.modalMainPhoto}
                  resizeMode="cover"
                />
              ) : (
                <View
                  style={[
                    styles.modalMainPhoto,
                    styles.userPhotoPlaceholder,
                  ]}
                >
                  <Users
                    size={32}
                    color={Colors.textTertiary}
                    strokeWidth={1}
                  />
                </View>
              )}

              <View
                style={[
                  styles.statusBadge,
                  selectedUser.is_active
                    ? styles.statusBadgeActive
                    : styles.statusBadgeInactive,
                  { marginTop: Spacing.md },
                ]}
              >
                <Text
                  style={[
                    styles.statusBadgeText,
                    selectedUser.is_active
                      ? styles.statusTextActive
                      : styles.statusTextInactive,
                  ]}
                >
                  {selectedUser.is_active ? 'Active' : 'Inactive'}
                </Text>
              </View>
            </View>

            <View style={styles.detailSection}>
              <DetailRow label="Full Name" value={selectedUser.full_name} />
              <DetailRow label="Email" value={selectedUser.email ?? 'N/A'} />
              <DetailRow
                label="Gender"
                value={selectedUser.gender ? selectedUser.gender.charAt(0).toUpperCase() + selectedUser.gender.slice(1).replace(/_/g, ' ') : 'N/A'}
              />
              <DetailRow
                label="Date of Birth"
                value={formatDate(selectedUser.date_of_birth)}
              />
              <DetailRow
                label="Origin"
                value={`${selectedUser.city_name}, ${selectedUser.country_code}`}
              />
              <DetailRow
                label="Current Location"
                value={`${selectedUser.current_city_name}, ${selectedUser.current_country_code}`}
              />
              <DetailRow
                label="Bio"
                value={selectedUser.bio || 'No bio'}
              />
              <DetailRow
                label="Premium"
                value={selectedUser.is_premium ? 'Yes' : 'No'}
              />
              <DetailRow
                label="Onboarded"
                value={selectedUser.is_onboarded ? 'Yes' : 'No'}
              />
              <DetailRow
                label="Admin"
                value={selectedUser.is_admin ? 'Yes' : 'No'}
              />
              <DetailRow
                label="Language"
                value={selectedUser.interface_language}
              />
              <DetailRow
                label="Created"
                value={formatDate(selectedUser.created_at)}
              />
              <DetailRow
                label="Updated"
                value={formatDate(selectedUser.updated_at)}
              />
            </View>

            {selectedUser.photo_urls && selectedUser.photo_urls.length > 1 && (
              <View style={styles.detailPhotosSection}>
                <Text style={styles.detailPhotosTitle}>All Photos</Text>
                <ScrollView
                  horizontal
                  showsHorizontalScrollIndicator={false}
                  style={styles.detailPhotosScroll}
                >
                  {selectedUser.photo_urls.map((url, i) => (
                    <Image
                      key={i}
                      source={{ uri: url }}
                      style={styles.detailPhoto}
                      resizeMode="cover"
                    />
                  ))}
                </ScrollView>
              </View>
            )}

            <TouchableOpacity
              style={[
                styles.modalActionButton,
                selectedUser.is_active
                  ? styles.modalDeactivateButton
                  : styles.modalActivateButton,
              ]}
              onPress={() => {
                handleToggleActive(selectedUser.id, selectedUser.is_active);
                setSelectedUser(null);
              }}
            >
              {selectedUser.is_active ? (
                <Ban size={18} color={Colors.white} strokeWidth={1.5} />
              ) : (
                <CheckCircle
                  size={18}
                  color={Colors.white}
                  strokeWidth={1.5}
                />
              )}
              <Text style={styles.modalActionButtonText}>
                {selectedUser.is_active ? 'Deactivate User' : 'Activate User'}
              </Text>
            </TouchableOpacity>
          </ScrollView>
        </SafeAreaView>
      </Modal>
    );
  };

  return (
    <SafeAreaView style={styles.container}>
      {/* Header */}
      <View style={styles.header}>
        <TouchableOpacity
          style={styles.backButton}
          onPress={() => router.replace('/(tabs)/profile')}
        >
          <ArrowLeft size={24} color={Colors.textPrimary} strokeWidth={1.5} />
        </TouchableOpacity>
        <Text style={styles.headerTitle}>Admin Panel</Text>
        <View style={styles.headerSpacer} />
      </View>

      {/* Stats Bar */}
      <View style={styles.statsBar}>
        <View style={styles.statItem}>
          <View style={styles.statIconWrap}>
            <Users size={16} color={Colors.accent} strokeWidth={1.5} />
          </View>
          <View>
            <Text style={styles.statValue}>{totalUsers}</Text>
            <Text style={styles.statLabel}>Total Users</Text>
          </View>
        </View>

        <View style={styles.statDivider} />

        <View style={styles.statItem}>
          <View
            style={[styles.statIconWrap, { backgroundColor: '#ECFDF5' }]}
          >
            <CheckCircle size={16} color={Colors.success} strokeWidth={1.5} />
          </View>
          <View>
            <Text style={styles.statValue}>{activeUsers}</Text>
            <Text style={styles.statLabel}>Active</Text>
          </View>
        </View>

        <View style={styles.statDivider} />

        <View style={styles.statItem}>
          <View
            style={[styles.statIconWrap, { backgroundColor: '#FFF7ED' }]}
          >
            <AlertTriangle
              size={16}
              color={Colors.warning}
              strokeWidth={1.5}
            />
          </View>
          <View>
            <Text style={styles.statValue}>{totalReports}</Text>
            <Text style={styles.statLabel}>Reports</Text>
          </View>
        </View>
      </View>

      {/* Seed Messages Card */}
      <TouchableOpacity
        style={styles.seedMessagesCard}
        onPress={() => router.push('/admin/messages' as any)}
        activeOpacity={0.7}
      >
        <View style={styles.seedMessagesIcon}>
          <MessageCircle size={20} color={Colors.accent} strokeWidth={1.5} />
        </View>
        <View style={styles.seedMessagesInfo}>
          <Text style={styles.seedMessagesTitle}>Seed Messages</Text>
          <Text style={styles.seedMessagesSubtitle}>
            {seedUnreadCount > 0
              ? `${seedUnreadCount} unread message${seedUnreadCount > 1 ? 's' : ''}`
              : 'Manage seed profile conversations'}
          </Text>
        </View>
        {seedUnreadCount > 0 && (
          <View style={styles.seedUnreadBadge}>
            <Text style={styles.seedUnreadText}>{seedUnreadCount}</Text>
          </View>
        )}
      </TouchableOpacity>

      {/* Search Bar */}
      <View style={styles.searchContainer}>
        <View style={styles.searchBar}>
          <Search size={18} color={Colors.textTertiary} strokeWidth={1.5} />
          <TextInput
            style={styles.searchInput}
            placeholder="Search by name or email..."
            placeholderTextColor={Colors.textTertiary}
            value={searchQuery}
            onChangeText={setSearchQuery}
            autoCapitalize="none"
            autoCorrect={false}
          />
          {searchQuery.length > 0 && (
            <TouchableOpacity onPress={() => setSearchQuery('')}>
              <Text style={styles.searchClear}>Clear</Text>
            </TouchableOpacity>
          )}
        </View>
      </View>

      {/* Tab Switcher */}
      <View style={styles.tabs}>
        <TouchableOpacity
          style={[styles.tab, activeTab === 'users' && styles.tabActive]}
          onPress={() => setActiveTab('users')}
        >
          <Users
            size={16}
            color={
              activeTab === 'users' ? Colors.white : Colors.textSecondary
            }
            strokeWidth={1.5}
          />
          <Text
            style={[
              styles.tabText,
              activeTab === 'users' && styles.tabTextActive,
            ]}
          >
            Users ({filteredUsers.length})
          </Text>
        </TouchableOpacity>
        <TouchableOpacity
          style={[styles.tab, activeTab === 'reports' && styles.tabActive]}
          onPress={() => setActiveTab('reports')}
        >
          <AlertTriangle
            size={16}
            color={
              activeTab === 'reports' ? Colors.white : Colors.textSecondary
            }
            strokeWidth={1.5}
          />
          <Text
            style={[
              styles.tabText,
              activeTab === 'reports' && styles.tabTextActive,
            ]}
          >
            Reports ({totalReports})
          </Text>
        </TouchableOpacity>
        <TouchableOpacity
          style={[styles.tab, activeTab === 'problems' && styles.tabActive]}
          onPress={() => setActiveTab('problems')}
        >
          <Bug
            size={16}
            color={
              activeTab === 'problems' ? Colors.white : Colors.textSecondary
            }
            strokeWidth={1.5}
          />
          <Text
            style={[
              styles.tabText,
              activeTab === 'problems' && styles.tabTextActive,
            ]}
          >
            Problems ({openProblems})
          </Text>
        </TouchableOpacity>
      </View>

      {/* Content */}
      {loading ? (
        <View style={styles.centeredContainer}>
          <ActivityIndicator size="large" color={Colors.accent} />
        </View>
      ) : activeTab === 'problems' ? (
        <FlatList
          data={problemReports}
          keyExtractor={(item) => item.id}
          renderItem={renderProblemCard}
          contentContainerStyle={styles.listContent}
          showsVerticalScrollIndicator={false}
          refreshControl={
            <RefreshControl
              refreshing={refreshing}
              onRefresh={handleRefresh}
              tintColor={Colors.accent}
            />
          }
          ListEmptyComponent={
            <View style={styles.emptyContainer}>
              <Bug size={40} color={Colors.textTertiary} strokeWidth={1} />
              <Text style={styles.emptyTitle}>No problems reported</Text>
              <Text style={styles.emptySubtitle}>
                No problem reports have been submitted yet.
              </Text>
            </View>
          }
        />
      ) : activeTab === 'users' ? (
        <FlatList
          data={filteredUsers}
          keyExtractor={(item) => item.id}
          renderItem={renderUserCard}
          contentContainerStyle={styles.listContent}
          showsVerticalScrollIndicator={false}
          refreshControl={
            <RefreshControl
              refreshing={refreshing}
              onRefresh={handleRefresh}
              tintColor={Colors.accent}
            />
          }
          ListEmptyComponent={
            <View style={styles.emptyContainer}>
              <Users size={40} color={Colors.textTertiary} strokeWidth={1} />
              <Text style={styles.emptyTitle}>No users found</Text>
              <Text style={styles.emptySubtitle}>
                {searchQuery
                  ? 'Try a different search term.'
                  : 'No registered users yet.'}
              </Text>
            </View>
          }
        />
      ) : (
        <FlatList
          data={reports}
          keyExtractor={(item) => item.id}
          renderItem={renderReportCard}
          contentContainerStyle={styles.listContent}
          showsVerticalScrollIndicator={false}
          refreshControl={
            <RefreshControl
              refreshing={refreshing}
              onRefresh={handleRefresh}
              tintColor={Colors.accent}
            />
          }
          ListEmptyComponent={
            <View style={styles.emptyContainer}>
              <Shield size={40} color={Colors.textTertiary} strokeWidth={1} />
              <Text style={styles.emptyTitle}>No reports</Text>
              <Text style={styles.emptySubtitle}>
                No user reports have been submitted yet.
              </Text>
            </View>
          }
        />
      )}

      {/* User Detail Modal */}
      {renderUserDetail()}
      {/* Problem Detail Modal */}
      {renderProblemDetail()}
    </SafeAreaView>
  );
}

function DetailRow({ label, value }: { label: string; value: string }) {
  return (
    <View style={styles.detailRow}>
      <Text style={styles.detailLabel}>{label}</Text>
      <Text style={styles.detailValue}>{value}</Text>
    </View>
  );
}

const styles = StyleSheet.create({
  container: {
    flex: 1,
    backgroundColor: Colors.background,
  },
  centeredContainer: {
    flex: 1,
    alignItems: 'center',
    justifyContent: 'center',
    padding: Spacing.xxxl,
  },
  accessDeniedHeader: {
    paddingHorizontal: Spacing.lg,
    paddingTop: Spacing.md,
    paddingBottom: Spacing.md,
  },
  accessDeniedTitle: {
    fontSize: FontSize.xl,
    fontWeight: FontWeight.bold,
    color: Colors.textPrimary,
    marginTop: Spacing.xl,
    textAlign: 'center',
  },
  accessDeniedSubtitle: {
    fontSize: FontSize.md,
    color: Colors.textSecondary,
    textAlign: 'center',
    marginTop: Spacing.sm,
    lineHeight: 22,
  },
  header: {
    flexDirection: 'row',
    alignItems: 'center',
    paddingHorizontal: Spacing.lg,
    paddingTop: Spacing.md,
    paddingBottom: Spacing.md,
  },
  backButton: {
    width: 40,
    height: 40,
    alignItems: 'center',
    justifyContent: 'center',
  },
  headerTitle: {
    flex: 1,
    fontSize: FontSize.xl,
    fontWeight: FontWeight.bold,
    color: Colors.textPrimary,
    textAlign: 'center',
  },
  headerSpacer: {
    width: 40,
  },
  seedMessagesCard: {
    flexDirection: 'row',
    alignItems: 'center',
    marginHorizontal: Spacing.lg,
    marginTop: Spacing.md,
    backgroundColor: Colors.accentLight,
    borderRadius: BorderRadius.lg,
    padding: Spacing.lg,
    borderWidth: 1,
    borderColor: '#FBCFE8',
    gap: Spacing.md,
  },
  seedMessagesIcon: {
    width: 40,
    height: 40,
    borderRadius: BorderRadius.md,
    backgroundColor: Colors.white,
    alignItems: 'center',
    justifyContent: 'center',
  },
  seedMessagesInfo: {
    flex: 1,
  },
  seedMessagesTitle: {
    fontSize: FontSize.md,
    fontWeight: FontWeight.semibold,
    color: Colors.textPrimary,
  },
  seedMessagesSubtitle: {
    fontSize: FontSize.sm,
    color: Colors.textSecondary,
    marginTop: 1,
  },
  seedUnreadBadge: {
    backgroundColor: Colors.accent,
    borderRadius: BorderRadius.full,
    minWidth: 24,
    height: 24,
    alignItems: 'center',
    justifyContent: 'center',
    paddingHorizontal: Spacing.xs,
  },
  seedUnreadText: {
    fontSize: FontSize.xs,
    fontWeight: FontWeight.bold,
    color: Colors.white,
  },
  statsBar: {
    flexDirection: 'row',
    marginHorizontal: Spacing.lg,
    backgroundColor: Colors.white,
    borderRadius: BorderRadius.lg,
    padding: Spacing.lg,
    borderWidth: 1,
    borderColor: Colors.border,
    ...Shadow.sm,
  },
  statItem: {
    flex: 1,
    flexDirection: 'row',
    alignItems: 'center',
    gap: Spacing.sm,
  },
  statIconWrap: {
    width: 36,
    height: 36,
    borderRadius: BorderRadius.md,
    backgroundColor: Colors.accentLight,
    alignItems: 'center',
    justifyContent: 'center',
  },
  statValue: {
    fontSize: FontSize.lg,
    fontWeight: FontWeight.bold,
    color: Colors.textPrimary,
  },
  statLabel: {
    fontSize: FontSize.xs,
    color: Colors.textSecondary,
    marginTop: 1,
  },
  statDivider: {
    width: 1,
    backgroundColor: Colors.border,
    marginHorizontal: Spacing.sm,
  },
  searchContainer: {
    paddingHorizontal: Spacing.lg,
    paddingTop: Spacing.lg,
    paddingBottom: Spacing.sm,
  },
  searchBar: {
    flexDirection: 'row',
    alignItems: 'center',
    backgroundColor: Colors.surface,
    borderRadius: BorderRadius.md,
    paddingHorizontal: Spacing.md,
    height: 44,
    gap: Spacing.sm,
  },
  searchInput: {
    flex: 1,
    fontSize: FontSize.md,
    color: Colors.textPrimary,
    height: 44,
  },
  searchClear: {
    fontSize: FontSize.sm,
    color: Colors.accent,
    fontWeight: FontWeight.medium,
  },
  tabs: {
    flexDirection: 'row',
    paddingHorizontal: Spacing.lg,
    gap: Spacing.sm,
    marginTop: Spacing.sm,
    marginBottom: Spacing.md,
  },
  tab: {
    flex: 1,
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'center',
    gap: Spacing.xs,
    paddingVertical: Spacing.sm,
    borderRadius: BorderRadius.full,
    backgroundColor: Colors.surface,
  },
  tabActive: {
    backgroundColor: Colors.textPrimary,
  },
  tabText: {
    fontSize: FontSize.sm,
    fontWeight: FontWeight.medium,
    color: Colors.textSecondary,
  },
  tabTextActive: {
    color: Colors.white,
  },
  listContent: {
    padding: Spacing.lg,
    paddingTop: Spacing.sm,
    flexGrow: 1,
  },
  userCard: {
    backgroundColor: Colors.white,
    borderRadius: BorderRadius.lg,
    borderWidth: 1,
    borderColor: Colors.border,
    marginBottom: Spacing.md,
    overflow: 'hidden',
    ...Shadow.sm,
  },
  userCardRow: {
    flexDirection: 'row',
    padding: Spacing.md,
  },
  userPhoto: {
    width: 52,
    height: 52,
    borderRadius: BorderRadius.full,
    backgroundColor: Colors.surface,
  },
  userPhotoPlaceholder: {
    alignItems: 'center',
    justifyContent: 'center',
  },
  userInfo: {
    flex: 1,
    marginLeft: Spacing.md,
    justifyContent: 'center',
  },
  userNameRow: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: Spacing.sm,
    marginBottom: 2,
  },
  userName: {
    fontSize: FontSize.md,
    fontWeight: FontWeight.semibold,
    color: Colors.textPrimary,
    flex: 1,
  },
  statusBadge: {
    paddingHorizontal: Spacing.sm,
    paddingVertical: 3,
    borderRadius: BorderRadius.full,
  },
  statusBadgeActive: {
    backgroundColor: '#ECFDF5',
  },
  statusBadgeInactive: {
    backgroundColor: '#FEF2F2',
  },
  statusBadgeText: {
    fontSize: FontSize.xs,
    fontWeight: FontWeight.medium,
  },
  statusTextActive: {
    color: Colors.success,
  },
  statusTextInactive: {
    color: Colors.destructive,
  },
  userEmail: {
    fontSize: FontSize.sm,
    color: Colors.textSecondary,
    marginBottom: Spacing.xs,
  },
  userMeta: {
    flexDirection: 'row',
    alignItems: 'center',
  },
  userMetaText: {
    fontSize: FontSize.xs,
    color: Colors.textTertiary,
  },
  metaDot: {
    width: 3,
    height: 3,
    borderRadius: 1.5,
    backgroundColor: Colors.textTertiary,
    marginHorizontal: Spacing.xs,
  },
  userCardActions: {
    flexDirection: 'row',
    borderTopWidth: 1,
    borderTopColor: Colors.border,
  },
  viewButton: {
    flex: 1,
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'center',
    gap: Spacing.xs,
    paddingVertical: Spacing.md,
    borderRightWidth: 1,
    borderRightColor: Colors.border,
  },
  viewButtonText: {
    fontSize: FontSize.sm,
    fontWeight: FontWeight.medium,
    color: Colors.accent,
  },
  toggleButton: {
    flex: 1,
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'center',
    gap: Spacing.xs,
    paddingVertical: Spacing.md,
  },
  toggleButtonDeactivate: {
    backgroundColor: '#FEF2F2',
  },
  toggleButtonActivate: {
    backgroundColor: '#ECFDF5',
  },
  toggleButtonDeactivateText: {
    fontSize: FontSize.sm,
    fontWeight: FontWeight.medium,
    color: Colors.destructive,
  },
  toggleButtonActivateText: {
    fontSize: FontSize.sm,
    fontWeight: FontWeight.medium,
    color: Colors.success,
  },
  reportCard: {
    backgroundColor: Colors.white,
    borderRadius: BorderRadius.lg,
    borderWidth: 1,
    borderColor: Colors.border,
    marginBottom: Spacing.md,
    padding: Spacing.lg,
    ...Shadow.sm,
  },
  reportHeader: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: Spacing.sm,
    marginBottom: Spacing.md,
  },
  reportReason: {
    flex: 1,
    fontSize: FontSize.md,
    fontWeight: FontWeight.semibold,
    color: Colors.textPrimary,
  },
  reportDate: {
    fontSize: FontSize.xs,
    color: Colors.textTertiary,
  },
  reportParties: {
    flexDirection: 'row',
    alignItems: 'center',
    backgroundColor: Colors.surface,
    borderRadius: BorderRadius.md,
    padding: Spacing.md,
  },
  reportParty: {
    flex: 1,
  },
  reportPartyLabel: {
    fontSize: FontSize.xs,
    color: Colors.textTertiary,
    fontWeight: FontWeight.medium,
    textTransform: 'uppercase',
    letterSpacing: 0.5,
    marginBottom: Spacing.xs,
  },
  reportPartyRow: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: Spacing.sm,
  },
  reportPartyPhoto: {
    width: 28,
    height: 28,
    borderRadius: BorderRadius.full,
    backgroundColor: Colors.border,
  },
  reportPartyName: {
    fontSize: FontSize.sm,
    fontWeight: FontWeight.medium,
    color: Colors.textPrimary,
    flex: 1,
  },
  reportArrow: {
    paddingHorizontal: Spacing.sm,
    alignItems: 'center',
    justifyContent: 'center',
    paddingTop: Spacing.lg,
  },
  reportArrowText: {
    fontSize: FontSize.xs,
    color: Colors.textTertiary,
    fontStyle: 'italic',
  },
  reportDetails: {
    marginTop: Spacing.md,
    paddingTop: Spacing.md,
    borderTopWidth: 1,
    borderTopColor: Colors.border,
  },
  reportDetailsLabel: {
    fontSize: FontSize.xs,
    color: Colors.textTertiary,
    fontWeight: FontWeight.medium,
    textTransform: 'uppercase',
    letterSpacing: 0.5,
    marginBottom: Spacing.xs,
  },
  reportDetailsText: {
    fontSize: FontSize.sm,
    color: Colors.textSecondary,
    lineHeight: 20,
  },
  emptyContainer: {
    flex: 1,
    alignItems: 'center',
    justifyContent: 'center',
    paddingVertical: Spacing.section * 2,
  },
  emptyTitle: {
    fontSize: FontSize.lg,
    fontWeight: FontWeight.semibold,
    color: Colors.textPrimary,
    marginTop: Spacing.lg,
  },
  emptySubtitle: {
    fontSize: FontSize.sm,
    color: Colors.textSecondary,
    marginTop: Spacing.xs,
    textAlign: 'center',
  },
  modalContainer: {
    flex: 1,
    backgroundColor: Colors.background,
  },
  modalHeader: {
    flexDirection: 'row',
    justifyContent: 'space-between',
    alignItems: 'center',
    paddingHorizontal: Spacing.lg,
    paddingVertical: Spacing.lg,
    borderBottomWidth: 1,
    borderBottomColor: Colors.border,
  },
  modalTitle: {
    fontSize: FontSize.xl,
    fontWeight: FontWeight.bold,
    color: Colors.textPrimary,
  },
  modalDoneText: {
    fontSize: FontSize.md,
    color: Colors.accent,
    fontWeight: FontWeight.semibold,
  },
  modalScroll: {
    flex: 1,
  },
  modalScrollContent: {
    paddingBottom: Spacing.section * 2,
  },
  modalPhotoSection: {
    alignItems: 'center',
    paddingTop: Spacing.xxl,
    paddingBottom: Spacing.lg,
  },
  modalMainPhoto: {
    width: 100,
    height: 100,
    borderRadius: BorderRadius.full,
    backgroundColor: Colors.surface,
  },
  detailSection: {
    marginHorizontal: Spacing.lg,
    backgroundColor: Colors.white,
    borderRadius: BorderRadius.lg,
    borderWidth: 1,
    borderColor: Colors.border,
    overflow: 'hidden',
  },
  detailRow: {
    flexDirection: 'row',
    justifyContent: 'space-between',
    alignItems: 'flex-start',
    paddingVertical: Spacing.md,
    paddingHorizontal: Spacing.lg,
    borderBottomWidth: 1,
    borderBottomColor: Colors.border,
  },
  detailLabel: {
    fontSize: FontSize.sm,
    color: Colors.textSecondary,
    fontWeight: FontWeight.medium,
    flex: 1,
  },
  detailValue: {
    fontSize: FontSize.sm,
    color: Colors.textPrimary,
    fontWeight: FontWeight.regular,
    flex: 2,
    textAlign: 'right',
  },
  detailPhotosSection: {
    marginTop: Spacing.xxl,
    paddingHorizontal: Spacing.lg,
  },
  detailPhotosTitle: {
    fontSize: FontSize.sm,
    fontWeight: FontWeight.semibold,
    color: Colors.textSecondary,
    textTransform: 'uppercase',
    letterSpacing: 0.5,
    marginBottom: Spacing.md,
  },
  detailPhotosScroll: {
    flexDirection: 'row',
  },
  detailPhoto: {
    width: 100,
    height: 130,
    borderRadius: BorderRadius.md,
    marginRight: Spacing.sm,
    backgroundColor: Colors.surface,
  },
  modalActionButton: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'center',
    gap: Spacing.sm,
    marginHorizontal: Spacing.lg,
    marginTop: Spacing.xxxl,
    paddingVertical: Spacing.lg,
    borderRadius: BorderRadius.lg,
  },
  modalDeactivateButton: {
    backgroundColor: Colors.destructive,
  },
  modalActivateButton: {
    backgroundColor: Colors.success,
  },
  modalActionButtonText: {
    fontSize: FontSize.md,
    fontWeight: FontWeight.semibold,
    color: Colors.white,
  },
  // Problem cards
  problemTitle: {
    fontSize: FontSize.md,
    fontWeight: FontWeight.semibold,
    color: Colors.textPrimary,
    marginTop: Spacing.sm,
    paddingHorizontal: Spacing.md,
  },
  problemDesc: {
    fontSize: FontSize.sm,
    color: Colors.textSecondary,
    marginTop: Spacing.xs,
    paddingHorizontal: Spacing.md,
    lineHeight: 20,
  },
  problemFooter: {
    flexDirection: 'row',
    justifyContent: 'space-between',
    alignItems: 'center',
    paddingHorizontal: Spacing.md,
    paddingVertical: Spacing.sm,
    marginTop: Spacing.sm,
    borderTopWidth: 1,
    borderTopColor: Colors.border,
  },
  problemStatusTitle: {
    fontSize: FontSize.md,
    fontWeight: FontWeight.semibold,
    color: Colors.textPrimary,
    marginTop: Spacing.xxl,
    marginBottom: Spacing.md,
  },
  problemStatusRow: {
    flexDirection: 'row',
    flexWrap: 'wrap',
    gap: Spacing.sm,
  },
  problemStatusBtn: {
    paddingHorizontal: Spacing.lg,
    paddingVertical: Spacing.sm,
    borderRadius: BorderRadius.full,
    borderWidth: 1,
  },
  problemStatusBtnText: {
    fontSize: FontSize.sm,
    fontWeight: FontWeight.medium,
    textTransform: 'capitalize',
  },
});
