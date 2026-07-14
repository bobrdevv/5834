import 'package:freezed_annotation/freezed_annotation.dart';

part 'webview_state.freezed.dart';

@freezed
sealed class WebviewState with _$WebviewState {
  const factory WebviewState({required double progress}) = _WebviewState;
}
