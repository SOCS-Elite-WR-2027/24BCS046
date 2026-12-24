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

/// Primary discovery screen displaying adoptable pets from local sample data.
class DiscoverPetsScreen extends StatelessWidget {
  const DiscoverPetsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<PetProvider>();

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
            'Browse verified pets from local shelters and rescue partners.',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: AppSpacing.md),
          TextField(
            onChanged: provider.setSearchQuery,
            decoration: const InputDecoration(
              hintText: 'Search by name, breed, or city...',
              prefixIcon: Icon(Icons.search),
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
                ...PetSpecies.values.map(
                  (species) => Padding(
                    padding: const EdgeInsets.only(right: AppSpacing.xs),
                    child: _SpeciesFilterChip(
                      label: _capitalize(species.name),
                      selected: provider.selectedSpecies == species,
                      onSelected: () => provider.setSpeciesFilter(species),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Expanded(
            child: pets.isEmpty
                ? EmptyStateView(
                    icon: Icons.pets_outlined,
                    title: 'No matching pets',
                    message:
                        'Try clearing your search or selecting a different category.',
                    actionLabel: 'Reset filters',
                    onAction: () {
                      provider.setSpeciesFilter(null);
                      provider.setSearchQuery('');
                    },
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

  static String _capitalize(String value) =>
      value.isEmpty ? value : '${value[0].toUpperCase()}${value.substring(1)}';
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
