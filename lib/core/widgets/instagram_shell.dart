import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../constants/ig_palette.dart';

class InstagramShell extends StatelessWidget {
  const InstagramShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    final currentIndex = navigationShell.currentIndex;

    return Scaffold(
      backgroundColor: IgPalette.background,
      body: navigationShell,
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          border: Border(
            top: BorderSide(color: IgPalette.border, width: 0.5),
          ),
        ),
        child: BottomNavigationBar(
          currentIndex: currentIndex,
          type: BottomNavigationBarType.fixed,
          backgroundColor: IgPalette.background,
          showSelectedLabels: false,
          showUnselectedLabels: false,
          selectedItemColor: IgPalette.textPrimary,
          unselectedItemColor: IgPalette.textPrimary,
          onTap: (index) {
            navigationShell.goBranch(
              index,
              initialLocation: index == currentIndex,
            );
          },
          items: [
            BottomNavigationBarItem(
              icon: Icon(
                currentIndex == 0 ? Icons.home : Icons.home_outlined,
                size: 28,
              ),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(
                currentIndex == 1 ? Icons.search : Icons.search_outlined,
                size: 28,
              ),
              label: 'Search',
            ),
            BottomNavigationBarItem(
              icon: Icon(
                currentIndex == 2
                    ? Icons.movie_creation
                    : Icons.movie_creation_outlined,
                size: 26,
              ),
              label: 'Reels',
            ),
            BottomNavigationBarItem(
              icon: Icon(
                currentIndex == 3 ? Icons.favorite : Icons.favorite_border,
                size: 26,
              ),
              label: 'Activity',
            ),
            BottomNavigationBarItem(
              icon: Icon(
                currentIndex == 4 ? Icons.person : Icons.person_outline,
                size: 28,
              ),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}
