import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../constants/app_colors.dart';
import '../constants/app_routes.dart';
import '../constants/app_spacing.dart';
import '../models/adoption_application_model.dart';
import '../models/pet_model.dart';
import '../providers/adoption_provider.dart';
import '../providers/notification_provider.dart';
import '../providers/user_provider.dart';
import '../repositories/adoption_repository.dart';
import '../utils/app_error.dart';
import '../utils/validators.dart';
import '../widgets/app_button.dart';
import '../widgets/auth_message_banner.dart';
import '../widgets/responsive_container.dart';
import '../widgets/status_badge.dart';

/// Apply for Adoption & Home Suitability Questionnaire screen.
class AdoptionApplicationScreen extends StatefulWidget {
  const AdoptionApplicationScreen({
    super.key,
    required this.pet,
    required this.adoptionRepository,
  });

  final PetModel pet;
  final AdoptionRepository adoptionRepository;

  @override
  State<AdoptionApplicationScreen> createState() =>
      _AdoptionApplicationScreenState();
}

class _AdoptionApplicationScreenState extends State<AdoptionApplicationScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  final _ageController = TextEditingController();
  late final TextEditingController _emailController;
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController();
  final _experienceDetailsController = TextEditingController();
  final _familyDetailsController = TextEditingController();
  final _notesController = TextEditingController();

  String _experienceLevel = 'First-time adopter';
  String _homeType = 'House';
  bool _hasSafeEnvironment = false;
  bool _hasLandlordApproval = true;
  bool _isSubmitting = false;
  String? _errorMessage;
  AdoptionApplicationModel? _submittedApplication;

  static const List<String> _experienceOptions = [
    'First-time adopter',
    'Previously owned pets',
    'Currently have pets',
  ];

  static const List<String> _homeTypes = [
    'House',
    'Apartment',
    'Villa / Farm',
  ];

  @override
  void initState() {
    super.initState();
    final user = context.read<UserProvider>().currentUser;
    _nameController = TextEditingController(text: user?.name ?? '');
    _emailController = TextEditingController(text: user?.email ?? '');
  }

  @override
  void dispose() {
    _nameController.dispose();
    _ageController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _experienceDetailsController.dispose();
    _familyDetailsController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _submitApplication() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    if (!_hasSafeEnvironment) {
      setState(() {
        _errorMessage =
            'Please confirm that your home provides a safe, pet-friendly environment.';
      });
      return;
    }

    setState(() {
      _isSubmitting = true;
      _errorMessage = null;
    });

    try {
      final user = context.read<UserProvider>().currentUser;
      final experienceSummary = _experienceDetailsController.text.trim().isEmpty
          ? _experienceLevel
          : '$_experienceLevel — ${_experienceDetailsController.text.trim()}';

      final application = AdoptionApplicationModel(
        id: 'app_${DateTime.now().millisecondsSinceEpoch}',
        petId: widget.pet.id,
        petName: widget.pet.name,
        userId: user?.id ?? 'guest_user',
        shelterId: widget.pet.shelterId,
        applicantName: _nameController.text.trim(),
        applicantAge: int.parse(_ageController.text.trim()),
        applicantEmail: _emailController.text.trim(),
        applicantPhone: _phoneController.text.trim(),
        applicantAddress: _addressController.text.trim(),
        petCareExperience: experienceSummary,
        familyDetails: _familyDetailsController.text.trim(),
        homeType: _homeType,
        hasSafeEnvironment: _hasSafeEnvironment,
        hasLandlordApproval: _hasLandlordApproval,
        notes: _notesController.text.trim(),
        status: ApplicationStatus.submitted,
        createdAtIso: DateTime.now().toIso8601String(),
      );

      await widget.adoptionRepository.submitApplication(application);
      if (!mounted) return;
      await context.read<AdoptionProvider>().loadApplications();
      if (!mounted) return;
      await context.read<NotificationProvider>().addNotification(
            title: 'Application Submitted',
            body:
                'Your adoption application for ${application.petName} (${application.id}) is Pending review.',
          );
      if (!mounted) return;
      setState(() => _submittedApplication = application);
    } on AppError catch (e) {
      setState(() => _errorMessage = e.message);
    } catch (_) {
      setState(() {
        _errorMessage = 'Unable to submit application right now.';
      });
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final pet = widget.pet;
    final textTheme = Theme.of(context).textTheme;

    if (_submittedApplication != null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Application Submitted')),
        body: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.xl),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const CircleAvatar(
                        radius: 36,
                        backgroundColor: AppColors.successLight,
                        child: Icon(
                          Icons.check_circle_outline,
                          size: 40,
                          color: AppColors.success,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      Text(
                        'Application Submitted!',
                        style: textTheme.headlineMedium,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        'Your adoption application for ${pet.name} has been saved locally for ${pet.shelterName}.',
                        style: textTheme.bodyLarge,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: AppSpacing.md),
                      StatusBadge(
                        label: 'STATUS: SUBMITTED',
                        backgroundColor: AppColors.successLight,
                        foregroundColor: AppColors.success,
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      Text(
                        'Reference ID: ${_submittedApplication!.id}',
                        style: textTheme.bodyMedium,
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      AppButton(
                        label: 'Back to ${pet.name}',
                        expand: true,
                        onPressed: () => Navigator.pop(context, true),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      AppButton(
                        label: 'Return to Home',
                        variant: AppButtonVariant.secondary,
                        expand: true,
                        onPressed: () => Navigator.pushNamedAndRemoveUntil(
                          context,
                          AppRoutes.home,
                          (_) => false,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text('Apply for ${pet.name}')),
      body: SingleChildScrollView(
        child: ResponsiveContainer(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 680),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Card(
                    child: ListTile(
                      leading: const CircleAvatar(
                        backgroundColor: AppColors.primaryLight,
                        child: Icon(Icons.pets, color: AppColors.primary),
                      ),
                      title: Text('${pet.name} • ${pet.breed}'),
                      subtitle: Text('${pet.shelterName}, ${pet.location}'),
                    ),
                  ),
                  if (_errorMessage != null) ...[
                    const SizedBox(height: AppSpacing.md),
                    AuthMessageBanner(message: _errorMessage!),
                  ],
                  const SizedBox(height: AppSpacing.lg),
                  Text('Applicant Information', style: textTheme.titleLarge),
                  const SizedBox(height: AppSpacing.sm),
                  TextFormField(
                    controller: _nameController,
                    textInputAction: TextInputAction.next,
                    validator: (v) =>
                        Validators.requiredField(v, fieldName: 'Full name'),
                    decoration: const InputDecoration(
                      labelText: 'Full Name',
                      prefixIcon: Icon(Icons.person_outline),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: _ageController,
                          keyboardType: TextInputType.number,
                          textInputAction: TextInputAction.next,
                          validator: Validators.age,
                          decoration: const InputDecoration(
                            labelText: 'Age',
                            prefixIcon: Icon(Icons.cake_outlined),
                          ),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        flex: 2,
                        child: TextFormField(
                          controller: _phoneController,
                          keyboardType: TextInputType.phone,
                          textInputAction: TextInputAction.next,
                          validator: Validators.phone,
                          decoration: const InputDecoration(
                            labelText: 'Phone Number',
                            prefixIcon: Icon(Icons.phone_outlined),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),
                  TextFormField(
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
                    validator: Validators.email,
                    decoration: const InputDecoration(
                      labelText: 'Email Address',
                      prefixIcon: Icon(Icons.email_outlined),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  TextFormField(
                    controller: _addressController,
                    maxLines: 2,
                    validator: (v) =>
                        Validators.requiredField(v, fieldName: 'Address'),
                    decoration: const InputDecoration(
                      labelText: 'Residential Address',
                      prefixIcon: Icon(Icons.location_on_outlined),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  Text(
                    'Pet-Care Experience & Family',
                    style: textTheme.titleLarge,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  DropdownButtonFormField<String>(
                    initialValue: _experienceLevel,
                    decoration: const InputDecoration(
                      labelText: 'Pet-Care Experience',
                      prefixIcon: Icon(Icons.volunteer_activism_outlined),
                    ),
                    items: _experienceOptions
                        .map(
                          (e) => DropdownMenuItem(value: e, child: Text(e)),
                        )
                        .toList(),
                    onChanged: (value) {
                      if (value != null) {
                        setState(() => _experienceLevel = value);
                      }
                    },
                  ),
                  const SizedBox(height: AppSpacing.md),
                  TextFormField(
                    controller: _experienceDetailsController,
                    maxLines: 2,
                    decoration: const InputDecoration(
                      labelText: 'Experience Details (Optional)',
                      hintText: 'Share any past or current pet-care experience',
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  TextFormField(
                    controller: _familyDetailsController,
                    maxLines: 2,
                    validator: (v) => Validators.requiredField(
                      v,
                      fieldName: 'Family & household details',
                    ),
                    decoration: const InputDecoration(
                      labelText: 'Family & Household Details',
                      hintText: 'Number of adults, children, or other pets at home',
                      prefixIcon: Icon(Icons.groups_outlined),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  Text(
                    'Home Suitability Questionnaire',
                    style: textTheme.titleLarge,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  DropdownButtonFormField<String>(
                    initialValue: _homeType,
                    decoration: const InputDecoration(
                      labelText: 'Home Type',
                      prefixIcon: Icon(Icons.home_outlined),
                    ),
                    items: _homeTypes
                        .map(
                          (h) => DropdownMenuItem(value: h, child: Text(h)),
                        )
                        .toList(),
                    onChanged: (value) {
                      if (value != null) setState(() => _homeType = value);
                    },
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  CheckboxListTile(
                    value: _hasSafeEnvironment,
                    onChanged: (v) {
                      setState(() => _hasSafeEnvironment = v ?? false);
                    },
                    title: const Text(
                      'My home has a safe, pet-friendly space (secure doors/fencing and daily care time).',
                    ),
                    controlAffinity: ListTileControlAffinity.leading,
                    contentPadding: EdgeInsets.zero,
                  ),
                  CheckboxListTile(
                    value: _hasLandlordApproval,
                    onChanged: (v) {
                      setState(() => _hasLandlordApproval = v ?? false);
                    },
                    title: const Text(
                      'Pets are permitted at my residence (owner or landlord approval).',
                    ),
                    controlAffinity: ListTileControlAffinity.leading,
                    contentPadding: EdgeInsets.zero,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  TextFormField(
                    controller: _notesController,
                    maxLines: 2,
                    decoration: const InputDecoration(
                      labelText: 'Additional Notes for the Shelter (Optional)',
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  AppButton(
                    label: 'Submit Application',
                    icon: Icons.send_rounded,
                    isLoading: _isSubmitting,
                    expand: true,
                    onPressed: _submitApplication,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
