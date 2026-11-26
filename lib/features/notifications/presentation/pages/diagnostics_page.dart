import 'package:tabler_icons_next/tabler_icons_next.dart' as tabler;
import 'package:iran_shop_hub/core/design_system/widgets/app_icon.dart';
import 'package:iran_shop_hub/core/router/open_link_destination.dart';
import 'package:iran_shop_hub/l10n/app_language.dart';
import 'package:go_router/go_router.dart';
import 'package:iran_shop_hub/core/analytics/analytics_service.dart';
import 'package:iran_shop_hub/core/analytics/crash_reporting_service.dart';
import 'package:iran_shop_hub/core/deep_link/deep_link_service.dart';
import 'package:iran_shop_hub/core/design_system/app_tokens.dart';
import 'package:iran_shop_hub/core/di/service_locator.dart';
import 'package:material_ui/material_ui.dart';

class DiagnosticsPage extends StatefulWidget {
  const DiagnosticsPage({super.key});

  @override
  State<DiagnosticsPage> createState() => _DiagnosticsPageState();
}

class _DiagnosticsPageState extends State<DiagnosticsPage> {
  final _linkController = TextEditingController(text: 'iranshop://product/42');

  @override
  void dispose() {
    _linkController.dispose();
    super.dispose();
  }

  void _openDeepLink(String raw) {
    final uri = Uri.tryParse(raw.trim());
    if (uri == null) return;
    final route = DeepLinkService.parseUriToRoute(uri);
    if (route != null) {
      openLinkDestination(GoRouter.of(context), route);
    }
  }

  @override
  Widget build(BuildContext context) {
    final analytics = getIt<AnalyticsService>();
    final crashReporting = getIt<CrashReportingService>();

    return Scaffold(
      appBar: AppBar(
        title: Text(context.strings.eventsErrorsAndDeepLinks),
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.md),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    context.strings.testADeepLink,
                    style: context.textStyles.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  TextField(
                    controller: _linkController,
                    decoration: const InputDecoration(
                      hintText: 'iranshop://product/42',
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Wrap(
                    spacing: AppSpacing.xs,
                    runSpacing: AppSpacing.xs,
                    children: [
                      ActionChip(
                        label: Text(context.strings.product),
                        onPressed: () =>
                            _openDeepLink('iranshop://product/42'),
                      ),
                      ActionChip(
                        label: Text(context.strings.cart),
                        onPressed: () => _openDeepLink('iranshop://cart'),
                      ),
                      ActionChip(
                        label: Text(context.strings.favorites),
                        onPressed: () => _openDeepLink('iranshop://favorites'),
                      ),
                      ActionChip(
                        label: Text(context.strings.account),
                        onPressed: () => _openDeepLink('iranshop://account'),
                      ),
                      ActionChip(
                        label: Text(context.strings.festival),
                        onPressed: () =>
                            _openDeepLink('https://iranshop.hub/promo/autumn-festival'),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  FilledButton.tonal(
                    onPressed: () => _openDeepLink(_linkController.text),
                    child: Text(context.strings.openLink),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          context.strings.crashReportsCrashlytics,
                          style: context.textStyles.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      OutlinedButton(
                        onPressed: () {
                          crashReporting.recordError(
                            StateError('Simulated test exception'),
                            StackTrace.current,
                            reason: 'ManualDiagnosticsTest',
                          );
                        },
                        child: Text(context.strings.simulateAnError),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  ValueListenableBuilder<List<CrashLogEntry>>(
                    valueListenable: crashReporting.recentErrors,
                    builder: (context, errors, _) {
                      if (errors.isEmpty) {
                        return Text(context.strings.noErrorsRecordedYet);
                      }
                      return Column(
                        children: errors
                            .take(5)
                            .map(
                              (e) => ListTile(
                                dense: true,
                                contentPadding: EdgeInsets.zero,
                                leading: const AppIcon(
                                  tabler.AlertTriangle.new,
                                  color: Colors.orange,
                                ),
                                title: Text(e.message),
                                subtitle: Text(
                                  'Crashlytics: ${e.forwardedToCrashlytics ? "Sent" : "Local Fallback"}',
                                ),
                              ),
                            )
                            .toList(growable: false),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    context.strings.recordedEventsFirebaseAnalytics,
                    style: context.textStyles.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  ValueListenableBuilder<List<AnalyticsLogEntry>>(
                    valueListenable: analytics.recentEvents,
                    builder: (context, events, _) {
                      if (events.isEmpty) {
                        return Text(context.strings.noEventsRecordedYet);
                      }
                      return Column(
                        children: events
                            .take(25)
                            .map(
                              (e) => ListTile(
                                dense: true,
                                contentPadding: EdgeInsets.zero,
                                leading: const AppIcon(
                                  tabler.Bolt.new,
                                  size: 18,
                                ),
                                title: Text(
                                  e.name,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                subtitle: Text(
                                  '${e.parameters}\nFirebase: ${e.forwardedToFirebase ? "Sent" : "Local Fallback"}',
                                ),
                              ),
                            )
                            .toList(growable: false),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
