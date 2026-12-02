import 'package:fleetflow/core/di/core_providers.dart';
import 'package:fleetflow/features/shipments/data/datasources/shipment_local_datasource.dart';
import 'package:fleetflow/features/shipments/data/datasources/shipment_remote_datasource.dart';
import 'package:fleetflow/features/shipments/data/repositories/shipment_repository_impl.dart';
import 'package:fleetflow/features/shipments/domain/entities/shipment.dart';
import 'package:fleetflow/features/shipments/domain/repositories/shipment_repository.dart';
import 'package:fleetflow/features/shipments/domain/usecases/shipment_usecases.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final shipmentLocalDataSourceProvider = Provider<ShipmentLocalDataSource>((
  ref,
) {
  return ShipmentLocalDataSource(ref.watch(appDatabaseProvider));
});

final shipmentRemoteDataSourceProvider = Provider<ShipmentRemoteDataSource>((
  ref,
) {
  return SimulatedShipmentRemoteDataSource(ref.watch(apiClientProvider));
});

final shipmentRepositoryProvider = Provider<ShipmentRepository>((ref) {
  return ShipmentRepositoryImpl(
    localDataSource: ref.watch(shipmentLocalDataSourceProvider),
    remoteDataSource: ref.watch(shipmentRemoteDataSourceProvider),
  );
});

final acceptShipmentUseCaseProvider = Provider<AcceptShipmentUseCase>((ref) {
  return AcceptShipmentUseCase(ref.watch(shipmentRepositoryProvider));
});

final confirmPickupUseCaseProvider = Provider<ConfirmPickupUseCase>((ref) {
  return ConfirmPickupUseCase(ref.watch(shipmentRepositoryProvider));
});

final startDeliveryUseCaseProvider = Provider<StartDeliveryUseCase>((ref) {
  return StartDeliveryUseCase(ref.watch(shipmentRepositoryProvider));
});

final markOutForDeliveryUseCaseProvider = Provider<MarkOutForDeliveryUseCase>((
  ref,
) {
  return MarkOutForDeliveryUseCase(ref.watch(shipmentRepositoryProvider));
});

final failDeliveryUseCaseProvider = Provider<FailDeliveryUseCase>((ref) {
  return FailDeliveryUseCase(ref.watch(shipmentRepositoryProvider));
});

/// Reactive stream of all shipments persisted locally.
final shipmentsStreamProvider = StreamProvider<List<Shipment>>((ref) {
  return ref.watch(shipmentRepositoryProvider).watchShipments();
});

/// Reactive stream of a single shipment by ID.
final shipmentByIdStreamProvider = StreamProvider.family<Shipment?, String>((
  ref,
  shipmentId,
) {
  return ref.watch(shipmentRepositoryProvider).watchShipmentById(shipmentId);
});

enum ShipmentSortOrder {
  priorityHighFirst('Priority (High → Low)'),
  expectedDeliverySoonest('ETA (Soonest First)');

  const ShipmentSortOrder(this.label);

  final String label;
}

@immutable
class ShipmentListFilterState {
  const ShipmentListFilterState({
    this.searchQuery = '',
    this.selectedStatus,
    this.sortOrder = ShipmentSortOrder.priorityHighFirst,
  });

  final String searchQuery;
  final ShipmentStatus? selectedStatus;
  final ShipmentSortOrder sortOrder;

  ShipmentListFilterState copyWith({
    String? searchQuery,
    ShipmentStatus? selectedStatus,
    bool clearStatus = false,
    ShipmentSortOrder? sortOrder,
  }) {
    return ShipmentListFilterState(
      searchQuery: searchQuery ?? this.searchQuery,
      selectedStatus: clearStatus
          ? null
          : (selectedStatus ?? this.selectedStatus),
      sortOrder: sortOrder ?? this.sortOrder,
    );
  }
}

class ShipmentListFilterNotifier extends Notifier<ShipmentListFilterState> {
  @override
  ShipmentListFilterState build() => const ShipmentListFilterState();

  void setSearchQuery(String query) {
    state = state.copyWith(searchQuery: query);
  }

  void setStatusFilter(ShipmentStatus? status) {
    if (status == null) {
      state = state.copyWith(clearStatus: true);
    } else {
      state = state.copyWith(selectedStatus: status);
    }
  }

  void setSortOrder(ShipmentSortOrder sortOrder) {
    state = state.copyWith(sortOrder: sortOrder);
  }

