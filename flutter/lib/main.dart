import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:http/http.dart' as http;

void main() => runApp(const PlmApp());

class PlmApp extends StatelessWidget {
  const PlmApp({super.key});
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: PlmPage(),
    );
  }
}

class PlmPage extends StatelessWidget {
  const PlmPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: InAppWebView(
          initialFile: 'assets/index.html',
          initialSettings: InAppWebViewSettings(
            javaScriptEnabled: true,
            domStorageEnabled: true,
          ),
          onWebViewCreated: (controller) {
            controller.addJavaScriptHandler(
              handlerName: 'plmRequest',
              callback: (args) async {
                final url = args[0] as String;
                final method = args[1] as String;
                final headers = Map<String, String>.from(
                    jsonDecode(args[2] as String) as Map);
                final body = args[3] as String;
                final request = http.Request(method, Uri.parse(url));
                request.headers.addAll(headers);
                request.body = body;
                final response =
                    await http.Response.fromStream(await request.send());
                return {'status': response.statusCode, 'body': response.body};
              },
            );
          },
        ),
      ),
    );
  }
}
