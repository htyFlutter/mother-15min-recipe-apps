import 'package:flutter_packages/components/text_input.dart';
import 'package:flutter_packages/themedata/app_theme.dart';
import 'package:material_ui/material_ui.dart';

class ChatScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "test",
          style: AppTheme.bodyFonts,
        ),
      ),
      body: Center(
        child: TextInput(),
      )
    );
  }
}
