import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../constants/app_colors.dart';
import '../constants/app_routes.dart';
import '../constants/app_spacing.dart';
import '../models/pet_model.dart';
import '../providers/pet_provider.dart';
import '../providers/user_provider.dart';
import '../utils/responsive.dart';
import '../widgets/empty_state_view.dart';
import '../widgets/pet_card.dart';
import '../widgets/responsive_container.dart';

/// Main Home Screen featuring user welcome, search, categories, featured & recent pets.
class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.onSelectCategory,
    required this.onExploreAll,
  });

  final ValueChanged<PetSpecies> onSelectCategory;
  final VoidCallback onExploreAll;

  static const List<({PetSpecies species, String label, IconData icon})>
      _categories = [
    (species: PetSpecies.dog, label: 'Dogs', icon: Icons.pets),
    (species: PetSpecies.cat, label: 'Cats', icon: Icons.cruelty_free),
    (
      species: PetSpecies.rabbit,
      label: 'Rabbits',
      icon: Icons.bedroom_baby_outlined,
    ),
    (species: PetSpecies.bird, label: 'Birds', icon: Icons.flutter_dash),
  ];

  @override
  Widget build(BuildContext context) {
    final petProvider = context.watch<PetProvider>();
    final userProvider = context.watch<UserProvider>();
    final textTheme = Theme.of(context).textTheme;

    if (petProvider.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (petProvider.errorMessage != null) {
      return EmptyStateView(
        icon: Icons.error_outline,
        title: 'Could not load pets',
        message: petProvider.errorMessage!,
        actionLabel: 'Retry',
        onAction: petProvider.loadInitialData,
      );
    }

    final query = petProvider.searchQuery.trim();
    final featured = petProvider.featuredPets;
    final recent = petProvider.recentlyAddedPets;
    final columns = Responsive.gridColumnCount(context);

    return SingleChildScrollView(
      child: ResponsiveContainer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _WelcomeBanner(userName: userProvider.displayName),
            const SizedBox(height: AppSpacing.md),
            TextField(
              onChanged: petProvider.setSearchQuery,
              decoration: InputDecoration(
                hintText: 'Search pets by name, breed, or city...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: query.isNotEmpty
                    ? IconButton(
                        tooltip: 'Clear search',
                        onPressed: () => petProvider.setSearchQuery(''),
                        icon: const Icon(Icons.close),
                      )
                    : null,
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            Text('Categories', style: textTheme.titleLarge),
            const SizedBox(height: AppSpacing.sm),
            Wrap(
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.sm,
              children: _categories
                  .map(
                    (cat) => _CategoryTile(
                      label: cat.label,
                      icon: cat.icon,
                      onTap: () => onSelectCategory(cat.species),
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: AppSpacing.lg),
            if (query.isNotEmpty) ...[
              _SectionTitle(
                title: 'Search Results (${petProvider.filteredPets.length})',
                actionLabel: 'See all in Explore',
                onAction: onExploreAll,
              ),
              const SizedBox(height: AppSpacing.sm),
              _PetGrid(
                pets: petProvider.filteredPets,
                columns: columns,
                petProvider: petProvider,
              ),
            ] else ...[
              _SectionTitle(
                title: 'Featured Pets',
                actionLabel: 'Explore all',
                onAction: onExploreAll,
              ),
              const SizedBox(height: AppSpacing.sm),
              SizedBox(
                height: 332,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: featured.length,
                  separatorBuilder: (_, _) =>
                      const SizedBox(width: AppSpacing.md),
                  itemBuilder: (context, index) {
                    final pet = featured[index];
                    return SizedBox(
                      width: 280,
                      child: PetCard(
                        pet: pet,
                        isFavorite: petProvider.isFavorite(pet.id),
                        onTap: () => Navigator.pushNamed(
                          context,
                          AppRoutes.petDetail,
                          arguments: pet,
                        ),
                        onToggleFavorite: () =>
                            petProvider.toggleFavorite(pet.id),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              _SectionTitle(
                title: 'Recently Added',
                actionLabel: 'View all',
                onAction: onExploreAll,
              ),
              const SizedBox(height: AppSpacing.sm),
              _PetGrid(
                pets: recent,
                columns: columns,
                petProvider: petProvider,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _WelcomeBanner extends StatelessWidget {
  const _WelcomeBanner({required this.userName});

  final String userName;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.primaryLight, AppColors.secondaryLight],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Welcome, $userName!',
            style: textTheme.headlineMedium,
          ),
          const SizedBox(height: AppSpacing.xxs),
          Text(
            'Find your forever friend from trusted local shelters.',
            style: textTheme.bodyLarge?.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

class _CategoryTile extends StatelessWidget {
  const _CategoryTile({
    required this.label,
    required this.icon,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.sm,
          ),
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.border),
            borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircleAvatar(
                radius: 16,
                backgroundColor: AppColors.primaryLight,
                child: Icon(icon, size: 18, color: AppColors.primary),
              ),
              const SizedBox(width: AppSpacing.xs),
              Text(
                label,
                style: Theme.of(context).textTheme.labelLarge,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({
    required this.title,
    required this.actionLabel,
    required this.onAction,
  });

  final String title;
  final String actionLabel;
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            title,
            style: Theme.of(context).textTheme.titleLarge,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        TextButton(onPressed: onAction, child: Text(actionLabel)),
      ],
    );
  }
}

class _PetGrid extends StatelessWidget {
  const _PetGrid({
    required this.pets,
    required this.columns,
    required this.petProvider,
  });

  final List<PetModel> pets;
  final int columns;
  final PetProvider petProvider;

  @override
  Widget build(BuildContext context) {
    if (pets.isEmpty) {
      return const EmptyStateView(
        icon: Icons.pets_outlined,
        title: 'No matching pets',
        message: 'Try a different search term or browse all pets in Explore.',
      );
    }

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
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
          isFavorite: petProvider.isFavorite(pet.id),
          onTap: () => Navigator.pushNamed(
            context,
            AppRoutes.petDetail,
            arguments: pet,
          ),
          onToggleFavorite: () => petProvider.toggleFavorite(pet.id),
        );
      },
    );
  }
}
