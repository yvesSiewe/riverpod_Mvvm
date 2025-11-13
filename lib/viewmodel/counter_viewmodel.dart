
import 'package:counterapp/model/counter.dart';
import 'package:riverpod/legacy.dart';

class CounterViewmodel extends StateNotifier<Counter> {
  CounterViewmodel() : super(Counter(0));

  void increment(){
    state = state.copywith(state.valeur + 1);
  }

  void decrement(){
    if (state.valeur>0) {
      state = state.copywith(state.valeur - 1);
    }
  }

  void reset(){
    state = Counter(0);
  }
}

final counterProvider = StateNotifierProvider<CounterViewmodel, Counter>((ref){
  return CounterViewmodel();
});