import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../constants/app_colors.dart';
import '../constants/app_spacing.dart';
import '../models/adoption_application_model.dart';
import '../models/pet_model.dart';
import '../providers/pet_provider.dart';
import '../providers/user_provider.dart';
import '../repositories/adoption_repository.dart';
import '../utils/validators.dart';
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

  Future<void> _openAdoptDialog() async {
    final user = context.read<UserProvider>().currentUser;
    final submitted = await showDialog<bool>(
      context: context,
      builder: (_) => _AdoptRequestDialog(
        pet: widget.pet,
        userId: user?.id ?? 'guest_user',
        initialName: user?.name ?? '',
        initialEmail: user?.email ?? '',
        adoptionRepository: widget.adoptionRepository,
      ),
    );

    if (submitted == true && mounted) {
      setState(() => _hasApplied = true);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Adoption request for ${widget.pet.name} saved locally!',
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final pet = widget.pet;
    final provider = context.watch<PetProvider>();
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
                      label: _hasApplied ? 'Request Submitted' : 'Adopt Now',
                      icon: _hasApplied
                          ? Icons.check_circle_outline
                          : Icons.pets,
                      onPressed: _hasApplied ? null : _openAdoptDialog,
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

class _AdoptRequestDialog extends StatefulWidget {
  const _AdoptRequestDialog({
    required this.pet,
    required this.userId,
    required this.initialName,
    required this.initialEmail,
    required this.adoptionRepository,
  });

  final PetModel pet;
  final String userId;
  final String initialName;
  final String initialEmail;
  final AdoptionRepository? adoptionRepository;

  @override
  State<_AdoptRequestDialog> createState() => _AdoptRequestDialogState();
}

class _AdoptRequestDialogState extends State<_AdoptRequestDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _emailController;
  final _notesController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.initialName);
    _emailController = TextEditingController(text: widget.initialEmail);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final repo = widget.adoptionRepository;
    if (repo != null) {
      await repo.submitApplication(
        AdoptionApplicationModel(
          id: 'app_${DateTime.now().millisecondsSinceEpoch}',
          petId: widget.pet.id,
          petName: widget.pet.name,
          userId: widget.userId,
          shelterId: widget.pet.shelterId,
          applicantName: _nameController.text.trim(),
          applicantEmail: _emailController.text.trim(),
          notes: _notesController.text.trim(),
          status: ApplicationStatus.submitted,
          createdAtIso: DateTime.now().toIso8601String(),
        ),
      );
    }
    if (mounted) {
      Navigator.pop(context, true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Adopt ${widget.pet.name}'),
      content: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 420),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: _nameController,
                  validator: (v) =>
                      Validators.requiredField(v, fieldName: 'Your name'),
                  decoration: const InputDecoration(
                    labelText: 'Your Name',
                    prefixIcon: Icon(Icons.person_outline),
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                TextFormField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  validator: Validators.email,
                  decoration: const InputDecoration(
                    labelText: 'Email',
                    prefixIcon: Icon(Icons.email_outlined),
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                TextFormField(
                  controller: _notesController,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    labelText: 'Why would you like to adopt?',
                    alignLabelWithHint: true,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: _submit,
          child: const Text('Submit Request'),
        ),
      ],
    );
  }
}
