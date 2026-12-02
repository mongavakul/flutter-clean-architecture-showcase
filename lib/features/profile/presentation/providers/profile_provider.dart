import 'package:fleetflow/core/di/core_providers.dart';
import 'package:fleetflow/core/errors/failures.dart';
import 'package:fleetflow/features/profile/data/repositories/profile_repository_impl.dart';
import 'package:fleetflow/features/profile/domain/entities/driver_profile.dart';
import 'package:fleetflow/features/profile/domain/repositories/profile_repository.dart';
import 'package:fleetflow/features/profile/domain/usecases/profile_usecases.dart';
import 'package:fleetflow/features/shipments/presentation/providers/shipments_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final profileRepositoryProvider = Provider<ProfileRepository>((ref) {
  return ProfileRepositoryImpl(ref.watch(appDatabaseProvider));
});

final toggleDriverAvailabilityUseCaseProvider =
    Provider<ToggleDriverAvailabilityUseCase>((ref) {
      return ToggleDriverAvailabilityUseCase(
        ref.watch(profileRepositoryProvider),
      );
    });

/// Reactively combines the persisted driver profile with live shipment counts.
final driverProfileStreamProvider = StreamProvider<DriverProfile?>((ref) {
  // Watch shipments so total/completed delivery counts update immediately.
  ref.watch(shipmentsStreamProvider);
  return ref.watch(profileRepositoryProvider).watchProfile();
});

class AvailabilityController extends Notifier<bool> {
  @override
  bool build() {
    final profileAsync = ref.watch(driverProfileStreamProvider);
    return profileAsync.value?.isOnline ?? true;
  }

  Future<Failure?> setOnline(bool isOnline) async {
    final previous = state;
    state = isOnline;
    final result = await ref
        .read(toggleDriverAvailabilityUseCaseProvider)
        .call(isOnline: isOnline);
    return result.fold(
      onSuccess: (_) => null,
      onFailure: (failure) {
        state = previous;
        return failure;
      },
    );
  }
}

final driverAvailabilityProvider =
    NotifierProvider<AvailabilityController, bool>(AvailabilityController.new);
