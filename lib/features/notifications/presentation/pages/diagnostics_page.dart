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
      context.push(route);
    }
  }

  @override
  Widget build(BuildContext context) {
    final analytics = getIt<AnalyticsService>();
    final crashReporting = getIt<CrashReportingService>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('گزارش رویدادها، خطاها و دیپ‌لینک'),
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
                    'تست ورود از طریق لینک (Deep Link)',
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
                        label: const Text('محصول #42'),
                        onPressed: () =>
                            _openDeepLink('iranshop://product/42'),
                      ),
                      ActionChip(
                        label: const Text('سبد خرید'),
                        onPressed: () => _openDeepLink('iranshop://cart'),
                      ),
                      ActionChip(
                        label: const Text('علاقه‌مندی‌ها'),
                        onPressed: () => _openDeepLink('iranshop://favorites'),
                      ),
                      ActionChip(
                        label: const Text('حساب کاربری'),
                        onPressed: () => _openDeepLink('iranshop://account'),
                      ),
                      ActionChip(
                        label: const Text('جشنواره'),
                        onPressed: () =>
                            _openDeepLink('https://iranshop.hub/promo/autumn-festival'),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  FilledButton.tonal(
                    onPressed: () => _openDeepLink(_linkController.text),
                    child: const Text('اجرای لینک ورودی'),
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
                          'گزارش خطاها (Crashlytics)',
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
                        child: const Text('شبیه‌سازی خطا'),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  ValueListenableBuilder<List<CrashLogEntry>>(
                    valueListenable: crashReporting.recentErrors,
                    builder: (context, errors, _) {
                      if (errors.isEmpty) {
                        return const Text('هنوز خطایی ثبت نشده است.');
                      }
                      return Column(
                        children: errors
                            .take(5)
                            .map(
                              (e) => ListTile(
                                dense: true,
                                contentPadding: EdgeInsets.zero,
                                leading: const Icon(
                                  Icons.warning_amber_rounded,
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
                    'رویدادهای ثبت‌شده (Firebase Analytics)',
                    style: context.textStyles.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  ValueListenableBuilder<List<AnalyticsLogEntry>>(
                    valueListenable: analytics.recentEvents,
                    builder: (context, events, _) {
                      if (events.isEmpty) {
                        return const Text('هنوز رویدادی ثبت نشده است.');
                      }
                      return Column(
                        children: events
                            .take(25)
                            .map(
                              (e) => ListTile(
                                dense: true,
                                contentPadding: EdgeInsets.zero,
                                leading: const Icon(
                                  Icons.bolt_rounded,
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
