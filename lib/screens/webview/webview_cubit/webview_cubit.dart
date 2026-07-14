import 'package:flutter_bloc/flutter_bloc.dart';
import 'webview_state.dart';

class WebviewCubit extends Cubit<WebviewState> {
  WebviewCubit() : super(const WebviewState(progress: 0));

  void setProgress(int progress) => emit(WebviewState(progress: progress / 100));
}
