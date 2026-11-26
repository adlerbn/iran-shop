import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:iran_shop_hub/core/design_system/widgets/app_icon.dart';
import 'package:tabler_icons_next/tabler_icons_next.dart' as tabler;

void main() {
  for (final direction in TextDirection.values) {
    testWidgets('icon sizing and direction in ${direction.name}', (
      tester,
    ) async {
      await tester.pumpWidget(
        Directionality(
          textDirection: direction,
          child: const Row(
            children: [
              SizedBox.square(
                dimension: 48,
                child: AppIcon(tabler.Search.new, size: 20),
              ),
              AppIcon(tabler.ChevronRight.new, directional: true),
            ],
          ),
        ),
      );
      expect(tester.getSize(find.byType(tabler.Search)), const Size.square(20));
      expect(
        find.descendant(
          of: find.byType(AppIcon).first,
          matching: find.byType(Transform),
        ),
        findsNothing,
      );
      final transform = find.ancestor(
        of: find.byType(tabler.ChevronRight),
        matching: find.byType(Transform),
      );
      if (direction == TextDirection.rtl) {
        expect(tester.widget<Transform>(transform).transform.storage[0], -1);
      } else {
        expect(transform, findsNothing);
      }
    });
  }
}
