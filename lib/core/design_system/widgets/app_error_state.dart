import 'package:tabler_icons_next/tabler_icons_next.dart' as tabler;
import 'package:iran_shop_hub/l10n/app_language.dart';
import 'package:material_ui/material_ui.dart';
import 'package:iran_shop_hub/core/design_system/widgets/app_empty_state.dart';

class AppErrorState extends StatelessWidget {
  const AppErrorState({
    required this.message,
    required this.onRetry,
    super.key,
  });

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return AppEmptyState(
      icon: tabler.AlertCircle.new,
      title: context.strings.somethingWentWrong,
      subtitle: message,
      actionLabel: context.strings.tryAgain,
      onAction: onRetry,
    );
  }
}
