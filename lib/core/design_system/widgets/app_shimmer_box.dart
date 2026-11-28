import 'package:iran_shop_hub/core/design_system/app_motion.dart';
import 'package:iran_shop_hub/core/design_system/app_tokens.dart';
import 'package:material_ui/material_ui.dart';

class AppShimmerBox extends StatefulWidget {
  const AppShimmerBox({
    required this.height,
    this.width = double.infinity,
    this.borderRadius = AppRadius.sm,
    super.key,
  });

  final double height;
  final double width;
  final double borderRadius;

  @override
  State<AppShimmerBox> createState() => _AppShimmerBoxState();
}

class _AppShimmerBoxState extends State<AppShimmerBox>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: AppMotion.shimmer,
  )..repeat(reverse: true);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final base = context.colors.surfaceContainerHighest;
    final highlight = context.colors.surfaceContainerLow;
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        return Container(
          width: widget.width,
          height: widget.height,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(widget.borderRadius),
            color: Color.lerp(base, highlight, _controller.value),
          ),
        );
      },
    );
  }
}
