import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import '../../app_core/app_constants/app_routes.dart';
import '../../app_core/app_design/app_color_scheme.dart';
import '../../app_core/app_design/app_text_styles.dart';
import '../../app_navigation/navigation_extensions.dart';
import 'webview_cubit/webview_cubit.dart';
import 'webview_cubit/webview_state.dart';

class WebViewScreen extends StatelessWidget {
  const WebViewScreen({super.key, required this.title, required this.url});
  static const String routeName = AppRoutes.webview;
  final String title;
  final String url;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => WebviewCubit(),
      child: Scaffold(
        backgroundColor: AppColors.base.abyss,
        appBar: AppBar(
          backgroundColor: AppColors.base.abyss,
          leading: IconButton(
            icon: Icon(Icons.arrow_back, color: AppColors.base.ink),
            onPressed: () => context.safePop(),
          ),
          title: Text(
            title,
            style: context.textStyles.display.hMd.copyWith(color: AppColors.base.ink),
          ),
        ),
        body: Column(
          children: [
            BlocBuilder<WebviewCubit, WebviewState>(
              builder: (context, state) {
                if (state.progress >= 1) return const SizedBox.shrink();
                return LinearProgressIndicator(
                  value: state.progress,
                  color: AppColors.brand.cyan,
                  backgroundColor: AppColors.base.chipBg,
                );
              },
            ),
            Expanded(
              child: Builder(
                builder: (context) => InAppWebView(
                  initialUrlRequest: URLRequest(url: WebUri(url)),
                  onProgressChanged: (controller, progress) =>
                      context.read<WebviewCubit>().setProgress(progress),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
