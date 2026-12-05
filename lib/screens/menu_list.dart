import 'package:material_ui/material_ui.dart';
import 'package:flutter_packages/themedata/app_theme.dart';

class MenuList extends StatefulWidget {
  const new({super.key});

  @override
  State<MenuList> createState() => _MenuListState();
}

class _MenuListState extends State<MenuList> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppTheme.mainColor,
        title: Text(
          "Menu List",
          style: AppTheme.bodyFonts,
        ),
      ),
      body: Center(
        child: Text(
          "Menu List",
          style: AppTheme.bodyFonts,
        )
      ),
    );
  }
}
