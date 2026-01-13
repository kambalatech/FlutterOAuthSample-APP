import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:webview_flutter/webview_flutter.dart';

import 'show_session.dart';

class Initauth extends StatefulWidget {
  const Initauth({super.key});

  @override
  State<Initauth> createState() => _InitauthState();
}

class _InitauthState extends State<Initauth> {
  WebViewController? _controller;

  @override
  void initState() {
    super.initState();
    initSetup();
  }

  Future<void> initSetup() async {
    var data = await rootBundle.loadString(
      'assets/config/noren_oauth_config.json',
    );

    final WebViewController controller = .new()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onNavigationRequest: (NavigationRequest request) {
            Uri url = Uri.parse(request.url);
            if (url.hasQuery) {
              var code = url.queryParameters['code'];

              if (code != null) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Code generated successfully.')),
                );
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ShowSession(code: code),
                  ),
                );
                return NavigationDecision.prevent;
              }
            }
            return NavigationDecision.navigate;
          },
        ),
      )
      ..loadRequest(Uri.parse(jsonDecode(data)['OAuthUrl']));
    setState(() {
      _controller = controller;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,

        title: Text("Noren OAuth Sample App"),
      ),
      body: _controller != null
          ? WebViewWidget(controller: _controller!)
          : const Center(child: CircularProgressIndicator()),
    );
  }
}
