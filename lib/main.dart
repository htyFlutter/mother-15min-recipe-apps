import 'package:flutter_packages/screens/chat_screen.dart';
import 'package:flutter_packages/screens/menu_list.dart';
import 'package:flutter_packages/themedata/app_theme.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: AppTheme.light,
      title: "Mother 15 minutes App",
      home: MotherCookingApp(),
    );
  }
}

class MotherCookingApp extends StatefulWidget {
  const new({super.key});

  @override
  State<MotherCookingApp> createState() => _MotherCookingAppState();
}

class _MotherCookingAppState extends State<MotherCookingApp> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    ChatScreen(),
    MenuList()
  ];



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.mainColor,
      body: _screens[_selectedIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(
              color: AppTheme.black,
              width: 1,
            )
          )
        ),
        child: NavigationBar(
          backgroundColor: AppTheme.mainColor,
          onDestinationSelected: (int index) {
            setState(() {
              _selectedIndex = index;
            });
          },
          selectedIndex: _selectedIndex,
          labelBehavior: NavigationDestinationLabelBehavior.alwaysHide,
          destinations: const <Widget>[
            NavigationDestination(
              icon: Icon(Icons.chat_bubble_outlined),
              selectedIcon: Icon(Icons.chat_bubble),
              label: "チャット",
            ),
            NavigationDestination(
              icon: Icon(Icons.menu_book_outlined),
              selectedIcon: Icon(Icons.menu_book),
              label: "メニュー一覧",
            ),
          ],
        ),
      ),
    );
  }
}
