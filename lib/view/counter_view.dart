
import 'package:counterapp/viewmodel/counter_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CounterView extends ConsumerWidget {

  const CounterView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    
    final counter = ref.watch(counterProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text('Counter'),
      ),
      body: Center(
        child: Column(
          children: [
            Text('valeur du compteur : ${counter.valeur}'),
            const SizedBox(height: 20,),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  onPressed: (){
                    ref.read(counterProvider.notifier).increment();
                  }, 
                  icon: Icon(Icons.add),
                ),
                IconButton(
                  onPressed: (){
                    ref.read(counterProvider.notifier).decrement();
                  }, 
                  icon: Icon(Icons.remove)
                )
              ],
            )
          ],
        ),
      ),
    ) ;
  }
}