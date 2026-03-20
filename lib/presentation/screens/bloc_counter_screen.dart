import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forms_app/presentation/blocs/counter_bloc/counter_bloc.dart';

class BlocCounterScreen extends StatelessWidget {
  const BlocCounterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    //Se crea un bloc para manejar estado y lógica de los contadores
    return BlocProvider(
      create: (_) => CounterBloc(), //Crea una instancia de counter bloc
      child:
          const BlocCounterView(), //Widget que tendrá acceso a los estados y lógica del bloc (y heredado a sus hijos)
    );
  }
}

class BlocCounterView extends StatelessWidget {
  const BlocCounterView({super.key});

  void increaseCounterBy(BuildContext context, [int value = 1]) {
    // context.read<CounterBloc>().add(CounterIncreased(value));
    context.read<CounterBloc>().increaseBy(
      value,
    ); //Accede a la lógica del bloc y ejecuta la función para aumentar el valor del contador
  }

  void resetTransactions(BuildContext context) {
    // context.read<CounterBloc>().add(CounterReset());
    context
        .read<CounterBloc>()
        .resetCounter(); //Accede a la lógica del bloc y ejecuta la función para reiniciar el contador
  }

  @override
  Widget build(BuildContext context) {
    final transactionCount = context.select(
      (CounterBloc bloc) => bloc.state.transactionCount,
    ); //Escucha a la parte del estado del bloc que hace referencia al número de transacciones hechas

    final counter = context.select((CounterBloc bloc) => bloc.state.counter); //Escucha a la parte del estado del bloc que hace referencia al contador

    return Scaffold(
      appBar: AppBar(
        title: Text(('Bloc counter: $transactionCount')),
        actions: [
          IconButton(
            onPressed: () => resetTransactions(context),
            icon: const Icon(Icons.refresh_rounded),
          ),
        ],
      ),
      body: Center(
        child: Text(('Counter value: $counter')),
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          const SizedBox(height: 10),
          FloatingActionButton(
            heroTag: '1',
            child: const Text('+3'),
            onPressed: () => increaseCounterBy(context, 3),
          ),
          const SizedBox(height: 10),
          FloatingActionButton(
            heroTag: '2',
            child: const Text('+2'),
            onPressed: () => increaseCounterBy(context, 2),
          ),
          const SizedBox(height: 10),
          FloatingActionButton(
            heroTag: '3',
            child: const Text('+1'),
            onPressed: () => increaseCounterBy(context),
          ),
        ],
      ),
    );
  }
}
