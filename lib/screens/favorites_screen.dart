import 'package:flutter/material.dart';
import 'package:latlong2/latlong.dart';
import '../models/place_model.dart';
import '../models/event_model.dart';
import '../core/favorites_service.dart';
import '../core/trip_planner_service.dart';
import '../core/theme.dart';
import '../widgets/place_card.dart';
import 'detail_screen.dart';
import 'events_screen.dart';

class FavoritesScreen extends StatefulWidget {
  final Function(LatLng position, String title) onNavigateToMap;

  const FavoritesScreen({
    super.key,
    required this.onNavigateToMap,
  });

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  List<Place> _favorites = [];
  List<Place> _plannedPlaces = [];
  List<Event> _plannedEvents = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadAllData();
  }

  Future<void> _loadAllData() async {
    setState(() {
      _isLoading = true;
    });

    final favorites = await FavoritesService.getFavorites();
    final plannedPlaces = await TripPlannerService.getPlannedPlaces();
    final plannedEvents = await TripPlannerService.getPlannedEvents();

    if (mounted) {
      setState(() {
        _favorites = favorites;
        _plannedPlaces = plannedPlaces;
        _plannedEvents = plannedEvents;
        _isLoading = false;
      });
    }
  }

  Future<void> _toggleEventPlan(Event event) async {
    await TripPlannerService.toggleEventPlan(event);
    final updatedPlannedEvents = await TripPlannerService.getPlannedEvents();
    if (mounted) {
      setState(() {
        _plannedEvents = updatedPlannedEvents;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        appBar: AppBar(
          title: const Text("My Trips"),
          centerTitle: false,
          elevation: 0,
          backgroundColor: Theme.of(context).cardTheme.color,
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(60),
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              decoration: BoxDecoration(
                color: Theme.of(context).scaffoldBackgroundColor,
                borderRadius: BorderRadius.circular(16),
              ),
              child: TabBar(
                indicator: BoxDecoration(
                  color: AppTheme.primaryColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                indicatorSize: TabBarIndicatorSize.tab,
                labelColor: Colors.white,
                unselectedLabelColor: AppTheme.textSecondary,
                labelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
                dividerColor: Colors.transparent,
                tabs: const [
                  Tab(
                    height: 44,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.favorite_rounded, size: 18),
                        SizedBox(width: 8),
                        Text("Favorites"),
                      ],
                    ),
                  ),
                  Tab(
                    height: 44,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.bookmark_rounded, size: 18),
                        SizedBox(width: 8),
                        Text("Planned"),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        body: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : TabBarView(
                children: [
                  // Tab 1: Favorites list
                  _buildFavoritesTab(),

                  // Tab 2: Planned trips (Places + Events)
                  _buildPlannedTab(),
                ],
              ),
      ),
    );
  }

  Widget _buildFavoritesTab() {
    if (_favorites.isEmpty) {
      return _buildEmptyState(
        icon: Icons.favorite_border_rounded,
        title: "No favorite places yet",
        subtitle: "Explore places and add them to your favorites to see them here.",
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 100),
      itemCount: _favorites.length,
      itemBuilder: (context, index) {
        final place = _favorites[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: PlaceCard(
            place: place,
            onTap: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetailScreen(place: place),
                ),
              );
              _loadAllData();
            },
          ),
        );
      },
    );
  }

  Widget _buildPlannedTab() {
    if (_plannedPlaces.isEmpty && _plannedEvents.isEmpty) {
      return _buildEmptyState(
        icon: Icons.bookmark_border_rounded,
        title: "No planned trips yet",
        subtitle: "Plan places you want to visit from details page or add events to your calendar.",
      );
    }

    return CustomScrollView(
      physics: const BouncingScrollPhysics(),
      slivers: [
        if (_plannedPlaces.isNotEmpty) ...[
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
              child: Text(
                "Planned Places (${_plannedPlaces.length})",
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: AppTheme.textPrimary,
                    ),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final place = _plannedPlaces[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: PlaceCard(
                      place: place,
                      onTap: () async {
                        await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DetailScreen(place: place),
                          ),
                        );
                        _loadAllData();
                      },
                    ),
                  );
                },
                childCount: _plannedPlaces.length,
              ),
            ),
          ),
        ],
        if (_plannedEvents.isNotEmpty) ...[
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
              child: Text(
                "Calendar Events (${_plannedEvents.length})",
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: AppTheme.textPrimary,
                    ),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final event = _plannedEvents[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: EventItemCard(
                      event: event,
                      onShowOnMap: widget.onNavigateToMap,
                      isPlanned: true,
                      onToggleCalendar: () => _toggleEventPlan(event),
                    ),
                  );
                },
                childCount: _plannedEvents.length,
              ),
            ),
          ),
        ],
        const SliverToBoxAdapter(
          child: SizedBox(height: 100),
        ),
      ],
    );
  }

  Widget _buildEmptyState({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Theme.of(context).cardTheme.color,
                shape: BoxShape.circle,
                boxShadow: const [
                  BoxShadow(
                    color: AppTheme.shadowColor,
                    blurRadius: 20,
                    offset: Offset(0, 8),
                  ),
                ],
              ),
              child: Icon(
                icon,
                size: 54,
                color: AppTheme.primaryColor.withOpacity(0.8),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              subtitle,
              style: TextStyle(
                fontSize: 14,
                color: Theme.of(context).textTheme.bodyMedium?.color,
                height: 1.4,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
