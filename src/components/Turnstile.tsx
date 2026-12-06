import React, { useCallback, useRef, forwardRef, useImperativeHandle } from 'react';
import { StyleSheet, View, Platform } from 'react-native';
import WebView, { type WebViewMessageEvent } from 'react-native-webview';

export interface TurnstileRef {
  reset: () => void;
}

interface TurnstileProps {
  siteKey: string;
  onToken: (token: string) => void;
  onError?: () => void;
}

const TURNSTILE_HTML = (siteKey: string) => `
<!DOCTYPE html>
<html>
<head>
  <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0">
  <style>
    * { margin: 0; padding: 0; }
    body {
      display: flex;
      justify-content: center;
      align-items: center;
      min-height: 65px;
      background: transparent;
      overflow: hidden;
    }
  </style>
</head>
<body>
  <div id="turnstile-container"></div>
  <script src="https://challenges.cloudflare.com/turnstile/v0/api.js?onload=onTurnstileLoad" async defer></script>
  <script>
    function onTurnstileLoad() {
      turnstile.render('#turnstile-container', {
        sitekey: '${siteKey}',
        callback: function(token) {
          window.ReactNativeWebView.postMessage(JSON.stringify({ type: 'token', token: token }));
        },
        'error-callback': function() {
          window.ReactNativeWebView.postMessage(JSON.stringify({ type: 'error' }));
        },
        'expired-callback': function() {
          turnstile.reset();
        },
        theme: 'light',
        size: 'normal',
      });
    }
  </script>
</body>
</html>
`;

export const Turnstile = forwardRef<TurnstileRef, TurnstileProps>(
  ({ siteKey, onToken, onError }, ref) => {
    const webViewRef = useRef<any>(null);

    useImperativeHandle(ref, () => ({
      reset: () => {
        webViewRef.current?.injectJavaScript('turnstile.reset(); true;');
      },
    }));

    const handleMessage = useCallback(
      (event: WebViewMessageEvent) => {
        try {
          const data = JSON.parse(event.nativeEvent.data);
          if (data.type === 'token') {
            onToken(data.token);
          } else if (data.type === 'error') {
            onError?.();
          }
        } catch {
          // ignore parse errors
        }
      },
      [onToken, onError],
    );

    if (Platform.OS === 'web') {
      return null;
    }

    return (
      <View style={styles.container}>
        <WebView
          ref={webViewRef}
          source={{ html: TURNSTILE_HTML(siteKey) }}
          style={styles.webview}
          scrollEnabled={false}
          javaScriptEnabled
          domStorageEnabled
          originWhitelist={['*']}
          onMessage={handleMessage}
        />
      </View>
    );
  },
);

const styles = StyleSheet.create({
  container: {
    height: 65,
    overflow: 'hidden',
    borderRadius: 4,
  },
  webview: {
    backgroundColor: 'transparent',
    height: 65,
  },
});
