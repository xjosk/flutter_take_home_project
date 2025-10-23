import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rxdart/rxdart.dart';

class ListenableBloc<Event, State> extends Bloc<Event, State> {
  ListenableBloc(super.initialState) {
    eventsReplay = ReplaySubject(maxSize: 10)..addStream(events);
  }

  final StreamController<Event> _eventStreamController =
      StreamController.broadcast();
  final StreamController<bool> _closeStreamController =
      StreamController.broadcast();

  late Stream<bool> closed$ = _closeStreamController.stream;
  late Stream<Event> eventsReplay;

  @override
  Future<void> close() {
    _eventStreamController.close();
    _closeStreamController.add(true);
    _closeStreamController.close();
    return super.close();
  }

  @override
  void onEvent(Event event) async {
    super.onEvent(event);

    if (!_eventStreamController.isClosed) {
      _eventStreamController.add(event);
    }
  }

  Stream<Event> get events => _eventStreamController.stream;
}
