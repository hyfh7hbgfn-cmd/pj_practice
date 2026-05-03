import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pj_practice/main.dart';
import 'package:pj_practice/shared/widget/app_button.dart';
import 'package:pj_practice/screen/reiverpod/riverpod_top_page.dart';
import 'package:pj_practice/screen/settings/settings_top_page.dart';

class WidgetTopPage extends StatefulWidget {
  const WidgetTopPage({super.key});

  @override
  State<WidgetTopPage> createState() => _WidgetTopPageState();
}

class _WidgetTopPageState extends State<WidgetTopPage> {
  int _selectedIndex = 0;

  final List<Widget> _pages = const [
    _WidgetPage(),
    RiverpodTopPage(),
    SettingsTopPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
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

class _WidgetPage extends ConsumerWidget {
  const _WidgetPage();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text('Welcome to Flutter Learning App!'),
          const SizedBox(height: 20),
          AppButton(
            text: "Increment",
            onPressed: () => ref.read(counterProvider.notifier).increment(),
          ),
        ],
      ),
    );
  }
}
