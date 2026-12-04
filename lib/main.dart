import 'package:flutter_packages/screens/chat_screen.dart';
import 'package:flutter_packages/screens/menu_list.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(),
      title: "Mother 15 minites App",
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
      body: _screens[_selectedIndex],
      bottomNavigationBar: NavigationBar(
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
    );
  }
}
