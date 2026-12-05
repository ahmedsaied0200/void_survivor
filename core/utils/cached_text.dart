import 'package:flutter/painting.dart';

/// A text painter that only re-lays out when its string changes.
///
/// HUD values change rarely compared to the frame rate, so this removes
/// per-frame text layout allocations.
class CachedText {
  CachedText(this.style, {this.align = TextAlign.left});

  TextStyle style;
  final TextAlign align;
  final TextPainter _painter = TextPainter(textDirection: TextDirection.ltr);
  String? _text;
  TextStyle? _laidOutStyle;

  Size get size => _painter.size;

  void set(String text) {
    if (text == _text && identical(style, _laidOutStyle)) return;
    _text = text;
    _laidOutStyle = style;
    _painter
      ..text = TextSpan(text: text, style: style)
      ..textAlign = align
      ..layout();
  }

  /// Paints with [anchor] in 0..1 of the text box (0.5,0.5 = centered).
  void paint(Canvas canvas, Offset at, {double ax = 0, double ay = 0}) {
    if (_text == null) return;
    _painter.paint(
      canvas,
      Offset(at.dx - _painter.width * ax, at.dy - _painter.height * ay),
    );
  }
}
