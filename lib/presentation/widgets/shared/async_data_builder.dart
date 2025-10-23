import 'package:flutter/widgets.dart';
import 'package:flutter_take_home_project/flutter_take_home_project.dart';

class AsyncDataBuilder<T> extends StatelessWidget {
  final AsyncData<T>? data;

  final Widget Function(BuildContext context, T data) onData;
  final Widget Function(BuildContext context, Failure data)? onFailure;
  final Widget Function(BuildContext context, T? cachedData) onLoading;
  final Widget Function(BuildContext context)? onEmpty;
  final Duration transitionDuration;
  
  final bool animated;

  final Widget Function(BuildContext context, Widget child)? wrapper;

  const AsyncDataBuilder({
    super.key,
    required this.data,
    required this.onData,
    this.onFailure,
    required this.onLoading,
    this.onEmpty,
    this.transitionDuration = const Duration(milliseconds: 450),
    this.animated = true,
    this.wrapper,
  });

  @override
  Widget build(BuildContext context) {
    Widget child;
    if (data == null) {
      child = onEmpty?.call(context) ?? const SizedBox.shrink();
    } else if (data!.loading) {
      child = onLoading.call(context, data?.value);
    } else {
      child = data!.data?.fold(
            (failure) {
              return onFailure?.call(context, failure);
            },
            (data) {
              return onData(context, data);
            },
          ) ??
          onEmpty?.call(context) ??
          const SizedBox.shrink();
    }

    if (wrapper != null) {
      child = wrapper!(context, child);
    }

    if (!animated) return child;

    return AnimatedSwitcher(
      duration: transitionDuration,
      child: child,
    );
  }
}

