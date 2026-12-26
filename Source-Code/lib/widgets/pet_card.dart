import 'package:material_ui/material_ui.dart';
import '../constants/app_colors.dart';
import '../constants/app_spacing.dart';
import '../models/pet_model.dart';
import 'status_badge.dart';

/// Rounded, accessible pet summary card used across discovery and favorites.
class PetCard extends StatelessWidget {
  const PetCard({
    super.key,
    required this.pet,
    required this.isFavorite,
    required this.onTap,
    required this.onToggleFavorite,
  });

  final PetModel pet;
  final bool isFavorite;
  final VoidCallback onTap;
  final VoidCallback onToggleFavorite;

  IconData _speciesIcon(PetSpecies species) {
    return switch (species) {
      PetSpecies.dog => Icons.pets,
      PetSpecies.cat => Icons.cruelty_free,
      PetSpecies.rabbit => Icons.bedroom_baby_outlined,
      PetSpecies.bird => Icons.flutter_dash,
      PetSpecies.other => Icons.favorite_outline,
    };
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 140,
              width: double.infinity,
              color: AppColors.primaryLight,
              child: Stack(
                children: [
                  if (pet.imageUrl.isNotEmpty)
                    Positioned.fill(
                      child: Image.network(
                        pet.imageUrl,
                        fit: BoxFit.cover,
                        errorBuilder: (_, _, _) => Center(
                          child: Icon(
                            _speciesIcon(pet.species),
                            size: 56,
                            color: AppColors.primary,
                            semanticLabel: '${pet.species.name} illustration',
                          ),
                        ),
                      ),
                    )
                  else
                    Center(
                      child: Icon(
                        _speciesIcon(pet.species),
                        size: 56,
                        color: AppColors.primary,
                        semanticLabel: '${pet.species.name} illustration',
                      ),
                    ),
                  Positioned(
                    top: AppSpacing.xs,
                    left: AppSpacing.xs,
                    child: StatusBadge(
                      label: pet.status.name.toUpperCase(),
                      backgroundColor: AppColors.surface,
                      foregroundColor: AppColors.primaryDark,
                    ),
                  ),
                  Positioned(
                    top: AppSpacing.xxs,
                    right: AppSpacing.xxs,
                    child: IconButton(
                      onPressed: onToggleFavorite,
                      tooltip: isFavorite
                          ? 'Remove ${pet.name} from favorites'
                          : 'Add ${pet.name} to favorites',
                      icon: Icon(
                        isFavorite ? Icons.favorite : Icons.favorite_border,
                        color: isFavorite
                            ? AppColors.primary
                            : AppColors.textSecondary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          pet.name,
                          style: textTheme.titleLarge,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Text(
                        pet.ageLabel,
                        style: textTheme.labelLarge?.copyWith(
                          color: AppColors.secondary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xxs),
                  Text(
                    '${pet.breed} • ${pet.gender}',
                    style: textTheme.bodyMedium,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on_outlined,
                        size: 16,
                        color: AppColors.textMuted,
                      ),
                      const SizedBox(width: AppSpacing.xxs),
                      Expanded(
                        child: Text(
                          '${pet.shelterName}, ${pet.location}',
                          style: textTheme.bodyMedium,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Wrap(
                    spacing: AppSpacing.xs,
                    runSpacing: AppSpacing.xxs,
                    children: [
                      if (pet.isVaccinated)
                        const StatusBadge(
                          label: 'Vaccinated',
                          icon: Icons.verified_outlined,
                        ),
                      if (pet.isNeutered)
                        const StatusBadge(
                          label: 'Neutered',
                          backgroundColor: AppColors.surfaceVariant,
                          foregroundColor: AppColors.textSecondary,
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
