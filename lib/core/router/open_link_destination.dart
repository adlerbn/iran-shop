import 'package:go_router/go_router.dart';

/// Select tab destinations in the existing shell. Standalone pages retain
/// the originating screen so Back returns to diagnostics or notifications.
void openLinkDestination(GoRouter router, String location) {
  final uri = Uri.parse(location);
  if (router.state.uri == uri) return;
  final destination = router.configuration.findMatch(uri);
  if (destination.matches.firstOrNull is ShellRouteMatch) {
    router.go(location);
  } else {
    router.push<void>(location);
  }
}
