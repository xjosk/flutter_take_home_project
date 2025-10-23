import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_take_home_project/flutter_take_home_project.dart';

class BlocEventListener<B extends ListenableBloc<Event, dynamic>, Event>
    extends StatefulWidget {
  const BlocEventListener({
    super.key,
    required this.onEvent,
    required this.child,
    this.waitAFrame = false,
    this.bloc,
  });

  final void Function(BuildContext context, Event event) onEvent;

  final bool waitAFrame;

  final Widget child;

  final B? bloc;

  @override
  State<BlocEventListener<B, Event>> createState() =>
      _BlocEventListenerState<B, Event>();
}

class _BlocEventListenerState<B extends ListenableBloc<Event, dynamic>, Event>
    extends State<BlocEventListener<B, Event>> {
  late StreamSubscription _streamSubscription;

  void dispatcher(Event event) {
    if (!mounted) return;
    widget.onEvent(context, event);
  }

  @override
  void initState() {
    super.initState();
    _streamSubscription = (widget.bloc ?? context.read<B>()).events.listen((
      event,
    ) {
      if (!widget.waitAFrame) {
        return dispatcher(event);
      }

      WidgetsBinding.instance.addPostFrameCallback((_) => dispatcher(event));
    });
  }

  @override
  void dispose() {
    _streamSubscription.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return widget.child;
  }
}
