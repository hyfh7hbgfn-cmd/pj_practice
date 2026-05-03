import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pj_practice/main.dart';
import 'package:pj_practice/shared/widget/app_button.dart';

class WidgetTopPage extends ConsumerWidget {
  const WidgetTopPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: Center(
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
      ),
    );
  }
}