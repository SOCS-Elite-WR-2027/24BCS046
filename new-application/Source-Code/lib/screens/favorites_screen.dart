import "package:flutter/material.dart";

import "../app.dart";
import "../models/pet.dart";
import "../widgets/pet_card.dart";
import "pet_detail_screen.dart";

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    final favs = state.favoritePets;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final width = MediaQuery.sizeOf(context).width;
    final cross = width >= 1000 ? 4 : width >= 700 ? 3 : 2;

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
      children: [
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Favorites', style: theme.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w800)),
                  const SizedBox(height: 4),
                  Text(
                    favs.isEmpty
                        ? 'Pets you saved for later.'
                        : '${favs.length} ${favs.length == 1 ? 'pet' : 'pets'} saved for later.',
                    style: theme.textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
                  ),
                ],
              ),
            ),
            if (favs.isNotEmpty)
              TextButton.icon(
                onPressed: () => state.clearFavorites(),
                icon: const Icon(Icons.delete_sweep_outlined),
                label: const Text('Clear all'),
              ),
          ],
        ),
        const SizedBox(height: 16),
        if (favs.isEmpty)
          Card(child: Padding(padding: const EdgeInsets.all(32), child: Column(children: [
            Icon(Icons.favorite_border, size: 56, color: scheme.primary),
            const SizedBox(height: 12),
            Text('No favorites yet', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
            const SizedBox(height: 6),
            Text('Tap the heart on any pet to keep it here.', style: theme.textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant)),
          ])))
        else
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: favs.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: cross, mainAxisSpacing: 14, crossAxisSpacing: 14, childAspectRatio: 0.78),
            itemBuilder: (context, i) {
              final pet = favs[i];
              return PetCard(
                pet: pet,
                favorite: true,
                onFavorite: () => state.toggleFavorite(pet.id),
                onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => PetDetailScreen(petId: pet.id))),
                onAdopt: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => PetDetailScreen(petId: pet.id, openRequest: true))),
              );
            },
          ),
      ],
    );
  }
}
