import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pj_practice/main.dart';
import 'package:pj_practice/shared/widget/app_button.dart';

class RiverpodTopPage extends ConsumerWidget {
  const RiverpodTopPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final count = ref.watch(counterProvider);

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Riverpod State Management'),
            const SizedBox(height: 20),
            Text(
              'Counter: $count',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 20),
            AppButton(
              text: 'Increment',
              onPressed: () => ref.read(counterProvider.notifier).increment(),
            ),
            const SizedBox(height: 10),
            AppButton(
              text: 'Decrement',
              onPressed: () => ref.read(counterProvider.notifier).decrement(),
            ),
          ],
        ),
      ),
    );
  }
}
