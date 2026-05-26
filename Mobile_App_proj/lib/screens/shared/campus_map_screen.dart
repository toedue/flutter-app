import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../config/theme.dart';
import '../../models/campus_location.dart';
import '../../providers/directory_provider.dart';
import '../../utils/map_launcher.dart';
import '../../widgets/astu_google_map.dart';
import '../../widgets/modern_card.dart';

class CampusMapScreen extends StatelessWidget {
  const CampusMapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<DirectoryProvider>();
    final locations = provider.locations;
    final mapHeight = (MediaQuery.sizeOf(context).height * 0.32).clamp(200.0, 280.0);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Campus Map'),
        actions: [
          IconButton(
            icon: const Icon(Icons.open_in_new),
            tooltip: 'Open in Google Maps',
            onPressed: openAstuInGoogleMaps,
          ),
        ],
      ),
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(
          parent: AlwaysScrollableScrollPhysics(),
        ),
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  AstuGoogleMap(height: mapHeight),
                  const SizedBox(height: 10),
                  FilledButton.tonalIcon(
                    onPressed: openAstuInGoogleMaps,
                    icon: const Icon(Icons.map),
                    label: const Text('Open full Google Maps (ASTU)'),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Scroll down for buildings • Pinch the map to zoom',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 11, color: Colors.grey.shade600),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
              child: TextField(
                decoration: const InputDecoration(
                  hintText: 'Search ASTU buildings...',
                  prefixIcon: Icon(Icons.search),
                ),
                onChanged: provider.setLocationQuery,
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: SizedBox(
              height: 44,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                itemCount: provider.locationCategories.length,
                itemBuilder: (context, i) {
                  final cat = provider.locationCategories[i];
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: FilterChip(
                      label: Text(cat),
                      selected: provider.locationCategory == cat,
                      onSelected: (_) => provider.setLocationCategory(cat),
                    ),
                  );
                },
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
            sliver: locations.isEmpty
                ? SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.all(32),
                      child: Center(
                        child: Text(
                          'No places found',
                          style: TextStyle(color: Colors.grey.shade600),
                        ),
                      ),
                    ),
                  )
                : SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, i) => _LocationTile(location: locations[i]),
                      childCount: locations.length,
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}

class _LocationTile extends StatelessWidget {
  final CampusLocation location;

  const _LocationTile({required this.location});

  IconData _iconForCategory(String cat) {
    switch (cat) {
      case 'Campus Entry':
        return Icons.door_front_door;
      case 'Academic':
        return Icons.menu_book;
      case 'Faculty':
        return Icons.apartment;
      case 'Administration':
        return Icons.account_balance;
      case 'Services':
        return Icons.support_agent;
      default:
        return Icons.place;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: ModernCard(
        padding: EdgeInsets.zero,
        onTap: () => _openDetail(context),
        child: ListTile(
          leading: CircleAvatar(
            backgroundColor: AppTheme.primary.withValues(alpha: 0.12),
            child: Icon(_iconForCategory(location.category), color: AppTheme.primary),
          ),
          title: Text(location.name, style: const TextStyle(fontWeight: FontWeight.w600)),
          subtitle: Text('${location.building} • ${location.floor}'),
          trailing: const Icon(Icons.chevron_right),
        ),
      ),
    );
  }

  void _openDetail(BuildContext context) {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            builder: (ctx) => Padding(
              padding: EdgeInsets.only(
                left: 24,
                right: 24,
                top: 24,
                bottom: MediaQuery.of(ctx).viewInsets.bottom + 24,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    location.name,
                    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  Chip(label: Text(location.category)),
                  const SizedBox(height: 12),
                  Text(location.description),
                  const SizedBox(height: 16),
                  FilledButton.icon(
                    onPressed: () {
                      Navigator.pop(ctx);
                      openCoordinatesInGoogleMaps(
                        location.latitude,
                        location.longitude,
                        label: location.name,
                      );
                    },
                    icon: const Icon(Icons.map),
                    label: const Text('Open in Google Maps'),
                  ),
                ],
              ),
            ),
          );
  }
}
