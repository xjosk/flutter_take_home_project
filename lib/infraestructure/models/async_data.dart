import 'package:flutter_take_home_project/flutter_take_home_project.dart';
import 'package:dartz/dartz.dart';

class AsyncData<T> {
  final bool loading;
  final Either<Failure, T>? data;

  bool get errored {
    return data?.isLeft() ?? false;
  }

  T? get value {
    return data?.fold((_) => null, (value) => value);
  }

  Failure? get failure {
    return data?.fold((error) => error, (value) => null);
  }

  bool get hasBeenSet {
    return data != null;
  }

  const AsyncData({this.loading = false, this.data});

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is AsyncData<T> &&
        other.loading == loading &&
        other.data == data;
  }

  @override
  int get hashCode => loading.hashCode ^ data.hashCode;

  AsyncData<T> copyWith({bool? loading, Either<Failure, T>? data}) {
    return AsyncData(loading: loading ?? this.loading, data: data ?? this.data);
  }

  AsyncData<T> copyWithData({bool loading = false, Either<Failure, T>? data}) {
    return AsyncData<T>(loading: loading, data: data ?? this.data);
  }

  AsyncData<T> copyWithLoading([bool resetData = false]) {
    return AsyncData<T>(loading: true, data: resetData ? null : data);
  }

  @override
  String toString() => 'LoadedData(loading: $loading, data: $data)';
}
