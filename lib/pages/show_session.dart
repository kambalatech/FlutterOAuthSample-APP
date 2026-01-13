import 'package:flutter/material.dart';
import 'package:noren_oauth_wrapper/noren_oauth_wrapper.dart';
import 'package:oauth_sample_app/services/locator.dart';

class ShowSession extends StatefulWidget {
  final String code;
  const ShowSession({super.key, required this.code});

  @override
  State<ShowSession> createState() => _ShowSessionState();
}

class _ShowSessionState extends State<ShowSession> {
  final TextEditingController _controller = .new();
  final TextEditingController _limitcontroller = .new();
  final NorenOauthManager _oauthManager = locator<NorenOauthManager>(
    instanceName: 'norenOAuthManager',
  );

  void genAcTkn() async {
    final resp = await _oauthManager.genAcsTkn(code: widget.code);
    if (mounted) {
      if (resp['access_token'] != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Access Token generated successfully.')),
        );
        setState(() {
          _controller.text = resp['access_token'];
        });
      } else {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(resp['emsg'])));
      }
    }
  }

  void getLimits() async {
    final resp = await _oauthManager.getLimits();
    _limitcontroller.text = resp.toString();
  }

  @override
  void dispose() {
    super.dispose();
    _controller.dispose();
    _limitcontroller.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text("Noren OAuth Sample App"),
      ),
      body: Padding(
        padding: EdgeInsetsGeometry.all(10),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              readOnly: true,
              decoration: InputDecoration(
                hintText: 'No Access Token',
                hintStyle: TextStyle(color: Colors.grey.withValues(alpha: 0.8)),
                border: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey),
                ),
              ),
            ),

            Align(
              alignment: Alignment.centerRight,
              child: ElevatedButton(
                onPressed: () => genAcTkn(),
                child: Text('Generate Access Token'),
              ),
            ),
            SizedBox(height: 20),
            Expanded(
              child: Column(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _limitcontroller,
                      textAlignVertical: TextAlignVertical.top,
                      readOnly: true,
                      textAlign: TextAlign.start,
                      maxLines: null,
                      expands: true,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.grey),
                        ),
                      ),
                    ),
                  ),
                  Align(
                    alignment: Alignment.centerRight,
                    child: ElevatedButton(
                      onPressed: () => getLimits(),
                      child: Text('Get Limits'),
                    ),
                  ),
                  SizedBox(height: 30),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
