import 'package:fleetflow/core/constants/app_constants.dart';
import 'package:fleetflow/core/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// Prompts the driver to select or enter a reason for a failed delivery.
Future<String?> showReportFailureDialog(BuildContext context) async {
  return showDialog<String>(
    context: context,
    builder: (context) => const _ReportFailureDialog(),
  );
}

class _ReportFailureDialog extends StatefulWidget {
  const _ReportFailureDialog();

  @override
  State<_ReportFailureDialog> createState() => _ReportFailureDialogState();
}

class _ReportFailureDialogState extends State<_ReportFailureDialog> {
  String _selectedReason = AppConstants.failureReasons.first;
  final _notesController = TextEditingController();

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      title: const Text(
        'Report Delivery Issue',
        style: TextStyle(fontWeight: FontWeight.w700, fontSize: 18),
      ),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Select why the delivery could not be completed:',
              style: TextStyle(color: AppColors.textSecondary, fontSize: 13.5),
            ),
            const SizedBox(height: 12),
            RadioGroup<String>(
              groupValue: _selectedReason,
              onChanged: (value) {
                if (value != null) {
                  setState(() => _selectedReason = value);
                }
              },
              child: Column(
                children: AppConstants.failureReasons
                    .map(
                      (reason) => RadioListTile<String>(
                        value: reason,
                        contentPadding: EdgeInsets.zero,
                        dense: true,
                        title: Text(
                          reason,
                          style: const TextStyle(fontSize: 13.5),
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _notesController,
              maxLines: 2,
              decoration: const InputDecoration(
                labelText: 'Additional notes (optional)',
                hintText: 'Add gate code, contact attempt details...',
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          style: FilledButton.styleFrom(
            minimumSize: const Size(0, 42),
            backgroundColor: AppColors.danger,
          ),
          onPressed: () {
            final extra = _notesController.text.trim();
            final combined = extra.isEmpty
                ? _selectedReason
                : '$_selectedReason ($extra)';
            Navigator.of(context).pop(combined);
          },
          child: const Text('Mark Failed'),
        ),
      ],
    );
  }
}
