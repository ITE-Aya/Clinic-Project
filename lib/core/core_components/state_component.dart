import 'package:flutter/material.dart';
import '../data_state/data_state.dart';
import 'error_view.dart';



class StatusComponent<T> extends StatelessWidget {

  final DataState<T> state;
  final Widget Function(BuildContext context,String message)? onError;
  final Widget Function(BuildContext context,T data) onSuccess;
  final WidgetBuilder? onLoading;
  final WidgetBuilder? onInit;
  final VoidCallback? retry;



  const StatusComponent({
    super.key,
    required this.state,
    required this.onSuccess,
    this.onError,
    this.onLoading,
    this.onInit,
    this.retry,
  });

  @override
  Widget build(BuildContext context) {
    MediaQuery.of(context);
    switch(state.status){
      case DataStatus.error:
        return onError?.call(context,state.message) ?? Center(
          child: ErrorView(message: state.message,retry: retry,),
        );
      case DataStatus.success:
        return onSuccess(context,state.data as T);
      case DataStatus.init:
        return onInit?.call(context) ?? onLoading?.call(context) ?? const Center(
          child: CircularProgressIndicator(),
        );
      case DataStatus.loading:
        return onLoading?.call(context) ?? const Center(
          child: CircularProgressIndicator(),
        );
    }
  }

  factory StatusComponent.sliver({
    Key? key,
    required DataState<T> state,
    Widget Function(BuildContext context,String message)? onError,
    required Widget Function(BuildContext context,T data) onSuccess,
    WidgetBuilder? onLoading,
    WidgetBuilder? onInit,
    VoidCallback? retry,
  }) => StatusComponent(
      retry: retry,
      key: key,
      state: state,
      onSuccess: onSuccess,
      onError: onError ?? (_,__) => SliverToBoxAdapter(
        child: ErrorView(message: state.message,retry: retry,),
      ),
      onLoading: onLoading ?? (_) => const SliverToBoxAdapter(
        child: Center(
          child: CircularProgressIndicator(),
        )
      ),
      onInit: onInit ?? (_) => const SliverToBoxAdapter(
        child: Center(
          child: CircularProgressIndicator(),
        )
      ),
  );


}