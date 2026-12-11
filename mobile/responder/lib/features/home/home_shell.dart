import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:jardem_core/jardem_core.dart';

import '../../logic/chat.dart';
import '../../shared/incoming_call.dart';
import '../../shared/widgets.dart';
import '../../state/gps.dart';
import '../../state/messages.dart';

/// Bottom navigation: Главная · Карта · Вызовы · Сообщения · Профиль, with the
/// incoming-call card floating above it on every tab.
class HomeShell extends ConsumerWidget {
  const HomeShell({super.key, required this.shell});

  final StatefulNavigationShell shell;

  static const _items = [
    (Icons.home_rounded, 'Главная'),
    (Icons.map_outlined, 'Карта'),
    (Icons.format_list_bulleted_rounded, 'Вызовы'),
    (Icons.chat_bubble_outline_rounded, 'Сообщения'),
    (Icons.person_outline_rounded, 'Профиль'),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Keeps the GPS sharer alive for as long as the crew is signed in.
    ref.watch(gpsProvider.select((g) => g.sharing));
    final unread = badgeText(ref.watch(chatProvider.select((c) => c.unread)));
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(child: shell),
          const Positioned(left: 0, right: 0, bottom: 0, child: IncomingCallOverlay()),
        ],
      ),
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
                      key: Key('nav-$i'),
                      icon: _items[i].$1,
                      label: _items[i].$2,
                      badge: i == 3 && shell.currentIndex != 3 && unread.isNotEmpty ? CountBadge(unread) : null,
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
}
