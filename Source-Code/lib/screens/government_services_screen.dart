import 'package:flutter/material.dart';

import '../data/home_sections.dart';
import '../models/opportunity.dart';
import '../state/eligia_state.dart';
import '../widgets/home/service_detail_sheet.dart';
import '../widgets/opportunity_card.dart';
import 'nearby_centres_screen.dart';
import 'opportunity_detail_sheet.dart';

enum _ServiceTab {
  all('All'),
  certificates('Certificates'),
  schemes('Govt. Schemes');

  const _ServiceTab(this.label);

  final String label;
}

class GovernmentServicesScreen extends StatefulWidget {
  const GovernmentServicesScreen({
    super.key,
    required this.state,
  });

  final EligiaState state;

  @override
  State<GovernmentServicesScreen> createState() =>
      _GovernmentServicesScreenState();
}

class _GovernmentServicesScreenState extends State<GovernmentServicesScreen> {
  _ServiceTab _tab = _ServiceTab.all;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    final certificates = HomeSectionsData.governmentServices;
    final schemes = widget.state.rankedOpportunities
        .where((o) => o.category == OpportunityCategory.scheme)
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Government Services'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        children: [
          Text(
            'Student Certificates & Government Schemes',
            style: theme.textTheme.titleLarge,
          ),
          const SizedBox(height: 4),
          Text(
            'Step-by-step guides for essential certificates and active welfare schemes.',
            style: theme.textTheme.bodySmall?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 14),
          Card(
            clipBehavior: Clip.antiAlias,
            color: scheme.primaryContainer.withValues(alpha: 0.55),
            child: ListTile(
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => NearbyCentresScreen(state: widget.state),
                ),
              ),
              leading: Icon(
                Icons.location_on_rounded,
                color: scheme.onPrimaryContainer,
              ),
              title: Text(
                'Find Nearby Service Centres',
                style: theme.textTheme.titleSmall?.copyWith(
                  color: scheme.onPrimaryContainer,
                  fontWeight: FontWeight.w800,
                ),
              ),
              subtitle: Text(
                'Locate e-Sevai, Tahsildar & Bank DBT centres near ${widget.state.profile.city}',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: scheme.onPrimaryContainer,
                ),
              ),
              trailing: Icon(
                Icons.arrow_forward_ios_rounded,
                size: 16,
                color: scheme.onPrimaryContainer,
              ),
            ),
          ),
          const SizedBox(height: 14),
          SizedBox(
            height: 42,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: _ServiceTab.values.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final t = _ServiceTab.values[index];
                return ChoiceChip(
                  selected: _tab == t,
                  label: Text(t.label),
                  onSelected: (_) => setState(() => _tab = t),
                );
              },
            ),
          ),
          const SizedBox(height: 18),
          if (_tab == _ServiceTab.all || _tab == _ServiceTab.certificates) ...[
            Text('Student Certificates & Portals', style: theme.textTheme.titleMedium),
            const SizedBox(height: 10),
            ...certificates.map((service) {
              final tint = isDark
                  ? Color.lerp(service.accentColor, Colors.white, 0.28)!
                  : service.accentColor;
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Card(
                  clipBehavior: Clip.antiAlias,
                  child: ListTile(
                    onTap: () => showGovernmentServiceSheet(
                      context,
                      service: service,
                    ),
                    leading: Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: service.accentColor.withValues(
                          alpha: isDark ? 0.24 : 0.12,
                        ),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(service.icon, color: tint, size: 22),
                    ),
                    title: Text(
                      service.title,
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    subtitle: Text(
                      '${service.department} · ${service.turnaround} · ${service.feeLabel}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    trailing: const Icon(Icons.chevron_right_rounded),
                  ),
                ),
              );
            }),
            const SizedBox(height: 14),
          ],
          if (_tab == _ServiceTab.all || _tab == _ServiceTab.schemes) ...[
            Text('Active Government Schemes', style: theme.textTheme.titleMedium),
            const SizedBox(height: 10),
            ...schemes.map(
              (opp) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: OpportunityCard(
                  opportunity: opp,
                  result: widget.state.evaluate(opp),
                  isSaved: widget.state.isSaved(opp.id),
                  onToggleSave: () => widget.state.toggleSaved(opp.id),
                  onTap: () => showOpportunityDetailSheet(
                    context,
                    opportunity: opp,
                    state: widget.state,
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
