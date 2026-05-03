import 'package:flutter/material.dart';
import 'package:pj_practice/screen/widget/widget_top_page.dart';
import 'package:pj_practice/screen/reiverpod/riverpod_top_page.dart';
import 'package:pj_practice/screen/settings/settings_top_page.dart';

class TopPage extends StatefulWidget {
  const TopPage({super.key});

  @override
  State<TopPage> createState() => _WidgetTopPageState();
}

class _WidgetTopPageState extends State<TopPage> {
  int _selectedIndex = 0;

  final List<Widget> _pages = const [
    WidgetTopPage(),
    RiverpodTopPage(),
    SettingsTopPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text('Flutter Learning App'),
      ),
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        backgroundColor: Colors.blue,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.blue[100],
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.widgets),
            label: 'Widget',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.schema),
            label: 'Riverpod',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}
