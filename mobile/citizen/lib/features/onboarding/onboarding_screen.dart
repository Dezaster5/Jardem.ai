import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:jardem_core/jardem_core.dart';

import '../../state/session.dart';
import 'sign_in_sheet.dart';

/// Splash: logo, slogan, Almaty skyline and the «Начать» button.
class OnboardingScreen extends ConsumerWidget {
  const OnboardingScreen({super.key});

  Future<void> _start(BuildContext context, WidgetRef ref) async {
    if (ref.read(sessionProvider) == null) {
      final ok = await showSignInSheet(context);
      if (ok != true || !context.mounted) return;
    }
    context.go('/map');
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) => WelcomeView(
    image: 'assets/images/almaty_skyline_1.jpg',
    title: 'Службы на карте',
    description: 'Выберите службу и следите за прибытием экипажа. В демо-режиме вызовы учебные.',
    actions: [
      PrimaryButton(label: 'Начать', trailingIcon: Icons.arrow_forward_rounded, onPressed: () => _start(context, ref)),
    ],
  );
}