  void resetFilters() {
    state = const ShipmentListFilterState();
  }
}

final shipmentListFilterProvider =
    NotifierProvider<ShipmentListFilterNotifier, ShipmentListFilterState>(
      ShipmentListFilterNotifier.new,
    );

/// Derived filtered and sorted shipment list.
final filteredShipmentsProvider = Provider<AsyncValue<List<Shipment>>>((ref) {
  final shipmentsAsync = ref.watch(shipmentsStreamProvider);
  final filter = ref.watch(shipmentListFilterProvider);

  return shipmentsAsync.whenData((shipments) {
    final query = filter.searchQuery.trim().toLowerCase();
    final filtered = shipments.where((s) {
      if (filter.selectedStatus != null && s.status != filter.selectedStatus) {
        return false;
      }
      if (query.isEmpty) return true;
      return s.referenceNumber.toLowerCase().contains(query) ||
          s.customer.name.toLowerCase().contains(query) ||
          s.pickup.address.toLowerCase().contains(query) ||
          s.delivery.address.toLowerCase().contains(query) ||
          s.packageDescription.toLowerCase().contains(query);
    }).toList();

    filtered.sort((a, b) {
      if (filter.sortOrder == ShipmentSortOrder.priorityHighFirst) {
        final priorityCmp = b.priority.weight.compareTo(a.priority.weight);
        if (priorityCmp != 0) return priorityCmp;
      }
      return a.expectedDeliveryAt.compareTo(b.expectedDeliveryAt);
    });

    return filtered;
  });
});

enum HistoryDateFilter {
  all('All Dates'),
  today('Today'),
  last7Days('Last 7 Days'),
  last30Days('Last 30 Days');

  const HistoryDateFilter(this.label);

  final String label;
}

@immutable
class DeliveryHistoryFilterState {
  const DeliveryHistoryFilterState({
    this.statusFilter,
    this.dateFilter = HistoryDateFilter.all,
  });

  final ShipmentStatus? statusFilter;
  final HistoryDateFilter dateFilter;

  DeliveryHistoryFilterState copyWith({
    ShipmentStatus? statusFilter,
    bool clearStatus = false,
    HistoryDateFilter? dateFilter,
  }) {
    return DeliveryHistoryFilterState(
      statusFilter: clearStatus ? null : (statusFilter ?? this.statusFilter),
      dateFilter: dateFilter ?? this.dateFilter,
    );
  }
}

class DeliveryHistoryFilterNotifier
    extends Notifier<DeliveryHistoryFilterState> {
  @override
  DeliveryHistoryFilterState build() => const DeliveryHistoryFilterState();

  void setStatusFilter(ShipmentStatus? status) {
    if (status == null) {
      state = state.copyWith(clearStatus: true);
    } else {
      state = state.copyWith(statusFilter: status);
    }
  }

  void setDateFilter(HistoryDateFilter filter) {
    state = state.copyWith(dateFilter: filter);
  }

  void reset() {
    state = const DeliveryHistoryFilterState();
  }
}

final deliveryHistoryFilterProvider =
    NotifierProvider<DeliveryHistoryFilterNotifier, DeliveryHistoryFilterState>(
      DeliveryHistoryFilterNotifier.new,
    );

/// Derived delivery history containing completed, failed, and cancelled items.
final deliveryHistoryProvider = Provider<AsyncValue<List<Shipment>>>((ref) {
  final shipmentsAsync = ref.watch(shipmentsStreamProvider);
  final filter = ref.watch(deliveryHistoryFilterProvider);

  return shipmentsAsync.whenData((shipments) {
    final now = DateTime.now();
    final todayStart = DateTime(now.year, now.month, now.day);

    final historyItems = shipments.where((s) {
      if (!s.status.isTerminal) return false;
      if (filter.statusFilter != null && s.status != filter.statusFilter) {
        return false;
      }
      final updated = s.updatedAt.toLocal();
      return switch (filter.dateFilter) {
        HistoryDateFilter.all => true,
        HistoryDateFilter.today => !updated.isBefore(todayStart),
        HistoryDateFilter.last7Days => updated.isAfter(
          now.subtract(const Duration(days: 7)),
        ),
        HistoryDateFilter.last30Days => updated.isAfter(
          now.subtract(const Duration(days: 30)),
        ),
      };
    }).toList();

    historyItems.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
    return historyItems;
  });
});
