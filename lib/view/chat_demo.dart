import 'package:flutter/material.dart';
import 'screens/chat_screen.dart';

/// Run: flutter run -d chrome -t lib/view/chat_demo.dart
/// This entrypoint is intentionally separate from the team-owned lib/main.dart.
void main() => runApp(const WeekwiseChatDemo());

class WeekwiseChatDemo extends StatelessWidget {
  const WeekwiseChatDemo({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Weekwise | Chat UI Demo',
        theme: ThemeData(
          brightness: Brightness.dark,
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF6778F8),
            brightness: Brightness.dark,
          ),
          fontFamily: 'Roboto',
        ),
        home: const ChatScreen(),
      );
}
