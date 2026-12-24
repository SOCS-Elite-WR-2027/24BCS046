import 'package:flutter/foundation.dart';
import '../models/adoption_application_model.dart';
import '../repositories/adoption_repository.dart';
import '../utils/app_error.dart';
import 'notification_provider.dart';

/// State provider for adoption application tracking and status updates.
class AdoptionProvider extends ChangeNotifier {
  AdoptionProvider(this._repository, this._notificationProvider);

  final AdoptionRepository _repository;
  final NotificationProvider _notificationProvider;

  List<AdoptionApplicationModel> _applications = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<AdoptionApplicationModel> get applications =>
      List.unmodifiable(_applications);
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> loadApplications() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();
    try {
      _applications = await _repository.fetchApplications();
    } on AppError catch (e) {
      _errorMessage = e.message;
    } catch (_) {
      _errorMessage = 'Unable to load applications right now.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> updateStatus(String applicationId, ApplicationStatus status) async {
    await _repository.updateApplicationStatus(applicationId, status);
    await loadApplications();

    final app = _applications.cast<AdoptionApplicationModel?>().firstWhere(
          (a) => a?.id == applicationId,
          orElse: () => null,
        );
    if (app != null) {
      final label = statusLabel(status);
      await _notificationProvider.addNotification(
        title: 'Application $label',
        body:
            'Your adoption application for ${app.petName} (${app.id}) is now $label.',
      );
    }
  }

  static String statusLabel(ApplicationStatus status) {
    return switch (status) {
      ApplicationStatus.submitted || ApplicationStatus.underReview => 'Pending',
      ApplicationStatus.approved => 'Approved',
      ApplicationStatus.rejected => 'Rejected',
    };
  }
}
