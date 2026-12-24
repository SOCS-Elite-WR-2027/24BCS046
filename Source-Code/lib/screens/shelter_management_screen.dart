import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../constants/app_colors.dart';
import '../constants/app_spacing.dart';
import '../models/pet_model.dart';
import '../providers/pet_provider.dart';
import '../providers/shelter_provider.dart';
import '../utils/validators.dart';
import '../widgets/empty_state_view.dart';
import '../widgets/responsive_container.dart';
import '../widgets/status_badge.dart';

/// Shelter Management screen allowing shelters to add, edit, and delete pets.
class ShelterManagementScreen extends StatelessWidget {
  const ShelterManagementScreen({super.key});

  Future<void> _openPetForm(BuildContext context, {PetModel? existing}) async {
    final saved = await showDialog<PetModel>(
      context: context,
      builder: (_) => _PetFormDialog(existing: existing),
    );
    if (saved == null || !context.mounted) return;

    final petProvider = context.read<PetProvider>();
    if (existing == null) {
      await petProvider.addPet(saved);
    } else {
      await petProvider.updatePet(saved);
    }

    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          existing == null
              ? '${saved.name} added to listings.'
              : '${saved.name} updated.',
        ),
      ),
    );
  }

  Future<void> _confirmDelete(BuildContext context, PetModel pet) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text('Delete ${pet.name}?'),
        content: const Text(
          'This will remove the pet listing from local storage.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.error,
              foregroundColor: Colors.white,
            ),
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed == true && context.mounted) {
      await context.read<PetProvider>().deletePet(pet.id);
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${pet.name} deleted.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final petProvider = context.watch<PetProvider>();
    final pets = petProvider.allPets;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Shelter Management')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _openPetForm(context),
        icon: const Icon(Icons.add),
        label: const Text('Add Pet'),
      ),
      body: pets.isEmpty
          ? EmptyStateView(
              icon: Icons.pets_outlined,
              title: 'No pet listings',
              message: 'Add a pet listing to make it available for adoption.',
              actionLabel: 'Add Pet',
              onAction: () => _openPetForm(context),
            )
          : ResponsiveContainer(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 820),
                child: ListView.separated(
                  padding: const EdgeInsets.only(bottom: 88),
                  itemCount: pets.length,
                  separatorBuilder: (_, _) =>
                      const SizedBox(height: AppSpacing.sm),
                  itemBuilder: (context, index) {
                    final pet = pets[index];
                    return Card(
                      child: ListTile(
                        leading: const CircleAvatar(
                          backgroundColor: AppColors.primaryLight,
                          child: Icon(Icons.pets, color: AppColors.primary),
                        ),
                        title: Row(
                          children: [
                            Flexible(
                              child: Text(
                                pet.name,
                                style: textTheme.titleMedium,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            const SizedBox(width: AppSpacing.xs),
                            StatusBadge(
                              label: pet.species.name.toUpperCase(),
                              backgroundColor: AppColors.surfaceVariant,
                              foregroundColor: AppColors.textSecondary,
                            ),
                          ],
                        ),
                        subtitle: Text(
                          '${pet.breed} • ${pet.ageLabel} • ${pet.shelterName}',
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              tooltip: 'Edit ${pet.name}',
                              icon: const Icon(Icons.edit_outlined),
                              onPressed: () =>
                                  _openPetForm(context, existing: pet),
                            ),
                            IconButton(
                              tooltip: 'Delete ${pet.name}',
                              icon: const Icon(
                                Icons.delete_outline,
                                color: AppColors.error,
                              ),
                              onPressed: () => _confirmDelete(context, pet),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
    );
  }
}

class _PetFormDialog extends StatefulWidget {
  const _PetFormDialog({this.existing});

  final PetModel? existing;

  @override
  State<_PetFormDialog> createState() => _PetFormDialogState();
}

class _PetFormDialogState extends State<_PetFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _breedController;
  late final TextEditingController _ageController;
  late final TextEditingController _locationController;
  late final TextEditingController _descriptionController;

  late PetSpecies _species;
  late String _gender;
  late String _size;
  late bool _isVaccinated;
  late bool _isNeutered;

  @override
  void initState() {
    super.initState();
    final p = widget.existing;
    _nameController = TextEditingController(text: p?.name ?? '');
    _breedController = TextEditingController(text: p?.breed ?? '');
    _ageController = TextEditingController(text: p?.ageLabel ?? '');
    _locationController = TextEditingController(text: p?.location ?? '');
    _descriptionController = TextEditingController(text: p?.description ?? '');
    _species = p?.species ?? PetSpecies.dog;
    _gender = p?.gender ?? 'Male';
    _size = p?.size ?? 'Medium';
    _isVaccinated = p?.isVaccinated ?? false;
    _isNeutered = p?.isNeutered ?? false;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _breedController.dispose();
    _ageController.dispose();
    _locationController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _save() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final shelters = context.read<ShelterProvider>().shelters;
    final defaultShelter = shelters.isNotEmpty ? shelters.first : null;
    final existing = widget.existing;

    final pet = PetModel(
      id: existing?.id ?? 'pet_${DateTime.now().millisecondsSinceEpoch}',
      name: _nameController.text.trim(),
      species: _species,
      breed: _breedController.text.trim(),
      ageLabel: _ageController.text.trim(),
      gender: _gender,
      size: _size,
      shelterId: existing?.shelterId ?? defaultShelter?.id ?? 'shelter_1',
      shelterName: existing?.shelterName ??
          defaultShelter?.name ??
          'Paws & Haven Rescue',
      location: _locationController.text.trim(),
      description: _descriptionController.text.trim(),
      isVaccinated: _isVaccinated,
      isNeutered: _isNeutered,
      status: existing?.status ?? AdoptionStatus.available,
      imageUrl: existing?.imageUrl ?? '',
      tags: existing?.tags ??
          [if (_isVaccinated) 'Vaccinated', if (_isNeutered) 'Neutered'],
      isFeatured: existing?.isFeatured ?? false,
      isRecentlyAdded: true,
      createdAtIso:
          existing?.createdAtIso ?? DateTime.now().toIso8601String(),
    );

    Navigator.pop(context, pet);
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.existing != null;
    return AlertDialog(
      title: Text(isEditing ? 'Edit Pet Listing' : 'Add Pet Listing'),
      content: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 460),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: _nameController,
                  validator: (v) =>
                      Validators.requiredField(v, fieldName: 'Pet name'),
                  decoration: const InputDecoration(labelText: 'Pet Name'),
                ),
                const SizedBox(height: AppSpacing.sm),
                DropdownButtonFormField<PetSpecies>(
                  initialValue: _species,
                  decoration: const InputDecoration(labelText: 'Species'),
                  items: PetSpecies.values
                      .map(
                        (s) => DropdownMenuItem(
                          value: s,
                          child: Text(
                            '${s.name[0].toUpperCase()}${s.name.substring(1)}',
                          ),
                        ),
                      )
                      .toList(),
                  onChanged: (v) {
                    if (v != null) setState(() => _species = v);
                  },
                ),
                const SizedBox(height: AppSpacing.sm),
                TextFormField(
                  controller: _breedController,
                  validator: (v) =>
                      Validators.requiredField(v, fieldName: 'Breed'),
                  decoration: const InputDecoration(labelText: 'Breed'),
                ),
                const SizedBox(height: AppSpacing.sm),
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _ageController,
                        validator: (v) =>
                            Validators.requiredField(v, fieldName: 'Age'),
                        decoration:
                            const InputDecoration(labelText: 'Age (e.g. 2 yrs)'),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        initialValue: _gender,
                        decoration: const InputDecoration(labelText: 'Gender'),
                        items: const [
                          DropdownMenuItem(value: 'Male', child: Text('Male')),
                          DropdownMenuItem(
                            value: 'Female',
                            child: Text('Female'),
                          ),
                        ],
                        onChanged: (v) {
                          if (v != null) setState(() => _gender = v);
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.sm),
                DropdownButtonFormField<String>(
                  initialValue: _size,
                  decoration: const InputDecoration(labelText: 'Size'),
                  items: const [
                    DropdownMenuItem(value: 'Small', child: Text('Small')),
                    DropdownMenuItem(value: 'Medium', child: Text('Medium')),
                    DropdownMenuItem(value: 'Large', child: Text('Large')),
                  ],
                  onChanged: (v) {
                    if (v != null) setState(() => _size = v);
                  },
                ),
                const SizedBox(height: AppSpacing.sm),
                TextFormField(
                  controller: _locationController,
                  validator: (v) =>
                      Validators.requiredField(v, fieldName: 'Location'),
                  decoration: const InputDecoration(labelText: 'Location / City'),
                ),
                const SizedBox(height: AppSpacing.sm),
                TextFormField(
                  controller: _descriptionController,
                  maxLines: 2,
                  validator: (v) =>
                      Validators.requiredField(v, fieldName: 'Description'),
                  decoration: const InputDecoration(labelText: 'Description'),
                ),
                CheckboxListTile(
                  value: _isVaccinated,
                  onChanged: (v) => setState(() => _isVaccinated = v ?? false),
                  title: const Text('Vaccinated'),
                  contentPadding: EdgeInsets.zero,
                  controlAffinity: ListTileControlAffinity.leading,
                ),
                CheckboxListTile(
                  value: _isNeutered,
                  onChanged: (v) => setState(() => _isNeutered = v ?? false),
                  title: const Text('Neutered'),
                  contentPadding: EdgeInsets.zero,
                  controlAffinity: ListTileControlAffinity.leading,
                ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: _save,
          child: Text(isEditing ? 'Save Changes' : 'Add Pet'),
        ),
      ],
    );
  }
}
