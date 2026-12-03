import 'dart:async';

import 'package:flutter/material.dart';

import '../../api/api_client.dart';
import 'body_api.dart';
import 'body_setup_page.dart';

/// Asks for body measurements before showing the app to someone without them.
class BodyGate extends StatefulWidget {
  const BodyGate({
    required this.api,
    required this.onSignOut,
    required this.child,
    this.userId = '',
    super.key,
  });

  final ApiClient api;
  final VoidCallback onSignOut;
  final Widget child;
  final String userId;

  @override
  State<BodyGate> createState() => _BodyGateState();
}

class _BodyGateState extends State<BodyGate> {
  /// Null while the server is being asked.
  bool? _ask;

  @override
  void initState() {
    super.initState();
    unawaited(_check());
  }

  Future<void> _check() async {
    var ask = false;
    try {
      ask = await BodyApi(widget.api).profile() == null;
    } on ApiException catch (exception) {
      if (exception.error == ApiError.unauthorized) {
        if (mounted) widget.onSignOut();
        return;
      }
      // Any other failure must not lock the user out of the app, which shows
      // its own errors.
    }
    if (mounted) setState(() => _ask = ask);
  }

  @override
  Widget build(BuildContext context) => switch (_ask) {
    null => const Scaffold(body: Center(child: CircularProgressIndicator())),
    true => BodySetupPage(
      api: widget.api,
      userId: widget.userId,
      onDone: () => setState(() => _ask = false),
      onSignOut: widget.onSignOut,
    ),
    false => widget.child,
  };
}
