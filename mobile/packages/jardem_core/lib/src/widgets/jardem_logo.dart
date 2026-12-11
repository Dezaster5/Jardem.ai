import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../theme/jardem_theme.dart';

/// The four-petal mark, optionally with the «Jardem.ai» wordmark.
class JardemLogo extends StatelessWidget {
  const JardemLogo({super.key, this.size = 120, this.wordmark = true, this.horizontal = false});

  /// Side of the mark in logical pixels.
  final double size;
  final bool wordmark;

  /// Mark and wordmark side by side (headers) instead of stacked (splash).
  final bool horizontal;

  @override
  Widget build(BuildContext context) {
    final mark = SvgPicture.asset(
      'assets/brand/logo.svg',
      package: 'jardem_core',
      width: size,
      height: size,
      semanticsLabel: 'Jardem.ai',
    );
    if (!wordmark) return mark;
    final name = Text(
      'Jardem.ai',
      style: JardemTheme.text(horizontal ? size * 0.5 : size * 0.36, FontWeight.w800, height: 1.05),
    );
    return Flex(
      direction: horizontal ? Axis.horizontal : Axis.vertical,
      mainAxisSize: MainAxisSize.min,
      children: [
        mark,
        SizedBox(width: horizontal ? size * 0.2 : 0, height: horizontal ? 0 : size * 0.08),
        name,
      ],
    );
  }
}
