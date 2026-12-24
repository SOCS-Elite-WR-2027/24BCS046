import 'package:material_ui/material_ui.dart';

import '../app.dart';
import '../models/pet.dart';
import '../widgets/empty_state.dart';
import '../widgets/pet_card.dart';
import 'pet_detail_screen.dart';

/// Pets menu (2nd tab): browse all rescued pets with search and filters.
class PetsScreen extends StatefulWidget {
  const PetsScreen({super.key, this.initialSpecies});

  final PetSpecies? initialSpecies;

  @override
  State<PetsScreen> createState() => _PetsScreenState();
}

class _PetsScreenState extends State<PetsScreen> {
  final TextEditingController _search = TextEditingController();
  PetSpecies? _species;
  PetSize? _size;
  PetStatus? _status;
  String _query = '';

  @override
  void initState() {
    super.initState();
    _species = widget.initialSpecies;
  }

  @override
  void didUpdateWidget(covariant PetsScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.initialSpecies != oldWidget.initialSpecies &&
        widget.initialSpecies != null) {
      _species = widget.initialSpecies;
    }
  }

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    final pets = state.pets.where((p) {
      final q = _query.trim().toLowerCase();
      final matchesQuery = q.isEmpty ||
          p.name.toLowerCase().contains(q) ||
          p.breed.toLowerCase().contains(q) ||
          p.location.toLowerCase().contains(q) ||
          p.shelterName.toLowerCase().contains(q);
      final matchesSpecies = _species == null || p.species == _species;
      final matchesSize = _size == null || p.size == _size;
      final matchesStatus = _status == null || p.status == _status;
      return matchesQuery && matchesSpecies && matchesSize && matchesStatus;
    }).toList();

    final width = MediaQuery.sizeOf(context).width;
    final crossAxisCount = width >= 1000
        ? 4
        : width >= 700
            ? 3
            : 2;

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
      children: <Widget>[
        Text(
          'Find a pet',
          style: theme.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 4),
        Text(
          'Search rescued dogs and cats from local shelters and find your perfect match.',
          style: theme.textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
        ),
        const SizedBox(height: 16),
        TextField(
          controller: _search,
          onChanged: (v) => setState(() => _query = v),
          textInputAction: TextInputAction.search,
          decoration: InputDecoration(
            hintText: 'Search by name, breed, shelter, or location',
            prefixIcon: const Icon(Icons.search),
            suffixIcon: _query.isEmpty
                ? null
                : IconButton(
                    tooltip: 'Clear search',
                    icon: const Icon(Icons.clear),
                    onPressed: () {
                      _search.clear();
                      setState(() => _query = '');
                    },
                  ),
          ),
        ),
        const SizedBox(height: 14),
        Text('Species', style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w700)),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: <Widget>[
            ChoiceChip(
              label: const Text('All'),
              selected: _species == null,
              onSelected: (_) => setState(() => _species = null),
            ),
            ChoiceChip(
              avatar: const Text('🐶'),
              label: const Text('Dogs'),
              selected: _species == PetSpecies.dog,
              onSelected: (_) => setState(() => _species = PetSpecies.dog),
            ),
            ChoiceChip(
              avatar: const Text('🐱'),
              label: const Text('Cats'),
              selected: _species == PetSpecies.cat,
              onSelected: (_) => setState(() => _species = PetSpecies.cat),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Text('Size', style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w700)),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: <Widget>[
            ChoiceChip(
              label: const Text('Any size'),
              selected: _size == null,
              onSelected: (_) => setState(() => _size = null),
            ),
            for (final s in PetSize.values)
              ChoiceChip(
                label: Text(s.label),
                selected: _size == s,
                onSelected: (_) => setState(() => _size = s),
              ),
          ],
        ),
        const SizedBox(height: 12),
        Text('Status', style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w700)),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: <Widget>[
            ChoiceChip(
              label: const Text('Any status'),
              selected: _status == null,
              onSelected: (_) => setState(() => _status = null),
            ),
            for (final s in PetStatus.values)
              ChoiceChip(
                label: Text(s.label),
                selected: _status == s,
                onSelected: (_) => setState(() => _status = s),
              ),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: <Widget>[
            Expanded(
              child: Text(
                '${pets.length} ${pets.length == 1 ? 'pet' : 'pets'} found',
                style: theme.textTheme.labelLarge?.copyWith(color: scheme.onSurfaceVariant),
              ),
            ),
            if (_query.isNotEmpty || _species != null || _size != null || _status != null)
              TextButton.icon(
                onPressed: () {
                  _search.clear();
                  setState(() {
                    _query = '';
                    _species = null;
                    _size = null;
                    _status = null;
                  });
                },
                icon: const Icon(Icons.filter_alt_off_outlined),
                label: const Text('Clear filters'),
              ),
          ],
        ),
        const SizedBox(height: 10),
        if (pets.isEmpty)
          const Card(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 12),
              child: EmptyState(
                icon: Icons.search_off,
                title: 'No pets match your filters',
                message: 'Try a different name, breed, location, or clear the filters to see more rescued friends.',
              ),
            ),
          )
        else
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: pets.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: crossAxisCount,
              mainAxisSpacing: 14,
              crossAxisSpacing: 14,
              childAspectRatio: width < 420 ? 0.72 : 0.78,
            ),
            itemBuilder: (context, index) {
              final pet = pets[index];
              return PetCard(
                pet: pet,
                favorite: state.isFavorite(pet.id),
                onFavorite: () => state.toggleFavorite(pet.id),
                onTap: () => _openPet(context, pet),
                onAdopt: () => _openPet(context, pet, openRequest: true),
              );
            },
          ),
      ],
    );
  }

  void _openPet(BuildContext context, Pet pet, {bool openRequest = false}) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => PetDetailScreen(petId: pet.id, openRequest: openRequest),
      ),
    );
  }
}
