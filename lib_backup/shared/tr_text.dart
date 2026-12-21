
import 'package:flutter/material.dart' as m;

import 'app_language.dart';

extension TranslateString on String {
  String get tr => AppLanguage.text(this);
}

class Text extends m.StatelessWidget {
  final String data;
  final m.TextStyle? style;
  final m.TextAlign? textAlign;
  final int? maxLines;
  final m.TextOverflow? overflow;
  final bool? softWrap;

  const Text(
    this.data, {
    super.key,
    this.style,
    this.textAlign,
    this.maxLines,
    this.overflow,
    this.softWrap,
  });

  @override
  m.Widget build(m.BuildContext context) {
    return m.Text(
      AppLanguage.text(data),
      style: style,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
      softWrap: softWrap,
    );
  }
}

