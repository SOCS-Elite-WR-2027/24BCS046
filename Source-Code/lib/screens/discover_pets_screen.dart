import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../constants/app_colors.dart';
import '../constants/app_routes.dart';
import '../constants/app_spacing.dart';
import '../models/pet_model.dart';
import '../providers/pet_provider.dart';
import '../utils/responsive.dart';
import '../widgets/empty_state_view.dart';
import '../widgets/pet_card.dart';
import '../widgets/responsive_container.dart';

/// Pet Listings screen with search, category/attribute filters, and sorting.
class DiscoverPetsScreen extends StatefulWidget {
  const DiscoverPetsScreen({super.key});

  @override
  State<DiscoverPetsScreen> createState() => _DiscoverPetsScreenState();
}

class _DiscoverPetsScreenState extends State<DiscoverPetsScreen> {
  final TextEditingController _searchController = TextEditingController();

  static const List<({PetSpecies species, String label})> _categoryOptions = [
    (species: PetSpecies.dog, label: 'Dogs'),
    (species: PetSpecies.cat, label: 'Cats'),
    (species: PetSpecies.rabbit, label: 'Rabbits'),
    (species: PetSpecies.bird, label: 'Birds'),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<PetProvider>();

    if (_searchController.text != provider.searchQuery) {
      _searchController.value = TextEditingValue(
        text: provider.searchQuery,
        selection: TextSelection.collapsed(
          offset: provider.searchQuery.length,
        ),
      );
    }

    if (provider.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (provider.errorMessage != null) {
      return EmptyStateView(
        icon: Icons.error_outline,
        title: 'Could not load pets',
        message: provider.errorMessage!,
        actionLabel: 'Retry',
        onAction: provider.loadInitialData,
      );
    }

    final pets = provider.filteredPets;
    final columns = Responsive.gridColumnCount(context);

    return ResponsiveContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Find your new best friend',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            'Search by name or breed, filter by attributes, and sort listings.',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: AppSpacing.md),
          TextField(
            controller: _searchController,
            onChanged: provider.setSearchQuery,
            decoration: InputDecoration(
              hintText: 'Search by name or breed...',
              prefixIcon: const Icon(Icons.search),
              suffixIcon: provider.searchQuery.isNotEmpty
                  ? IconButton(
                      tooltip: 'Clear search',
                      onPressed: () => provider.setSearchQuery(''),
                      icon: const Icon(Icons.close),
                    )
                  : null,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _SpeciesFilterChip(
                  label: 'All',
                  selected: provider.selectedSpecies == null,
                  onSelected: () => provider.setSpeciesFilter(null),
                ),
                const SizedBox(width: AppSpacing.xs),
                ..._categoryOptions.map(
                  (option) => Padding(
                    padding: const EdgeInsets.only(right: AppSpacing.xs),
                    child: _SpeciesFilterChip(
                      label: option.label,
                      selected: provider.selectedSpecies == option.species,
                      onSelected: () =>
                          provider.setSpeciesFilter(option.species),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Wrap(
            spacing: AppSpacing.xs,
            runSpacing: AppSpacing.xs,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              _FilterDropdown<PetAgeGroup?>(
                label: 'Age',
                value: provider.selectedAgeGroup,
                items: const [
                  DropdownMenuItem(value: null, child: Text('All Ages')),
                  DropdownMenuItem(
                    value: PetAgeGroup.underOneYear,
                    child: Text('Under 1 yr'),
                  ),
                  DropdownMenuItem(
                    value: PetAgeGroup.oneYearPlus,
                    child: Text('1+ yrs'),
                  ),
                ],
                onChanged: provider.setAgeGroupFilter,
              ),
              _FilterDropdown<String?>(
                label: 'Gender',
                value: provider.selectedGender,
                items: [
                  const DropdownMenuItem(
                    value: null,
                    child: Text('All Genders'),
                  ),
                  ...provider.availableGenders.map(
                    (g) => DropdownMenuItem(value: g, child: Text(g)),
                  ),
                ],
                onChanged: provider.setGenderFilter,
              ),
              _FilterDropdown<String?>(
                label: 'Location',
                value: provider.selectedLocation,
                items: [
                  const DropdownMenuItem(
                    value: null,
                    child: Text('All Locations'),
                  ),
                  ...provider.availableLocations.map(
                    (l) => DropdownMenuItem(value: l, child: Text(l)),
                  ),
                ],
                onChanged: provider.setLocationFilter,
              ),
              _FilterDropdown<PetSortOrder>(
                label: 'Sort',
                value: provider.sortOrder,
                items: const [
                  DropdownMenuItem(
                    value: PetSortOrder.newest,
                    child: Text('Newest'),
                  ),
                  DropdownMenuItem(
                    value: PetSortOrder.oldest,
                    child: Text('Oldest'),
                  ),
                ],
                onChanged: (order) {
                  if (order != null) provider.setSortOrder(order);
                },
              ),
              if (provider.hasActiveFilters)
                TextButton.icon(
                  onPressed: provider.resetFilters,
                  icon: const Icon(Icons.refresh, size: 18),
                  label: const Text('Reset'),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Expanded(
            child: pets.isEmpty
                ? EmptyStateView(
                    icon: Icons.pets_outlined,
                    title: 'No pets found',
                    message:
                        'No pets match your current search or filter criteria.',
                    actionLabel: 'Reset filters',
                    onAction: provider.resetFilters,
                  )
                : GridView.builder(
                    itemCount: pets.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: columns,
                      crossAxisSpacing: AppSpacing.md,
                      mainAxisSpacing: AppSpacing.md,
                      mainAxisExtent: 332,
                    ),
                    itemBuilder: (context, index) {
                      final pet = pets[index];
                      return PetCard(
                        pet: pet,
                        isFavorite: provider.isFavorite(pet.id),
                        onTap: () => Navigator.pushNamed(
                          context,
                          AppRoutes.petDetail,
                          arguments: pet,
                        ),
                        onToggleFavorite: () =>
                            provider.toggleFavorite(pet.id),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _SpeciesFilterChip extends StatelessWidget {
  const _SpeciesFilterChip({
    required this.label,
    required this.selected,
    required this.onSelected,
  });

  final String label;
  final bool selected;
  final VoidCallback onSelected;

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      label: Text(label),
      selected: selected,
      selectedColor: AppColors.primaryLight,
      labelStyle: TextStyle(
        color: selected ? AppColors.primaryDark : AppColors.textSecondary,
        fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
      ),
      onSelected: (_) => onSelected(),
    );
  }
}

class _FilterDropdown<T> extends StatelessWidget {
  const _FilterDropdown({
    required this.label,
    required this.value,
    required this.items,
    required this.onChanged,
  });

  final String label;
  final T value;
  final List<DropdownMenuItem<T>> items;
  final ValueChanged<T?> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        border: Border.all(color: AppColors.border),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<T>(
          value: value,
          items: items,
          onChanged: onChanged,
          isDense: true,
          hint: Text(label),
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w500,
              ),
        ),
      ),
    );
  }
}
