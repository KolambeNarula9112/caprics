import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/circular_progress_indicator.dart';
import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class InAppWebView extends StatefulWidget {
  final String url;
  const InAppWebView({required this.url, super.key});

  @override
  State<InAppWebView> createState() => _InAppWebViewState();
}

class _InAppWebViewState extends State<InAppWebView> {

  late final WebViewController controller;
  bool dataFetched = false;


  @override
  void initState() {
    super.initState();
    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..loadRequest(Uri.parse(widget.url))
      ..setBackgroundColor(Colors.white)
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (progress) {
            if(progress > 10) {
              setState(() {
                dataFetched = true;
              });
            }
          }
        )
      );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: getBackButtonAppBar(context, 'Mindmap'),
      body: dataFetched?
      WebViewWidget(controller: controller):
      Center(child: getCircularProgressIndicator()),
    );
  }
}
