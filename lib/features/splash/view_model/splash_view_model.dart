import 'package:flutter/foundation.dart';

import '../../../app/app_routes.dart';
import '../../../core/data/app_data_repository.dart';

class SplashViewModel extends ChangeNotifier {
  SplashViewModel({AppDataRepository? repository}) : _repository = repository;

  final AppDataRepository? _repository;

  bool _isReady = false;
  String _nextRoute = AppRoutes.driverRegistration;

  bool get isReady => _isReady;
  String get nextRoute => _nextRoute;

  Future<void> initialize() async {
    if (_isReady) return;

    await Future<void>.delayed(const Duration(seconds: 2));
    await _resolveNextRoute();
    _isReady = true;
    notifyListeners();
  }

  Future<void> _resolveNextRoute() async {
    final repository = _repository;
    if (repository == null) return;

    try {
      final data = await repository.loadDriverRegistrationData();
      switch (data?.approvalStatus) {
        case 'approved':
          _nextRoute = AppRoutes.home;
        case 'submitted':
          _nextRoute = AppRoutes.registrationSubmitted;
        default:
          _nextRoute = AppRoutes.driverRegistration;
      }
    } catch (_) {
      _nextRoute = AppRoutes.driverRegistration;
    }
  }
}
