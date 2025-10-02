import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AsyncValueWidget<T> extends StatelessWidget {
  final Widget Function(T) child;
  final Widget Function()? empty;
  final AsyncValue<T> value;
  final Widget? loadingWidget;

  const AsyncValueWidget(
      {super.key,
      required this.value,
      required this.child,
      this.empty,
      this.loadingWidget});

  @override
  Widget build(BuildContext context) {
    return value.when(
      data: (data) {
        var isEmptyOrNull = false;
        if (data == null) {
          isEmptyOrNull = true;
        } else if (data is List && data.isEmpty) {
          isEmptyOrNull = true;
        }
        if (isEmptyOrNull) {
          if (empty != null) {
            return empty!();
          } else {
            return const Center(
              child: Text('No data available yet'),
            );
          }
        }
        return child(data);
      },
      error: (err, stack) => Center(
        child: Text(err.toString()),
      ),
      loading: () => loadingWidget != null
          ? loadingWidget!
          : Center(
              child: CircularProgressIndicator(),
            ),
    );
  }
}
