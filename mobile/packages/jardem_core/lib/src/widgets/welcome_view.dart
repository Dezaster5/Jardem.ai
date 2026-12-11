import 'package:flutter/material.dart';

import '../theme/jardem_colors.dart';
import '../theme/jardem_theme.dart';
import 'jardem_logo.dart';

/// Shared entry layout for the citizen and crew apps.
class WelcomeView extends StatelessWidget {
  const WelcomeView({
    super.key,
    required this.image,
    required this.title,
    required this.description,
    required this.actions,
  });

  final String image;
  final String title;
  final String description;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: LayoutBuilder(
        builder: (context, viewport) => SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 16, 24, 18),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: (viewport.maxHeight - 34).clamp(0.0, double.infinity).toDouble()),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Expanded(
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            alignment: Alignment.centerLeft,
                            child: JardemLogo(size: 40, horizontal: true),
                          ),
                        ),
                        const Icon(Icons.location_on_outlined, size: 16, color: JardemColors.muted),
                        const SizedBox(width: 3),
                        Text('Алматы', style: JardemTheme.text(13, FontWeight.w600, color: JardemColors.muted)),
                      ],
                    ),
                    const SizedBox(height: 20),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(18),
                      child: Image.asset(
                        image,
                        package: 'jardem_core',
                        width: double.infinity,
                        height: (viewport.maxHeight * 0.29).clamp(100.0, 295.0).toDouble(),
                        fit: BoxFit.cover,
                        excludeFromSemantics: true,
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text(title, style: JardemTheme.text(36, FontWeight.w800, height: 1.06)),
                    const SizedBox(height: 10),
                    Text(
                      description,
                      style: JardemTheme.text(15, FontWeight.w500, color: JardemColors.muted, height: 1.45),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 24),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: actions),
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}
