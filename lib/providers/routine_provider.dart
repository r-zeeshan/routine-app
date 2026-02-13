import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/routine.dart';

final routineProvider = Provider<Routine>((ref) {
  return const Routine(
    id: '1',
    title: 'Morning Routine',
    tasks: [
      Task(
        id: '1',
        title: 'Brush Teeth',
        microSteps: [
          MicroStep(id: '1', title: 'Get toothbrush'),
          MicroStep(id: '2', title: 'Apply toothpaste'),
          MicroStep(id: '3', title: 'Brush for 2 minutes'),
        ],
      ),
      Task(
        id: '2',
        title: 'Get Dressed',
        microSteps: [
          MicroStep(id: '1', title: 'Pick out clothes'),
          MicroStep(id: '2', title: 'Put on shirt'),
          MicroStep(id: '3', title: 'Put on pants'),
          MicroStep(id: '4', title: 'Put on socks and shoes'),
        ],
      ),
      Task(
        id: '3',
        title: 'Eat Breakfast',
        microSteps: [
          MicroStep(id: '1', title: 'Sit at the table'),
          MicroStep(id: '2', title: 'Eat your food'),
        ],
      ),
      Task(
        id: '4',
        title: 'Pack Backpack',
        microSteps: [
          MicroStep(id: '1', title: 'Get backpack'),
          MicroStep(id: '2', title: 'Put in lunch box'),
          MicroStep(id: '3', title: 'Put in homework folder'),
        ],
      ),
    ],
  );
});

final currentTaskIndexProvider = StateProvider<int>((ref) => 0);
