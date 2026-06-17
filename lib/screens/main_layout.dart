import 'package:flutter/material.dart';
import 'package:latlong2/latlong.dart';
import 'home_screen.dart';
import 'events_screen.dart';
import 'favorites_screen.dart';
import 'map_screen.dart';
import '../core/theme.dart';

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int _currentIndex = 0;
  final GlobalKey<MapScreenState> _mapScreenKey = GlobalKey<MapScreenState>();

  void _navigateToMap(LatLng position, String title) {
    setState(() {
      _currentIndex = 3;
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _mapScreenKey.currentState?.moveToPosition(position, title);
    });
  }

  @override
  Widget build(BuildContext context) {

    final List<Widget> screens = [
      const HomeScreen(),
      EventsScreen(onNavigateToMap: _navigateToMap),

      _currentIndex == 2 ? FavoritesScreen(key: UniqueKey(), onNavigateToMap: _navigateToMap) : const SizedBox(),
      MapScreen(key: _mapScreenKey),
    ];

    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: screens,
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: Container(
          margin: const EdgeInsets.fromLTRB(16, 0, 16, 12),
          decoration: BoxDecoration(
            color: Theme.of(context).cardTheme.color,
            borderRadius: BorderRadius.circular(28),
            boxShadow: const [
              BoxShadow(
                color: AppTheme.shadowColor,
                blurRadius: 24,
                offset: Offset(0, 8),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(28),
            child: NavigationBar(
              height: 68,
              selectedIndex: _currentIndex,
              onDestinationSelected: (index) {
                setState(() {
                  _currentIndex = index;
                });
              },
              backgroundColor: Theme.of(context).cardTheme.color,
              elevation: 0,
              indicatorColor: AppTheme.primaryColor.withOpacity(0.15),
              labelBehavior: NavigationDestinationLabelBehavior.alwaysHide,
              destinations: [
                NavigationDestination(
                  icon: Icon(Icons.home_outlined, color: Colors.grey.shade500),
                  selectedIcon: const Icon(Icons.home_filled, color: AppTheme.primaryColor),
                  label: 'Home',
                ),
                NavigationDestination(
                  icon: Icon(Icons.calendar_month_outlined, color: Colors.grey.shade500),
                  selectedIcon: const Icon(Icons.calendar_month, color: AppTheme.primaryColor),
                  label: 'Events',
                ),
                NavigationDestination(
                  icon: Icon(Icons.card_travel_outlined, color: Colors.grey.shade500),
                  selectedIcon: const Icon(Icons.card_travel, color: AppTheme.primaryColor),
                  label: 'My Trips',
                ),
                NavigationDestination(
                  icon: Icon(Icons.map_outlined, color: Colors.grey.shade500),
                  selectedIcon: const Icon(Icons.map, color: AppTheme.primaryColor),
                  label: 'Map',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}