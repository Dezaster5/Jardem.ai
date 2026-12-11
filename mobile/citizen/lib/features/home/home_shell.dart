import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:jardem_core/jardem_core.dart';

/// Bottom navigation: Карта · Вызовы · История · Профиль.
class HomeShell extends StatelessWidget {
  const HomeShell({super.key, required this.shell});

  final StatefulNavigationShell shell;

  static const _items = [
    (Icons.map_outlined, 'Карта'),
    (Icons.phone_in_talk_rounded, 'Вызовы'),
    (Icons.schedule_rounded, 'История'),
    (Icons.person_rounded, 'Профиль'),
  ];

  @override
  Widget build(BuildContext context) => Scaffold(
    body: shell,
    bottomNavigationBar: DecoratedBox(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: JardemColors.border)),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 64,
          child: Row(
            children: [
              for (var i = 0; i < _items.length; i++)
                Expanded(
                  child: JardemNavDestination(
                    icon: _items[i].$1,
                    label: _items[i].$2,
                    selected: shell.currentIndex == i,
                    onTap: () => shell.goBranch(i, initialLocation: i == shell.currentIndex),
                  ),
                ),
            ],
          ),
        ),
      ),
    ),
  );
}
