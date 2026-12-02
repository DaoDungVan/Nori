/// Address of the Nori API, without a trailing slash.
///
/// The default reaches a server on the development machine from the Android
/// emulator. For anything else run with
/// `--dart-define=API_URL=http://<address>:4000`.
const String apiUrl = String.fromEnvironment(
  'API_URL',
  defaultValue: 'http://10.0.2.2:4000',
);
