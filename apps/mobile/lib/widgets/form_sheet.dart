import 'package:flutter/material.dart';

import '../api/api_client.dart';
import '../l10n/app_localizations.dart';
import 'display_text.dart';

/// Opens a [FormSheet] above the keyboard.
Future<void> showFormSheet(BuildContext context, Widget sheet) =>
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (context) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: sheet,
      ),
    );

/// A titled form that closes once `onSubmit` succeeds.
class FormSheet extends StatefulWidget {
  const FormSheet({
    required this.title,
    required this.children,
    required this.onSubmit,
    this.secondary,
    this.onSecondary,
    super.key,
  });

  final String title;
  final List<Widget> children;
  final Future<void> Function() onSubmit;

  /// Label of an optional second action, such as removing the record.
  final String? secondary;
  final Future<void> Function()? onSecondary;

  @override
  State<FormSheet> createState() => _FormSheetState();
}

class _FormSheetState extends State<FormSheet> {
  final _form = GlobalKey<FormState>();
  bool _busy = false;
  ApiError? _error;

  Future<void> _run(Future<void> Function() action) async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await action();
      if (mounted) Navigator.of(context).pop();
    } on ApiException catch (exception) {
      if (!mounted) return;
      setState(() {
        _busy = false;
        _error = exception.error;
      });
    }
  }

  void _submit() {
    if (!_busy && _form.currentState!.validate()) _run(widget.onSubmit);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final error = _error;
    final secondary = widget.secondary;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
      child: Form(
        key: _form,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 12,
          children: [
            Text(widget.title, style: theme.textTheme.titleLarge),
            ...widget.children,
            if (error != null)
              Semantics(
                liveRegion: true,
                child: Text(
                  apiErrorText(l10n, error),
                  style: TextStyle(color: theme.colorScheme.error),
                ),
              ),
            FilledButton(
              onPressed: _busy ? null : _submit,
              child: _busy
                  ? const SizedBox.square(
                      dimension: 22,
                      child: CircularProgressIndicator(strokeWidth: 2.5),
                    )
                  : Text(l10n.save),
            ),
            if (secondary != null)
              TextButton(
                onPressed: _busy ? null : () => _run(widget.onSecondary!),
                child: Text(secondary),
              ),
          ],
        ),
      ),
    );
  }
}
