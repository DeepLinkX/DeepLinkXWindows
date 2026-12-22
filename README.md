# deeplink_x_windows

The Windows implementation of `deeplink_x`.

## Compatibility

Version 0.2.1 supports DeeplinkX 2.0 and requires Flutter 3.50.0 and Dart 3.14.0. Launch URLs through the system handler and check whether a scheme has a registered handler.

## Usage

This package is **endorsed**, which means you can simply use `deeplink_x`
normally. This package will be automatically included in your app when you do,
so you do not need to add it to your `pubspec.yaml`.

However, if you `import` this package to use any of its APIs directly, you
should add it to your `pubspec.yaml` as usual.

## Native desktop mail

Use packaged Outlook activation, classic Outlook registration or the Proton Mail desktop registration for a named client. Use `outlook` or `proton_mail`. The plugin prefers the Outlook for Windows package family, then classic Outlook. Proton Mail must have its desktop registration. The adapter only accepts fixed mail targets.

Use `isAppInstalledByPackageName` for visibility, `launchAppByPackageName` for opening, and `launchNativeUrl(uri, packageName: id)` for a targeted draft. The last call accepts only a mailto URI and a known mail client. Missing clients return false. A malformed request cannot open the default mail handler or a browser.

Test with a different default mail app, the selected client closed and open, and then the client missing. Check recipients, CC, BCC, subject, Unicode, line breaks and cancellation using synthetic data. Never send the test message. An accepted handoff cannot confirm field rendering or delivery.

[Platform reference](https://learn.microsoft.com/en-us/windows/win32/api/shobjidl_core/nf-shobjidl_core-iapplicationactivationmanager-activateforprotocol) checked 22 December 2026.
