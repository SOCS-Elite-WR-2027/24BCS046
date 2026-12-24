import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../constants/app_colors.dart';
import '../constants/app_spacing.dart';
import '../models/pet_model.dart';
import '../providers/pet_provider.dart';
import '../widgets/responsive_container.dart';
import '../widgets/status_badge.dart';

/// Detailed profile screen for a selected pet.
class PetDetailScreen extends StatelessWidget {
  const PetDetailScreen({super.key, required this.pet});

  final PetModel pet;

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<PetProvider>();
    final isFavorite = provider.isFavorite(pet.id);
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(pet.name),
        actions: [
          IconButton(
            onPressed: () => provider.toggleFavorite(pet.id),
            tooltip: isFavorite ? 'Remove from favorites' : 'Save to favorites',
            icon: Icon(
              isFavorite ? Icons.favorite : Icons.favorite_border,
              color: isFavorite ? AppColors.primary : AppColors.textSecondary,
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: ResponsiveContainer(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 220,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.primaryLight,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                ),
                child: const Center(
                  child: Icon(
                    Icons.pets,
                    size: 72,
                    color: AppColors.primary,
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              Row(
                children: [
                  Expanded(
                    child: Text(pet.name, style: textTheme.headlineMedium),
                  ),
                  StatusBadge(
                    label: pet.status.name.toUpperCase(),
                    backgroundColor: AppColors.primaryLight,
                    foregroundColor: AppColors.primaryDark,
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                '${pet.breed} • ${pet.ageLabel} • ${pet.gender} • ${pet.size}',
                style: textTheme.bodyMedium,
              ),
              const SizedBox(height: AppSpacing.md),
              Wrap(
                spacing: AppSpacing.xs,
                runSpacing: AppSpacing.xs,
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
                  ...pet.tags.map(
                    (tag) => StatusBadge(
                      label: tag,
                      backgroundColor: AppColors.surfaceVariant,
                      foregroundColor: AppColors.textPrimary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.lg),
              Text('About ${pet.name}', style: textTheme.titleLarge),
              const SizedBox(height: AppSpacing.xs),
              Text(pet.description, style: textTheme.bodyLarge),
              const SizedBox(height: AppSpacing.lg),
              Card(
                child: ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: AppColors.secondaryLight,
                    child: Icon(
                      Icons.home_work_outlined,
                      color: AppColors.secondary,
                    ),
                  ),
                  title: Text(pet.shelterName),
                  subtitle: Text(pet.location),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
