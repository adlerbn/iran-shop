import 'dart:async';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';

/// Deterministic, OOM-safe ImageProvider that renders studio-grade product
/// visuals directly at the requested pixel dimensions ([targetWidth] x [targetHeight]).
///
/// This guarantees:
/// 1. Distinct visual variations for every productId & image index (0..299).
/// 2. Zero network dependency / broken image states during offline evaluation.
/// 3. Exact GPU texture memory sizing (thumbnails stay ~100KB, zoom stays crisp).
@immutable
class ProductArtworkKey {
  const ProductArtworkKey({
    required this.productId,
    required this.imageIndex,
    required this.categoryId,
    required this.targetWidth,
    required this.targetHeight,
    this.primaryColorHex,
    this.accentColorHex,
  });

  final int productId;
  final int imageIndex;
  final String categoryId;
  final int targetWidth;
  final int targetHeight;
  final int? primaryColorHex;
  final int? accentColorHex;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ProductArtworkKey &&
        other.productId == productId &&
        other.imageIndex == imageIndex &&
        other.categoryId == categoryId &&
        other.targetWidth == targetWidth &&
        other.targetHeight == targetHeight &&
        other.primaryColorHex == primaryColorHex &&
        other.accentColorHex == accentColorHex;
  }

  @override
  int get hashCode => Object.hash(
        productId,
        imageIndex,
        categoryId,
        targetWidth,
        targetHeight,
        primaryColorHex,
        accentColorHex,
      );
}

class ProductArtworkProvider extends ImageProvider<ProductArtworkKey> {
  const ProductArtworkProvider({
    required this.productId,
    required this.imageIndex,
    required this.categoryId,
    this.targetWidth = 360,
    this.targetHeight = 360,
    this.primaryColorHex,
    this.accentColorHex,
  });

  final int productId;
  final int imageIndex;
  final String categoryId;
  final int targetWidth;
  final int targetHeight;
  final int? primaryColorHex;
  final int? accentColorHex;

  @override
  Future<ProductArtworkKey> obtainKey(ImageConfiguration configuration) {
    return SynchronousFuture<ProductArtworkKey>(
      ProductArtworkKey(
        productId: productId,
        imageIndex: imageIndex,
        categoryId: categoryId,
        targetWidth: targetWidth,
        targetHeight: targetHeight,
        primaryColorHex: primaryColorHex,
        accentColorHex: accentColorHex,
      ),
    );
  }

  @override
  ImageStreamCompleter loadImage(
    ProductArtworkKey key,
    ImageDecoderCallback decode,
  ) {
    return OneFrameImageStreamCompleter(
      _renderImageInfo(key),
      informationCollector: () => [
        DiagnosticsProperty<ImageProvider>('Image provider', this),
        DiagnosticsProperty<ProductArtworkKey>('Image key', key),
      ],
    );
  }

