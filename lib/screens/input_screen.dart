import 'package:flutter/material.dart';
import 'preview_screen.dart';

class InputScreen extends StatefulWidget {
  const InputScreen({Key? key}) : super(key: key);

  @override
  State<InputScreen> createState() => _InputScreenState();
}

class _InputScreenState extends State<InputScreen> {
  final _textController = TextEditingController();
  double _currentTextSize = 20.0;

  final String _robotIconUrl = 'https://emojiisland.com/cdn/shop/products/Robot_Emoji_Icon_abe1111a-1293-4668-bdf9-9ceb05cff58e_large.png?v=1571606090';

  void _navigateToPreview() async {
    final textToSend = _textController.text;
    final sizeToSend = _currentTextSize;

    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PreviewScreen(
          text: textToSend,
          size: sizeToSend,
        ),
      ),
    );

    String message;
    if (result == 'ok') {
      message = 'Cool!';
    } else if (result == 'cancel') {
      message = 'Let’s try something else.';
    } else {
      message = "Don't know what to say.";
    }

    if (!mounted) return;
    _showResultDialog(message);
  }

  void _showResultDialog(String message) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.network(
              _robotIconUrl,
              height: 80,
              width: 80,
              errorBuilder: (context, error, stackTrace) {
                return const Icon(Icons.android, size: 80, color: Colors.grey);
              },
            ),
            const SizedBox(height: 16),
            // 2.
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 18),
            ),
          ],
        ),
        actionsAlignment: MainAxisAlignment.center,
        actions: [
          TextButton(
            child: const Text('OK'),
            onPressed: () => Navigator.of(ctx).pop(),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Text previewer'),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextField(
                controller: _textController,
                decoration: const InputDecoration(
                  labelText: 'Text',
                  hintText: 'Enter some text',
                ),
              ),
              const SizedBox(height: 24.0),

              Text(
                'Font size: ${_currentTextSize.round()}',
                style: const TextStyle(fontSize: 16),
                textAlign: TextAlign.center,
              ),
              Slider(
                value: _currentTextSize,
                min: 10.0,
                max: 61.0,
                divisions: 51,
                label: _currentTextSize.round().toString(),
                onChanged: (double value) {
                  setState(() {
                    _currentTextSize = value;
                  });
                },
              ),
              const SizedBox(height: 32.0),

              ElevatedButton(
                onPressed: _navigateToPreview,
                child: const Text('Preview'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}