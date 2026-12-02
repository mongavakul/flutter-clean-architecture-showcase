import 'package:fleetflow/core/theme/app_colors.dart';
import 'package:fleetflow/core/widgets/state_views.dart';
import 'package:fleetflow/features/shipments/domain/entities/shipment.dart';
import 'package:fleetflow/features/shipments/presentation/providers/shipments_provider.dart';
import 'package:fleetflow/features/shipments/presentation/widgets/shipment_card.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// Searchable, filterable, priority-sorted list of driver shipments.
class ShipmentsScreen extends ConsumerStatefulWidget {
  const ShipmentsScreen({super.key});

  @override
  ConsumerState<ShipmentsScreen> createState() => _ShipmentsScreenState();
}

class _ShipmentsScreenState extends ConsumerState<ShipmentsScreen> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filter = ref.watch(shipmentListFilterProvider);
    final filteredAsync = ref.watch(filteredShipmentsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Shipments'),
        actions: [
          PopupMenuButton<ShipmentSortOrder>(
            key: const Key('shipment_sort_button'),
            tooltip: 'Sort shipments',
            icon: const Icon(Icons.sort_rounded),
            initialValue: filter.sortOrder,
            onSelected: (order) {
              ref.read(shipmentListFilterProvider.notifier).setSortOrder(order);
            },
            itemBuilder: (context) => ShipmentSortOrder.values
                .map(
                  (order) => PopupMenuItem<ShipmentSortOrder>(
                    value: order,
                    child: Row(
                      children: [
                        Icon(
                          filter.sortOrder == order
                              ? Icons.check_rounded
                              : Icons.radio_button_unchecked_rounded,
                          size: 18,
                          color: filter.sortOrder == order
                              ? AppColors.primary
                              : AppColors.textMuted,
                        ),
                        const SizedBox(width: 8),
                        Text(order.label),
                      ],
                    ),
                  ),
                )
                .toList(),
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            color: AppColors.surface,
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
            child: Column(
              children: [
                TextField(
                  key: const Key('shipment_search_field'),
                  controller: _searchController,
                  onChanged: (value) {
                    ref
                        .read(shipmentListFilterProvider.notifier)
                        .setSearchQuery(value);
                  },
                  decoration: InputDecoration(
                    hintText: 'Search by reference, customer, or address...',
                    prefixIcon: const Icon(Icons.search_rounded),
                    suffixIcon: filter.searchQuery.isNotEmpty
                        ? IconButton(
                            tooltip: 'Clear search',
                            icon: const Icon(Icons.close_rounded),
                            onPressed: () {
                              _searchController.clear();
                              ref
                                  .read(shipmentListFilterProvider.notifier)
                                  .setSearchQuery('');
                            },
                          )
                        : null,
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  height: 36,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      _StatusFilterChip(
                        label: 'All',
                        isSelected: filter.selectedStatus == null,
                        onSelected: () {
                          ref
                              .read(shipmentListFilterProvider.notifier)
                              .setStatusFilter(null);
                        },
                      ),
                      ...ShipmentStatus.values.map(
                        (status) => Padding(
                          padding: const EdgeInsets.only(left: 8),
                          child: _StatusFilterChip(
                            label: status.label,
                            isSelected: filter.selectedStatus == status,
                            onSelected: () {
                              ref
                                  .read(shipmentListFilterProvider.notifier)
                                  .setStatusFilter(status);
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const Divider(),
          Expanded(
            child: filteredAsync.when(
              loading: () =>
                  const LoadingStateView(message: 'Loading shipments...'),
              error: (error, _) => ErrorStateView(message: error.toString()),
              data: (shipments) {
                if (shipments.isEmpty) {
                  return EmptyStateView(
                    icon: Icons.local_shipping_outlined,
                    title: 'No matching shipments',
                    message:
                        'Try adjusting your search keywords or status filter.',
                    actionLabel: 'Reset filters',
                    onAction: () {
                      _searchController.clear();
                      ref
                          .read(shipmentListFilterProvider.notifier)
                          .resetFilters();
                    },
                  );
                }

                return ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
                  itemCount: shipments.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final shipment = shipments[index];
                    return ShipmentCard(
                      shipment: shipment,
                      onTap: () => context.push('/shipments/${shipment.id}'),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _StatusFilterChip extends StatelessWidget {
  const _StatusFilterChip({
    required this.label,
    required this.isSelected,
    required this.onSelected,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onSelected;

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (_) => onSelected(),
      selectedColor: AppColors.primaryContainer,
      backgroundColor: AppColors.surfaceMuted,
      side: BorderSide(
        color: isSelected ? AppColors.primary : AppColors.border,
      ),
      labelStyle: TextStyle(
        fontSize: 12.5,
        fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
        color: isSelected ? AppColors.primary : AppColors.textSecondary,
      ),
      showCheckmark: false,
    );
  }
}
