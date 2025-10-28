import 'package:practica_10/features/tasks/domain/entities/task.dart';

abstract class TasksRepository {
  Future<List<Task>> getAllTasks();
  Future<Task> createTask(Task task);
  Future<Task> getTaskDetails(int taskId);
}