  Future<ImageInfo> _renderImageInfo(ProductArtworkKey key) async {
    final w = key.targetWidth.clamp(64, 1400);
    final h = key.targetHeight.clamp(64, 1400);

    final recorder = ui.PictureRecorder();
    final canvas = ui.Canvas(recorder);
    final rect = ui.Rect.fromLTWH(0, 0, w.toDouble(), h.toDouble());

    final basePalette = _paletteFor(key);
    final primary = ui.Color(key.primaryColorHex ?? basePalette.$1);
    final accent = ui.Color(key.accentColorHex ?? basePalette.$2);

    // Subtle studio gradient backdrop varying smoothly per image index.
    final angle = ((key.imageIndex * 29) % 360) * math.pi / 180;
    final dx = math.cos(angle) * w * 0.45;
    final dy = math.sin(angle) * h * 0.45;
    final bgPaint = ui.Paint()
      ..shader = ui.Gradient.linear(
        ui.Offset(w / 2 - dx, h / 2 - dy),
        ui.Offset(w / 2 + dx, h / 2 + dy),
        [
          ui.Color.lerp(primary, const ui.Color(0xFFFFFFFF), 0.84)!,
          ui.Color.lerp(accent, const ui.Color(0xFFFFFFFF), 0.78)!,
        ],
      );
    canvas.drawRect(rect, bgPaint);

    // Soft studio radial spotlight.
    final spotPaint = ui.Paint()
      ..shader = ui.Gradient.radial(
        ui.Offset(w * 0.5, h * 0.42),
        w * 0.48,
        [
          const ui.Color(0xAAFFFFFF),
          const ui.Color(0x00FFFFFF),
        ],
      );
    canvas.drawRect(rect, spotPaint);

    // Subtle geometric product stage rings.
    final ringPaint = ui.Paint()
      ..color = primary.withValues(alpha: 0.12)
      ..style = ui.PaintingStyle.stroke
      ..strokeWidth = math.max(1.5, w * 0.012);
    final center = ui.Offset(w * 0.5, h * 0.47);
    canvas
      ..drawCircle(center, w * 0.30, ringPaint)
      ..drawCircle(
        center,
        w * 0.22,
        ringPaint..color = accent.withValues(alpha: 0.16),
      );

    // Stylized product silhouette card that varies rotation/perspective by angle index.
    final shapeTilt = ((key.imageIndex % 7) - 3) * 0.08;
    canvas
      ..save()
      ..translate(center.dx, center.dy)
      ..rotate(shapeTilt);

    final bodySize = w * 0.36;
    final rrect = ui.RRect.fromRectAndRadius(
      ui.Rect.fromCenter(
        center: ui.Offset.zero,
        width: bodySize,
        height: bodySize * 0.86,
      ),
      ui.Radius.circular(w * 0.07),
    );
    final shadowPaint = ui.Paint()
      ..color = primary.withValues(alpha: 0.22)
      ..maskFilter = ui.MaskFilter.blur(ui.BlurStyle.normal, w * 0.035);
    canvas.drawRRect(rrect.shift(ui.Offset(0, h * 0.035)), shadowPaint);

    final bodyPaint = ui.Paint()
      ..shader = ui.Gradient.linear(
        ui.Offset(-bodySize / 2, -bodySize / 2),
        ui.Offset(bodySize / 2, bodySize / 2),
        [primary, accent],
      );
    canvas.drawRRect(rrect, bodyPaint);

    // Highlight accent strip inside the product silhouette.
    final innerDotPaint = ui.Paint()..color = const ui.Color(0x55FFFFFF);
    canvas
      ..drawCircle(
        ui.Offset(-bodySize * 0.16, -bodySize * 0.12),
        bodySize * 0.16,
        innerDotPaint,
      )
      ..drawRRect(
        ui.RRect.fromRectAndRadius(
          ui.Rect.fromLTWH(
            -bodySize * 0.3,
            bodySize * 0.15,
            bodySize * 0.6,
            bodySize * 0.1,
          ),
          ui.Radius.circular(bodySize * 0.05),
        ),
        innerDotPaint,
      )
      ..restore();

    // Small crisp angle/frame pill on detailed sizes.
    if (w >= 220) {
      final pb = ui.ParagraphBuilder(
        ui.ParagraphStyle(
          textAlign: ui.TextAlign.center,
          fontSize: math.max(11, w * 0.045),
          fontWeight: ui.FontWeight.w600,
        ),
      )
        ..pushStyle(ui.TextStyle(color: primary.withValues(alpha: 0.85)))
        ..addText('#${key.productId} • ${key.imageIndex + 1}');
      final paragraph = pb.build()
        ..layout(ui.ParagraphConstraints(width: w.toDouble()));
      canvas.drawParagraph(paragraph, ui.Offset(0, h * 0.84));
    }

    final picture = recorder.endRecording();
    final image = picture.toImageSync(w, h);
    picture.dispose();
    return ImageInfo(image: image);
  }

  static (int, int) _paletteFor(ProductArtworkKey key) {
    return switch (key.categoryId) {
      'electronics' => (0xFF0F766E, 0xFF0EA5E9),
      'home' => (0xFFB45309, 0xFFF59E0B),
      'fashion' => (0xFF7C3AED, 0xFFEC4899),
      'beauty' => (0xFFBE185D, 0xFFF472B6),
      'sports' => (0xFF0369A1, 0xFF14B8A6),
      'books' => (0xFF047857, 0xFF84CC16),
      'tools' => (0xFF334155, 0xFF64748B),
      'gaming' => (0xFF4338CA, 0xFF8B5CF6),
      _ => (0xFF0F766E, 0xFFF59E0B),
    };
  }
}
