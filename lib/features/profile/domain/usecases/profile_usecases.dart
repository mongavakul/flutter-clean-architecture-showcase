import 'package:fleetflow/core/errors/result.dart';
import 'package:fleetflow/features/profile/domain/entities/driver_profile.dart';
import 'package:fleetflow/features/profile/domain/repositories/profile_repository.dart';

class GetDriverProfileUseCase {
  const GetDriverProfileUseCase(this._repository);

  final ProfileRepository _repository;

  Future<Result<DriverProfile>> call() => _repository.getProfile();
}

class WatchDriverProfileUseCase {
  const WatchDriverProfileUseCase(this._repository);

  final ProfileRepository _repository;

  Stream<DriverProfile?> call() => _repository.watchProfile();
}

class ToggleDriverAvailabilityUseCase {
  const ToggleDriverAvailabilityUseCase(this._repository);

  final ProfileRepository _repository;

  Future<Result<DriverProfile>> call({required bool isOnline}) {
    return _repository.setAvailability(isOnline: isOnline);
  }
}
