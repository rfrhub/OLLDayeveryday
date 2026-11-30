import type { CapacitorConfig } from '@capacitor/cli';

const config: CapacitorConfig = {
  appId: 'com.olldayeveryday.app',
  appName: 'OLLDay Everyday',
  webDir: 'dist',
  bundledWebRuntime: false,
  ios: {
    contentInset: 'never',
    allowsLinkPreview: false,
    scrollEnabled: false,
    limitsNavigationsToAppBoundDomains: true
  },
  server: {
    iosScheme: 'https',
    hostname: 'app.olldayeveryday.local',
    allowNavigation: [
      '*.firebaseapp.com',
      '*.googleapis.com',
      '*.gstatic.com',
      'accounts.google.com',
      'appleid.apple.com',
      'visualcube.api.cubing.net'
    ]
  }
};

export default config;
