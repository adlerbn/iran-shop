import 'package:flutter/widgets.dart';
import 'package:tabler_icons_next/tabler_icons_next.dart' as tabler;

typedef AppIconBuilder = tabler.Icon Function({double? size, Color? color});

/// Adapts Tabler artwork to Material's inherited size and foreground color.
class AppIcon extends StatelessWidget {
  const AppIcon(this.builder, {this.size, this.color, super.key});

  final AppIconBuilder builder;
  final double? size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final theme = IconTheme.of(context);
    return builder(size: size ?? theme.size, color: color ?? theme.color);
  }
}
