class MicroStep {
  final String id;
  final String title;

  const MicroStep({
    required this.id,
    required this.title,
  });
}

class Task {
  final String id;
  final String title;
  final List<MicroStep> microSteps;

  const Task({
    required this.id,
    required this.title,
    required this.microSteps,
  });

  int get microStepCount => microSteps.length;
}

class Routine {
  final String id;
  final String title;
  final List<Task> tasks;

  const Routine({
    required this.id,
    required this.title,
    required this.tasks,
  });

  int get taskCount => tasks.length;
}
