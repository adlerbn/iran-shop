import 'package:flutter/widgets.dart';
import 'package:tabler_icons_next/tabler_icons_next.dart' as tabler;

typedef AppIconBuilder = tabler.Icon Function({double? size, Color? color});

/// Adapts Tabler artwork to Material's inherited size and foreground color.
class AppIcon extends StatelessWidget {
  const AppIcon(
    this.builder, {
    this.size,
    this.color,
    this.directional = false,
    super.key,
  });

  final AppIconBuilder builder;
  final double? size;
  final Color? color;
  final bool directional;

  @override
  Widget build(BuildContext context) {
    final theme = IconTheme.of(context);
    final dimension = size ?? theme.size ?? 24;
    final glyph = builder(size: dimension, color: color ?? theme.color);
    return Center(
      widthFactor: 1,
      heightFactor: 1,
      child: SizedBox.square(
        dimension: dimension,
        child: directional && Directionality.of(context) == TextDirection.rtl
            ? Transform.flip(flipX: true, child: glyph)
            : glyph,
      ),
    );
  }
}
