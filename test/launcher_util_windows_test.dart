import 'package:deeplink_x_platform_interface/deeplink_x_platform_interface.dart';
import 'package:deeplink_x_windows/src/launcher_util_windows.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late LauncherUtilWindows launcherUtil;

  setUp(() {
    launcherUtil = LauncherUtilWindows();
  });

  group('LauncherUtil', () {
    // Tests for unimplemented methods
    group('unimplemented methods', () {
      test('launchIntent throws UnimplementedError', () {
        expect(
          () => launcherUtil.launchIntent(const AndroidIntentOption(action: '')),
          throwsA(isA<UnimplementedError>()),
        );
      });
    });
  });
}
