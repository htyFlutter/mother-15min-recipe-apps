import 'package:flutter_packages/themedata/app_theme.dart';
import 'package:material_ui/material_ui.dart';

class TextInput extends StatefulWidget {
  const new({super.key});

  @override
  State<TextInput> createState() => _TextInputState();
}

class _TextInputState extends State<TextInput> {
  final TextEditingController _controller = TextEditingController();

  //終わったら閉じる
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  //レイアウト
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 56,
      width: 272,
      child: TextField(
        controller: _controller,
        decoration: InputDecoration(
          filled: true,
          fillColor: Color(0xFFBFC5CA),  
          prefixIcon: IconButton(
            onPressed: (){}, 
            icon: Icon(Icons.photo_camera, color: AppTheme.greenColor)
          ),      
          hintText: '部品完成！',
          suffixIcon: IconButton(
            onPressed: (){}, 
            icon: Icon(Icons.send, color: AppTheme.greenColor)
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(50)
          ),                   
        ),
      ),
    );
  }
}
