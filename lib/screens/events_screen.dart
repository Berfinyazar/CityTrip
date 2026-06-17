import 'package:flutter/material.dart';
import 'package:latlong2/latlong.dart';
import '../models/event_model.dart';
import '../core/theme.dart';
import '../core/trip_planner_service.dart';

class EventsScreen extends StatefulWidget {
  final Function(LatLng position, String title) onNavigateToMap;

  const EventsScreen({
    super.key,
    required this.onNavigateToMap,
  });

  @override
  State<EventsScreen> createState() => _EventsScreenState();
}

class _EventsScreenState extends State<EventsScreen> {
  String _selectedCategory = "All";
  final List<String> _categories = ["All", "Festival", "Music", "Theatre", "Art"];
  Set<String> _plannedEventIds = {};

  @override
  void initState() {
    super.initState();
    _loadPlannedEvents();
  }

  Future<void> _loadPlannedEvents() async {
    final planned = await TripPlannerService.getPlannedEvents();
    if (mounted) {
      setState(() {
        _plannedEventIds = planned.map((e) => e.id).toSet();
      });
    }
  }

  Future<void> _toggleEventPlan(Event event) async {
    await TripPlannerService.toggleEventPlan(event);
    await _loadPlannedEvents();
  }

  @override
  Widget build(BuildContext context) {
    // Filter events
    final allEvents = Event.mockEvents;
    final filteredEvents = _selectedCategory == "All"
        ? allEvents
        : allEvents.where((e) => e.category == _selectedCategory).toList();

    // Use the first event as featured if category is 'All' or if there is at least one
    final featuredEvent = filteredEvents.isNotEmpty ? filteredEvents.first : null;
    final remainingEvents = filteredEvents.isNotEmpty
        ? filteredEvents.sublist(1)
        : <Event>[];

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            // AppBar replacement for beautiful custom header
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Upcoming Events",
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      "Explore cultural and artistic activities across Turkey",
                      style: TextStyle(
                        color: AppTheme.textSecondary,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Horizontal Category list
            SliverToBoxAdapter(
              child: Container(
                height: 56,
                margin: const EdgeInsets.symmetric(vertical: 8),
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  itemCount: _categories.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    final category = _categories[index];
                    final isSelected = _selectedCategory == category;

                    return ChoiceChip(
                      label: Text(category),
                      selected: isSelected,
                      onSelected: (selected) {
                        if (selected) {
                          setState(() {
                            _selectedCategory = category;
                          });
                        }
                      },
                      selectedColor: AppTheme.primaryColor,
                      backgroundColor: Theme.of(context).cardTheme.color,
                      side: BorderSide(
                        color: isSelected ? AppTheme.primaryColor : Theme.of(context).dividerColor.withOpacity(0.15),
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(999),
                      ),
                      labelStyle: TextStyle(
                        color: isSelected ? Colors.white : Theme.of(context).textTheme.bodyLarge?.color,
                        fontWeight: isSelected ? FontWeight.w800 : FontWeight.w600,
                      ),
                    );
                  },
                ),
              ),
            ),

            // Empty State if no events
            if (filteredEvents.isEmpty)
              const SliverFillRemaining(
                hasScrollBody: false,
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.calendar_today_outlined,
                        size: 64,
                        color: AppTheme.textSecondary,
                      ),
                      SizedBox(height: 16),
                      Text(
                        "No events found",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.textPrimary,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        "Try selecting another category",
                        style: TextStyle(color: AppTheme.textSecondary),
                      ),
                    ],
                  ),
                ),
              )
            else ...[
              // Featured Event Banner
              if (featuredEvent != null)
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                    child: _FeaturedEventCard(
                      event: featuredEvent,
                      onShowOnMap: widget.onNavigateToMap,
                      isPlanned: _plannedEventIds.contains(featuredEvent.id),
                      onToggleCalendar: () => _toggleEventPlan(featuredEvent),
                    ),
                  ),
                ),

              // Other Events Title
              if (remainingEvents.isNotEmpty)
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
                    child: Text(
                      "More Events",
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ),
                ),

              // Events List Items
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final event = remainingEvents[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: EventItemCard(
                          event: event,
                          onShowOnMap: widget.onNavigateToMap,
                          isPlanned: _plannedEventIds.contains(event.id),
                          onToggleCalendar: () => _toggleEventPlan(event),
                        ),
                      );
                    },
                    childCount: remainingEvents.length,
                  ),
                ),
              ),

              // Padding at the bottom of the list for navigation bar offset
              const SliverToBoxAdapter(
                child: SizedBox(height: 100),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _FeaturedEventCard extends StatelessWidget {
  final Event event;
  final Function(LatLng position, String title) onShowOnMap;
  final bool isPlanned;
  final VoidCallback onToggleCalendar;

  const _FeaturedEventCard({
    required this.event,
    required this.onShowOnMap,
    required this.isPlanned,
    required this.onToggleCalendar,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 280,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        boxShadow: const [
          BoxShadow(
            color: AppTheme.shadowColor,
            blurRadius: 20,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(28),
        child: Stack(
          children: [
            // Background Image
            Positioned.fill(
              child: Image.network(
                event.imageUrl,
                headers: const {'User-Agent': 'CityTripApp/1.0'},
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: Colors.blue.shade100,
                    child: const Icon(
                      Icons.image_not_supported_outlined,
                      size: 60,
                      color: AppTheme.textSecondary,
                    ),
                  );
                },
              ),
            ),

            // Gradient Overlay
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.black.withOpacity(0.0),
                      Colors.black.withOpacity(0.3),
                      Colors.black.withOpacity(0.85),
                    ],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
              ),
            ),

            // Category Badge Top Left
            Positioned(
              top: 16,
              left: 16,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                decoration: BoxDecoration(
                  color: AppTheme.accentColor,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  "FEATURED",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w900,
                    fontSize: 10,
                    letterSpacing: 1.2,
                  ),
                ),
              ),
            ),

            // Event Details Bottom
            Positioned(
              bottom: 16,
              left: 20,
              right: 20,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      event.category.toUpperCase(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 10,
                        letterSpacing: 0.8,
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    event.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.calendar_month, color: Colors.white70, size: 16),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          event.date,
                          style: const TextStyle(color: Colors.white70, fontSize: 13),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.location_on, color: Colors.white70, size: 16),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          "${event.locationName}, ${event.city}",
                          style: const TextStyle(color: Colors.white70, fontSize: 13),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),

                  // Event Actions in stack
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () => onShowOnMap(LatLng(event.lat, event.lng), event.title),
                          icon: const Icon(Icons.map_outlined, size: 18),
                          label: const Text("Show on Map"),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: AppTheme.primaryColor,
                            elevation: 0,
                            minimumSize: const Size(0, 44),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            textStyle: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Container(
                        height: 44,
                        width: 44,
                        decoration: BoxDecoration(
                          color: isPlanned ? Colors.white : Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: IconButton(
                          icon: Icon(
                            isPlanned ? Icons.calendar_today : Icons.calendar_today_outlined,
                            color: isPlanned ? AppTheme.accentColor : Colors.white,
                            size: 18,
                          ),
                          onPressed: () {
                            onToggleCalendar();
                            _showToast(context, event.title, !isPlanned);
                          },
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showToast(BuildContext context, String eventTitle, bool added) {
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(
              added ? Icons.check_circle : Icons.remove_circle,
              color: Colors.white,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                added
                    ? '"$eventTitle" added to calendar!'
                    : '"$eventTitle" removed from calendar!',
              ),
            ),
          ],
        ),
        backgroundColor: added ? Colors.green.shade600 : AppTheme.textSecondary,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 90),
        duration: const Duration(seconds: 2),
      ),
    );
  }
}

