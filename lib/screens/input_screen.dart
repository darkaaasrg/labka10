import 'package:flutter/material.dart';
import 'preview_screen.dart';

class InputScreen extends StatefulWidget {
  const InputScreen({Key? key}) : super(key: key);

  @override
  State<InputScreen> createState() => _InputScreenState();
}

class _InputScreenState extends State<InputScreen> {
  // Контролер для тексту та змінна для розміру
  final _textController = TextEditingController();
  double _currentTextSize = 20.0;

  // URL іконки робота
  final String _robotIconUrl = 'https://emojiisland.com/cdn/shop/products/Robot_Emoji_Icon_abe1111a-1293-4668-bdf9-9ceb05cff58e_large.png?v=1571606090';

  // Асинхронна функція для навігації
  void _navigateToPreview() async {
    final textToSend = _textController.text;
    final sizeToSend = _currentTextSize;

    // 'await' - чекаємо, поки 2-й екран закриється і поверне результат
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PreviewScreen(
          text: textToSend,
          size: sizeToSend,
        ),
      ),
    );

    // --- Обробка результату ---
    String message;
    if (result == 'ok') {
      message = 'Cool!';
    } else if (result == 'cancel') {
      message = 'Let’s try something else.';
    } else {
      // 'result' буде 'null', якщо натиснути системну кнопку "Назад"
      message = "Don't know what to say.";
    }

    // Перевірка, чи віджет ще існує (стандарт безпеки)
    if (!mounted) return;

    // Показуємо діалог з відповідним повідомленням
    _showResultDialog(message);
  }

  // Функція для показу діалогу З РОБОТОМ
  void _showResultDialog(String message) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        // Заголовок не потрібен, згідно зі скріншотом
        content: Column(
          mainAxisSize: MainAxisSize.min, // Щоб колонка не розтягувалася
          children: [
            // 1. Іконка робота
            Image.network(
              _robotIconUrl,
              height: 80,
              width: 80,
              // Заглушка на випадок, якщо картинка не завантажиться
              errorBuilder: (context, error, stackTrace) {
                return const Icon(Icons.android, size: 80, color: Colors.grey);
              },
            ),
            const SizedBox(height: 16),
            // 2. Текст повідомлення
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 18),
            ),
          ],
        ),
        actionsAlignment: MainAxisAlignment.center, // Кнопка по центру
        actions: [
          TextButton(
            child: const Text('OK'),
            onPressed: () => Navigator.of(ctx).pop(), // Закрити діалог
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
      // Додаємо 'Center'
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),

          // --- ВИПРАВЛЕНО ---
          // Я повернув віджет 'Column',
          // який був випадково видалений.
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Поле для введення тексту
              TextField(
                controller: _textController,
                decoration: const InputDecoration(
                  labelText: 'Text', // Напис над полем
                  hintText: 'Enter some text', // Напис всередині поля
                ),
              ),
              const SizedBox(height: 24.0),

              // Повзунок для вибору розміру
              Text(
                'Font size: ${_currentTextSize.round()}',
                style: const TextStyle(fontSize: 16),
                textAlign: TextAlign.center,
              ),
              Slider(
                value: _currentTextSize,
                min: 10.0,
                max: 61.0, // Як на скріншоті
                divisions: 51,
                label: _currentTextSize.round().toString(),
                // Колір автоматично візьметься з теми
                onChanged: (double value) {
                  // setState() перебудовує екран, щоб оновити текст
                  setState(() {
                    _currentTextSize = value;
                  });
                },
              ),
              const SizedBox(height: 32.0),

              // Кнопка для переходу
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