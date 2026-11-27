import 'package:material_ui/material_ui.dart';
import 'package:iran_shop_hub/core/design_system/app_tokens.dart';

class TabHeader extends StatelessWidget implements PreferredSizeWidget {
  const TabHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.actions,
    this.sliver = false,
  });
  final String title;
  final String? subtitle;
  final List<Widget>? actions;
  final bool sliver;
  @override
  Size get preferredSize => const Size.fromHeight(72);

  @override
  Widget build(BuildContext context) {
    final heading = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontWeight: FontWeight.w800),
        ),
        if (subtitle != null)
          Text(
            subtitle!,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: context.textStyles.labelSmall?.copyWith(
              color: context.colors.onSurfaceVariant,
            ),
          ),
      ],
    );
    if (sliver) {
      return SliverAppBar(
        toolbarHeight: preferredSize.height,
        floating: true,
        snap: true,
        title: heading,
        actions: actions,
      );
    }
    return AppBar(
      toolbarHeight: preferredSize.height,
      title: heading,
      actions: actions,
    );
  }
}
