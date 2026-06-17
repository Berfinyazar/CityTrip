import 'package:flutter/material.dart';
import '../core/theme.dart';
import '../models/place_model.dart';
import '../core/favorites_service.dart';

class PlaceCard extends StatefulWidget {
  final Place place;
  final VoidCallback onTap;
  final double? width;
  final bool compact;

  const PlaceCard({
    super.key,
    required this.place,
    required this.onTap,
    this.width,
    this.compact = false,
  });

  @override
  State<PlaceCard> createState() => _PlaceCardState();
}

class _PlaceCardState extends State<PlaceCard> {
  bool _isFavorite = false;

  @override
  void initState() {
    super.initState();
    _checkFavorite();
  }

  Future<void> _checkFavorite() async {
    final isFav = await FavoritesService.isFavorite(widget.place.id);
    if (mounted) {
      setState(() {
        _isFavorite = isFav;
      });
    }
  }

  Future<void> _toggleFavorite() async {
    await FavoritesService.toggleFavorite(widget.place);
    setState(() {
      _isFavorite = !_isFavorite;
    });
  }

  @override
  Widget build(BuildContext context) {
    final cardWidth = widget.width;

    return SizedBox(
      width: cardWidth,
      child: InkWell(
        onTap: widget.onTap,
        borderRadius: BorderRadius.circular(24),
        child: Container(
          margin: const EdgeInsets.only(bottom: 16),
          decoration: BoxDecoration(
            color: Theme.of(context).cardTheme.color,
            borderRadius: BorderRadius.circular(24),
            boxShadow: const [
              BoxShadow(
                color: AppTheme.shadowColor,
                blurRadius: 20,
                offset: Offset(0, 8),
              ),
            ],
          ),
          child: widget.compact ? _buildVerticalCard(context) : _buildHorizontalCard(context),
        ),
      ),
    );
  }

  Widget _buildHorizontalCard(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          _buildImage(
            width: 104,
            height: 104,
            borderRadius: 18,
          ),
          const SizedBox(width: 14),
          Expanded(
            child: _buildInfo(context),
          ),
        ],
      ),
    );
  }

  Widget _buildVerticalCard(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildImage(
          width: double.infinity,
          height: 170,
          borderRadius: 24,
        ),
        Padding(
          padding: const EdgeInsets.all(14),
          child: _buildInfo(context),
        ),
      ],
    );
  }

  Widget _buildImage({
    required double width,
    required double height,
    required double borderRadius,
  }) {
    return Stack(
      children: [
        Hero(
          tag: 'place_image_${widget.place.id}',
          child: ClipRRect(
            borderRadius: BorderRadius.circular(borderRadius),
            child: Image.network(
              widget.place.imageUrl,
              headers: const {'User-Agent': 'CityTripApp/1.0'},
              width: width,
              height: height,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: width,
                  height: height,
                  color: const Color(0xFFE5E7EB),
                  child: const Icon(
                    Icons.image_not_supported_outlined,
                    color: AppTheme.textSecondary,
                  ),
                );
              },
            ),
          ),
        ),
        Positioned(
          top: 8,
          right: 8,
          child: GestureDetector(
            onTap: _toggleFavorite,
            child: CircleAvatar(
              radius: 16,
              backgroundColor: Colors.white.withOpacity(0.9),
              child: Icon(
                _isFavorite ? Icons.favorite : Icons.favorite_border,
                color: _isFavorite ? Colors.red : Colors.grey,
                size: 18,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildInfo(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.place.name,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            const Icon(
              Icons.location_on_outlined,
              size: 17,
              color: AppTheme.primaryColor,
            ),
            const SizedBox(width: 4),
            Expanded(
              child: Text(
                widget.place.city,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            _chip(
              icon: Icons.category_outlined,
              text: widget.place.category,
            ),
            _chip(
              icon: Icons.star_rounded,
              text: widget.place.rating.toString(),
              iconColor: Colors.amber,
            ),
          ],
        ),
      ],
    );
  }

  Widget _chip({
    required IconData icon,
    required String text,
    Color? iconColor,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 15,
            color: iconColor ?? AppTheme.textSecondary,
          ),
          const SizedBox(width: 4),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 110),
            child: Text(
              text,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: AppTheme.textSecondary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}