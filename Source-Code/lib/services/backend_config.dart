/// Supported backend modes.
/// Currently defaults to [BackendMode.local] for offline-first setup.
/// Firebase integration can be enabled in a later stage without changing UI code.
enum BackendMode { local, firebase }

abstract final class BackendConfig {
  static const BackendMode mode = BackendMode.local;
}
