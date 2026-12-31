import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../data/service_centres.dart';
import '../state/eligia_state.dart';

class NearbyCentresScreen extends StatefulWidget {
  const NearbyCentresScreen({
    super.key,
    required this.state,
  });

  final EligiaState state;

  @override
  State<NearbyCentresScreen> createState() => _NearbyCentresScreenState();
}

class _NearbyCentresScreenState extends State<NearbyCentresScreen> {
  String _selectedType = 'All';

  static const List<String> _types = [
    'All',
    'e-Sevai / CSC',
    'Revenue / Tahsildar',
    'Bank / DBT',
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final profile = widget.state.profile;

    final centres = ServiceCentreDirectory.findNearby(
      city: profile.city,
      state: profile.state,
      typeFilter: _selectedType,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Nearby Service Centres'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        children: [
          Card(
            color: scheme.primaryContainer.withValues(alpha: 0.65),
            child: ListTile(
              leading: Icon(
                Icons.my_location_rounded,
                color: scheme.onPrimaryContainer,
              ),
              title: Text(
                profile.formattedLocation.isEmpty
                    ? 'Current Location'
                    : profile.formattedLocation,
                style: theme.textTheme.titleSmall?.copyWith(
                  color: scheme.onPrimaryContainer,
                  fontWeight: FontWeight.w800,
                ),
              ),
              subtitle: Text(
                'Showing ${centres.length} government service centres near you',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: scheme.onPrimaryContainer,
                ),
              ),
            ),
          ),
          const SizedBox(height: 14),
          SizedBox(
            height: 42,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: _types.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final t = _types[index];
                return ChoiceChip(
                  selected: _selectedType == t,
                  label: Text(t),
                  onSelected: (_) => setState(() => _selectedType = t),
                );
              },
            ),
          ),
          const SizedBox(height: 16),
          ...centres.map(
            (centre) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: scheme.secondaryContainer,
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              '${centre.distanceKm.toStringAsFixed(1)} km away',
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: scheme.onSecondaryContainer,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                          const Spacer(),
                          Text(
                            centre.type,
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: scheme.primary,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        centre.name,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${centre.address}, ${centre.city}',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Hours: ${centre.hours} · Helpline: ${centre.helpline}',
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: centre.services
                            .map(
                              (s) => Chip(
                                label: Text(s),
                                visualDensity: VisualDensity.compact,
                              ),
                            )
                            .toList(),
                      ),
                      const SizedBox(height: 10),
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton.icon(
                          onPressed: () {
                            final full = '${centre.name}, ${centre.address}, ${centre.city}';
                            Clipboard.setData(ClipboardData(text: full));
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                behavior: SnackBarBehavior.floating,
                                content: Text('Centre address copied to clipboard'),
                              ),
                            );
                          },
                          icon: const Icon(Icons.copy_rounded, size: 16),
                          label: const Text('Copy Address'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
