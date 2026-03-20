import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forms_app/presentation/blocs/counter_cubit/counter_cubit.dart';

class CubitCounterScreen extends StatelessWidget {
  const CubitCounterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      child: const _CubitCounterView(),
      create: (_) => CounterCubit(),
    );
  }
}

class _CubitCounterView extends StatelessWidget {
  const _CubitCounterView();

  @override
  Widget build(BuildContext context) {
    // final counterState = context.watch<CounterCubit>().state;
    final cubitActions = context.read<CounterCubit>();
    final transactionCount = context.select(
      (CounterCubit cubit) => cubit.state.transactionCount,
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(('Cubit counter: $transactionCount')),
        actions: [
          IconButton(
            onPressed: () {
              cubitActions.reset();
            },
            icon: const Icon(Icons.refresh_rounded),
          ),
        ],
      ),
      body: Center(
        //Escuchar el estado del counterCubit y reconstruye el widget (text) cada que cambia el estado
        child: BlocBuilder<CounterCubit, CounterState>(
          buildWhen: (previous, current) => current.counter != previous.counter, //Solo reconstruye el widget cuando cambia el estado del counter y no cuando cambia todo el estado
          builder: (context, state) {
            return Text('Counter value: ${state.counter}');
          },
        ),
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          const SizedBox(height: 10),
          FloatingActionButton(
            heroTag: '1',
            child: const Text('+3'),
            onPressed: () => cubitActions.increaseBy(3),
          ),
          const SizedBox(height: 10),
          FloatingActionButton(
            heroTag: '2',
            child: const Text('+2'),
            onPressed: () => cubitActions.increaseBy(2),
          ),
          const SizedBox(height: 10),
          FloatingActionButton(
            heroTag: '3',
            child: const Text('+1'),
            onPressed: () => cubitActions.increaseBy(1),
          ),
        ],
      ),
    );
  }
}
