import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../constants/app_colors.dart';
import '../constants/app_routes.dart';
import '../constants/app_spacing.dart';
import '../models/pet_model.dart';
import '../providers/adoption_provider.dart';
import '../providers/pet_provider.dart';
import '../repositories/adoption_repository.dart';
import '../widgets/app_button.dart';
import '../widgets/responsive_container.dart';
import '../widgets/status_badge.dart';

/// Detailed profile screen for a selected pet with Favorites and Adopt Now actions.
class PetDetailScreen extends StatefulWidget {
  const PetDetailScreen({
    super.key,
    required this.pet,
    this.adoptionRepository,
  });

  final PetModel pet;
  final AdoptionRepository? adoptionRepository;

  @override
  State<PetDetailScreen> createState() => _PetDetailScreenState();
}

class _PetDetailScreenState extends State<PetDetailScreen> {
  bool _hasApplied = false;

  IconData _speciesIcon(PetSpecies species) {
    return switch (species) {
      PetSpecies.dog => Icons.pets,
      PetSpecies.cat => Icons.cruelty_free,
      PetSpecies.rabbit => Icons.bedroom_baby_outlined,
      PetSpecies.bird => Icons.flutter_dash,
      PetSpecies.other => Icons.favorite_outline,
    };
  }

  Future<void> _openAdoptForm() async {
    final submitted = await Navigator.pushNamed<bool>(
      context,
      AppRoutes.applyAdoption,
      arguments: widget.pet,
    );
    if (submitted == true && mounted) {
      setState(() => _hasApplied = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final pet = widget.pet;
    final provider = context.watch<PetProvider>();
    final alreadyApplied = _hasApplied ||
        context
            .watch<AdoptionProvider>()
            .applications
            .any((app) => app.petId == pet.id);
    final isFavorite = provider.isFavorite(pet.id);
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(pet.name),
        actions: [
          IconButton(
            onPressed: () => provider.toggleFavorite(pet.id),
            tooltip: isFavorite ? 'Remove from favorites' : 'Add to favorites',
            icon: Icon(
              isFavorite ? Icons.favorite : Icons.favorite_border,
              color: isFavorite ? AppColors.primary : AppColors.textSecondary,
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: ResponsiveContainer(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 820),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 260,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [
                        AppColors.primaryLight,
                        AppColors.secondaryLight,
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                  ),
                  child: pet.imageUrl.isNotEmpty
                      ? ClipRRect(
                          borderRadius:
                              BorderRadius.circular(AppSpacing.radiusLg),
                          child: Image.network(
                            pet.imageUrl,
                            fit: BoxFit.cover,
                            errorBuilder: (_, _, _) => Center(
                              child: Icon(
                                _speciesIcon(pet.species),
                                size: 84,
                                color: AppColors.primary,
                              ),
                            ),
                          ),
                        )
                      : Center(
                          child: Icon(
                            _speciesIcon(pet.species),
                            size: 84,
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
                  style: textTheme.bodyLarge?.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Row(
                  children: [
                    const Icon(
                      Icons.location_on_outlined,
                      size: 18,
                      color: AppColors.primary,
                    ),
                    const SizedBox(width: AppSpacing.xxs),
                    Text(
                      '${pet.shelterName}, ${pet.location}',
                      style: textTheme.bodyMedium,
                    ),
                  ],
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
                const SizedBox(height: AppSpacing.lg),
                Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.sm,
                  children: [
                    AppButton(
                      label:
                          alreadyApplied ? 'Application Submitted' : 'Adopt Now',
                      icon: alreadyApplied
                          ? Icons.check_circle_outline
                          : Icons.pets,
                      onPressed: alreadyApplied ? null : _openAdoptForm,
                    ),
                    AppButton(
                      label: isFavorite
                          ? 'Remove from Favorites'
                          : 'Add to Favorites',
                      icon:
                          isFavorite ? Icons.favorite : Icons.favorite_border,
                      variant: AppButtonVariant.secondary,
                      onPressed: () => provider.toggleFavorite(pet.id),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