class EventItemCard extends StatelessWidget {
  final Event event;
  final Function(LatLng position, String title) onShowOnMap;
  final bool isPlanned;
  final VoidCallback onToggleCalendar;

  const EventItemCard({
    required this.event,
    required this.onShowOnMap,
    required this.isPlanned,
    required this.onToggleCalendar,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Theme.of(context).cardTheme.color,
        borderRadius: BorderRadius.circular(24),
        boxShadow: const [
          BoxShadow(
            color: AppTheme.shadowColor,
            blurRadius: 16,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(18),
                child: Image.network(
                  event.imageUrl,
                  headers: const {'User-Agent': 'CityTripApp/1.0'},
                  width: 90,
                  height: 90,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      width: 90,
                      height: 90,
                      color: AppTheme.borderColor,
                      child: const Icon(
                        Icons.image_not_supported_outlined,
                        color: AppTheme.textSecondary,
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: AppTheme.primaryColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        event.category.toUpperCase(),
                        style: const TextStyle(
                          color: AppTheme.primaryColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 9,
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      event.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontSize: 15,
                          ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        const Icon(Icons.calendar_month_outlined, size: 14, color: AppTheme.textSecondary),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            event.date,
                            style: const TextStyle(
                              color: AppTheme.textSecondary,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Row(
                      children: [
                        const Icon(Icons.location_on_outlined, size: 14, color: AppTheme.textSecondary),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            "${event.locationName}, ${event.city}",
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: AppTheme.textSecondary,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Divider(color: Theme.of(context).dividerColor.withOpacity(0.15), height: 1),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: TextButton.icon(
                  onPressed: () => onShowOnMap(LatLng(event.lat, event.lng), event.title),
                  icon: const Icon(Icons.map_outlined, size: 16),
                  label: const Text("Show on Map"),
                  style: TextButton.styleFrom(
                    foregroundColor: AppTheme.primaryColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
              Container(
                width: 1,
                height: 24,
                color: AppTheme.borderColor,
              ),
              Expanded(
                child: TextButton.icon(
                  onPressed: () {
                    onToggleCalendar();
                    _showToast(context, event.title, !isPlanned);
                  },
                  icon: Icon(
                    isPlanned ? Icons.calendar_today : Icons.calendar_today_outlined,
                    size: 16,
                    color: isPlanned ? AppTheme.accentColor : AppTheme.textSecondary,
                  ),
                  label: Text(
                    isPlanned ? "Planned" : "Add to Calendar",
                    style: TextStyle(
                      color: isPlanned ? AppTheme.accentColor : AppTheme.textSecondary,
                      fontWeight: isPlanned ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                  style: TextButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _showToast(BuildContext context, String eventTitle, bool added) {
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(
              added ? Icons.check_circle : Icons.remove_circle,
              color: Colors.white,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                added
                    ? '"$eventTitle" added to calendar!'
                    : '"$eventTitle" removed from calendar!',
              ),
            ),
          ],
        ),
        backgroundColor: added ? Colors.green.shade600 : AppTheme.textSecondary,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 90),
        duration: const Duration(seconds: 2),
      ),
    );
  }
}
