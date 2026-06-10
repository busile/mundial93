import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../l10n/app_strings.dart';
import '../providers/language_provider.dart';

class HomeScreen extends ConsumerWidget {
  final Widget child;
  const HomeScreen({super.key, required this.child});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isHe = ref.watch(languageProvider);
    final s = S.fromBool(isHe);
    final location = GoRouterState.of(context).uri.path;
    final index = location.startsWith('/logistics') ? 1 : 0;
    final isSubPage = location.contains('/day/');

    return LangScope(
      isHe: isHe,
      child: Scaffold(
        appBar: AppBar(
          leading: isSubPage
              ? IconButton(
                  icon: const Icon(Icons.home),
                  onPressed: () => context.go('/'),
                )
              : null,
          title: Text(
            s.appTitle,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          ),
          centerTitle: false,
          actions: [
            _LangToggle(
              isHe: isHe,
              onToggle: () =>
                  ref.read(languageProvider.notifier).state = !isHe,
            ),
          ],
        ),
        body: Directionality(
          textDirection: isHe ? TextDirection.rtl : TextDirection.ltr,
          child: child,
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: index,
          onDestinationSelected: (i) {
            if (i == 0) context.go('/');
            if (i == 1) context.go('/logistics');
          },
          destinations: [
            NavigationDestination(
              icon: const Icon(Icons.calendar_month_outlined),
              selectedIcon: const Icon(Icons.calendar_month),
              label: s.itinerary,
            ),
            NavigationDestination(
              icon: const Icon(Icons.luggage_outlined),
              selectedIcon: const Icon(Icons.luggage),
              label: s.logistics,
            ),
          ],
        ),
      ),
    );
  }
}

class _LangToggle extends StatelessWidget {
  final bool isHe;
  final VoidCallback onToggle;
  const _LangToggle({required this.isHe, required this.onToggle});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 12),
      child: GestureDetector(
        onTap: onToggle,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'EN',
              style: TextStyle(
                color: isHe ? Colors.white54 : Colors.white,
                fontWeight: isHe ? FontWeight.normal : FontWeight.bold,
                fontSize: 13,
              ),
            ),
            const Text(' | ',
                style: TextStyle(color: Colors.white54, fontSize: 13)),
            Text(
              'עב',
              style: TextStyle(
                color: isHe ? Colors.white : Colors.white54,
                fontWeight: isHe ? FontWeight.bold : FontWeight.normal,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
