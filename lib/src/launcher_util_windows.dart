import 'package:deeplink_x_platform_interface/deeplink_x_platform_interface.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart' as url_launcher;

/// Launches URLs using the Windows system handler.
class LauncherUtilWindows extends LauncherUtilPlatform {
  /// Registers this class as the default instance of [LauncherUtilWindows].
  static void registerWith() {
    LauncherUtilPlatform.instance = LauncherUtilWindows();
  }

  @override
  Future<bool> launchUrl(Uri uri) async =>
      url_launcher.launchUrl(uri, mode: url_launcher.LaunchMode.externalApplication);

  @override
  Future<bool> launchAppByScheme(String scheme) async =>
      url_launcher.launchUrl(Uri.parse('$scheme://'), mode: url_launcher.LaunchMode.externalApplication);

  @override
  Future<bool> isAppInstalledByScheme(String scheme) async => url_launcher.canLaunchUrl(Uri.parse('$scheme://'));

  static const _channel = MethodChannel('deeplink_x_windows');

  @override
  Future<bool> isAppInstalledByPackageName(String packageName) async =>
      await _channel.invokeMethod<bool>('isAvailable', {'id': packageName}) ?? false;

  @override
  Future<bool> launchAppByPackageName(String packageName) async =>
      await _channel.invokeMethod<bool>('openApplication', {'id': packageName}) ?? false;

  @override
  Future<bool> launchNativeUrl(Uri uri, {String? packageName}) async {
    if (packageName == null || !uri.isScheme('mailto') || uri.hasAuthority || uri.hasFragment) {
      return false;
    }
    return await _channel.invokeMethod<bool>('openMail', {'id': packageName, 'uri': uri.toString()}) ?? false;
  }

  @override
  Future<void> launchIntent(AndroidIntentOption options) async {
    throw UnimplementedError('launchIntent() not implemented on this platform.');
  }
}
