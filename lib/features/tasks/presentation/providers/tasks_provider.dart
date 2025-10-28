import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:practica_10/core/network/dio_client.dart';
import 'package:practica_10/core/network/network_exceptions.dart';
import 'package:practica_10/features/tasks/data/datasources/tasks_remote_datasource.dart';
import 'package:practica_10/features/tasks/data/repositories/tasks_repository_impl.dart';
import 'package:practica_10/features/tasks/domain/entities/task.dart';
import 'package:practica_10/features/tasks/domain/repositories/tasks_repository.dart';

// Provider for DioClient
final dioClientProvider = Provider<DioClient>((ref) => DioClient());

// Provider for TasksRemoteDataSource
final tasksRemoteDataSourceProvider = Provider<TasksRemoteDataSource>((ref) {
  return TasksRemoteDataSource(ref.watch(dioClientProvider));
});

// Provider for TasksRepository
final tasksRepositoryProvider = Provider<TasksRepository>((ref) {
  return TasksRepositoryImpl(ref.watch(tasksRemoteDataSourceProvider));
});

class TasksNotifier extends AsyncNotifier<List<Task>> {
  @override
  Future<List<Task>> build() async {
    return ref.read(tasksRepositoryProvider).getAllTasks();
  }

  Future<void> createTask(String title, String description) async {
    state = const AsyncValue.loading();
    
    try {
      final newTask = Task(title: title, description: description);
      final createdTask = await ref.read(tasksRepositoryProvider).createTask(newTask);
      state.whenData((tasks) {
        state = AsyncValue.data([...tasks, createdTask]);
      });
    } on NetworkException catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
      rethrow;
    }
  }
}

final tasksProvider = AsyncNotifierProvider<TasksNotifier, List<Task>>(() {
  return TasksNotifier();
});
