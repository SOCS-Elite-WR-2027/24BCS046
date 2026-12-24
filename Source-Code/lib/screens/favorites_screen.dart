import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../constants/app_routes.dart';
import '../constants/app_spacing.dart';
import '../providers/pet_provider.dart';
import '../utils/responsive.dart';
import '../widgets/empty_state_view.dart';
import '../widgets/pet_card.dart';
import '../widgets/responsive_container.dart';

/// Displays pets saved to local favorites.
class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<PetProvider>();
    final favorites = provider.favoritePets;
    final columns = Responsive.gridColumnCount(context);

    if (favorites.isEmpty) {
      return const EmptyStateView(
        icon: Icons.favorite_border,
        title: 'No favorites yet',
        message: 'Tap the heart icon on any pet card to save them here.',
      );
    }

    return ResponsiveContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Saved Pets (${favorites.length})',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: AppSpacing.md),
          Expanded(
            child: GridView.builder(
              itemCount: favorites.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: columns,
                crossAxisSpacing: AppSpacing.md,
                mainAxisSpacing: AppSpacing.md,
                mainAxisExtent: 332,
              ),
              itemBuilder: (context, index) {
                final pet = favorites[index];
                return PetCard(
                  pet: pet,
                  isFavorite: true,
                  onTap: () => Navigator.pushNamed(
                    context,
                    AppRoutes.petDetail,
                    arguments: pet,
                  ),
                  onToggleFavorite: () => provider.toggleFavorite(pet.id),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
