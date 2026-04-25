## 1.1.0

- Added configurable luminance threshold (`threshold` property on `AutoStatusBar`).
- New `AutoStatusBar.instance.setThreshold(double)` method to update the threshold at runtime.
- `AutoStatusBarCapturer` now accepts an optional `threshold` parameter for one-time setup.
- Default threshold remains `128` — fully backwards-compatible.

## 1.0.0

- Initial stable release.
- Automatic status bar theme switching based on screen content luminance.
- `AutoStatusBar` singleton with `refresh()`, `setTheme()`, `setDarkTheme()`, and `setLightTheme()`.
- `StatusBarObserver` navigator observer for automatic refresh on route transitions.
- `StatusBarTheme` for customizable light/dark `SystemUiOverlayStyle` pairs.
- `AutoStatusBarCapturer` convenience widget for quick setup.
