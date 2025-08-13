import 'dart:io';
import 'package:flutter/foundation.dart';

class DeviceInfo {
  static String getPlatform() {
    if (kIsWeb) {
      return 'Web Platform';
    } else if (Platform.isAndroid) {
      return 'Android Device';
    } else if (Platform.isIOS) {
      return 'iOS Device';
    } else if (Platform.isWindows) {
      return 'Windows Device';
    } else if (Platform.isMacOS) {
      return 'macOS Device';
    } else if (Platform.isLinux) {
      return 'Linux Device';
    } else {
      return 'Unknown Platform';
    }
  }

  static bool get isWeb => kIsWeb;
  static bool get isAndroid => !kIsWeb && Platform.isAndroid;
  static bool get isIOS => !kIsWeb && Platform.isIOS;
  static bool get isWindows => !kIsWeb && Platform.isWindows;
  static bool get isMacOS => !kIsWeb && Platform.isMacOS;
  static bool get isLinux => !kIsWeb && Platform.isLinux;
  static bool get isMobile => isAndroid || isIOS;
  static bool get isDesktop => isWindows || isMacOS || isLinux;

  static String getDetailedInfo() {
    if (kIsWeb) {
      return 'Web Platform (Browser)';
    }

    String platform = getPlatform();
    String architecture = Platform.operatingSystemVersion;

    return '$platform\nArchitecture: $architecture';
  }

  static Map<String, dynamic> getDeviceDetails() {
    return {
      'platform': getPlatform(),
      'isWeb': isWeb,
      'isMobile': isMobile,
      'isDesktop': isDesktop,
      'operatingSystem': Platform.operatingSystem,
      'operatingSystemVersion': Platform.operatingSystemVersion,
      'localHostname': Platform.localHostname,
      'environment': Platform.environment,
    };
  }
}
