import 'package:material_ui/material_ui.dart';

import '../app.dart';
import '../models/pet.dart';
import '../widgets/pet_avatar.dart';
import 'request_form_screen.dart';

class PetDetailScreen extends StatefulWidget {
  const PetDetailScreen({super.key, required this.petId, this.openRequest = false});
  final String petId;
  final bool openRequest;

  @override
  State<PetDetailScreen> createState() => _PetDetailScreenState();
}

class _PetDetailScreenState extends State<PetDetailScreen> {
  bool _opened = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (widget.openRequest && !_opened) {
      _opened = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _openRequest(context);
      });
    }
  }

  void _openRequest(BuildContext context) {
    final pet = AppStateScope.of(context).petById(widget.petId);
    if (pet == null) return;
    Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => RequestFormScreen(petId: pet.id)));
  }

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    final pet = state.petById(widget.petId);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    if (pet == null) {
      return Scaffold(appBar: AppBar(), body: const Center(child: Text('Pet not found')));
    }
    final canAdopt = pet.status == PetStatus.available;
    return Scaffold(
      appBar: AppBar(
        title: Text(pet.name),
        actions: [
          IconButton(
            tooltip: 'Favorite',
            onPressed: () => state.toggleFavorite(pet.id),
            icon: Icon(state.isFavorite(pet.id) ? Icons.favorite : Icons.favorite_border,
                color: state.isFavorite(pet.id) ? scheme.error : null),
          ),
        ],
      ),
      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 900),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
            children: [
              Hero(
                tag: 'pet-${pet.id}',
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(28),
                  child: AspectRatio(aspectRatio: 1.3, child: PetAvatar(pet: pet)),
                ),
              ),
              const SizedBox(height: 18),
              Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(pet.name, style: theme.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w900)),
                  const SizedBox(height: 4),
                  Text('${pet.breed} • ${pet.location}', style: theme.textTheme.bodyLarge?.copyWith(color: scheme.onSurfaceVariant)),
                ])),
                _StatusPill(status: pet.status),
              ]),
              const SizedBox(height: 16),
              Wrap(spacing: 10, runSpacing: 10, children: [
                _InfoChip(icon: Icons.cake_outlined, label: pet.ageLabel),
                _InfoChip(icon: pet.gender == 'Female' ? Icons.female : Icons.male, label: pet.gender),
                _InfoChip(icon: Icons.straighten, label: pet.size.label),
                _InfoChip(icon: Icons.pets_outlined, label: pet.species.label),
              ]),
              const SizedBox(height: 20),
              Text('About ${pet.name}', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
              const SizedBox(height: 8),
              Text(pet.description, style: theme.textTheme.bodyLarge?.copyWith(height: 1.5, color: scheme.onSurfaceVariant)),
              const SizedBox(height: 18),
              Card(child: Padding(padding: const EdgeInsets.all(16), child: Column(children: [
                _DetailRow(icon: Icons.local_hospital_outlined, label: 'Health', value: pet.healthNotes),
                const Divider(height: 20),
                _DetailRow(icon: Icons.home_work_outlined, label: 'Shelter', value: pet.shelterName),
                const Divider(height: 20),
                _DetailRow(icon: Icons.place_outlined, label: 'Location', value: pet.location),
              ]))),
              const SizedBox(height: 22),
              FilledButton.icon(
                onPressed: canAdopt ? () => _openRequest(context) : null,
                icon: const Icon(Icons.volunteer_activism),
                label: Text(canAdopt ? 'Adopt Now' : 'Not available for adoption'),
              ),
              if (!canAdopt) ...[
                const SizedBox(height: 8),
                Text('This pet is currently ${pet.status.label.toLowerCase()}. You can still favorite it or browse other pets.',
                    textAlign: TextAlign.center, style: theme.textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant)),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  const _InfoChip({required this.icon, required this.label});
  final IconData icon; final String label;
  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(color: scheme.surfaceContainerHighest, borderRadius: BorderRadius.circular(999)),
      child: Row(mainAxisSize: MainAxisSize.min, children: [Icon(icon, size: 18, color: scheme.primary), const SizedBox(width: 6), Text(label)]),
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({required this.icon, required this.label, required this.value});
  final IconData icon; final String label; final String value;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Icon(icon, size: 20, color: theme.colorScheme.primary),
      const SizedBox(width: 12),
      SizedBox(width: 72, child: Text(label, style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w700))),
      Expanded(child: Text(value, style: theme.textTheme.bodyMedium)),
    ]);
  }
}

class _StatusPill extends StatelessWidget {
  const _StatusPill({required this.status});
  final PetStatus status;
  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final (bg, fg) = switch (status) {
      PetStatus.available => (scheme.primaryContainer, scheme.onPrimaryContainer),
      PetStatus.pending => (scheme.tertiaryContainer, scheme.onTertiaryContainer),
      PetStatus.adopted => (scheme.surfaceContainerHighest, scheme.onSurfaceVariant),
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(999)),
      child: Text(status.label, style: TextStyle(color: fg, fontWeight: FontWeight.w700)),
    );
  }
}
