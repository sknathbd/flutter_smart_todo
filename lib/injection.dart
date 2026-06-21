import 'package:get_it/get_it.dart';
import 'package:isar_community/isar.dart';
import 'package:smart_todo/core/database/isar_service.dart';
import 'package:smart_todo/features/todo/data/datasource/todo_local_datasource.dart';
import 'package:smart_todo/features/todo/data/datasource/todo_local_datasource_impl.dart';
import 'package:smart_todo/features/todo/data/repositories/todo_repository_impl.dart';
import 'package:smart_todo/features/todo/domain/repositories/todo_repository.dart';
import 'package:smart_todo/features/todo/domain/usecases/add_todo.dart';
import 'package:smart_todo/features/todo/domain/usecases/delete_todo.dart';
import 'package:smart_todo/features/todo/domain/usecases/get_todos.dart';
import 'package:smart_todo/features/todo/domain/usecases/update_todo.dart';

final sl = GetIt.instance;

Future<void> setup() async {
  final isar = await IsarService.init();

  sl.registerSingleton<Isar>(isar);

  sl.registerLazySingleton<TodoLocalDatasource>(
    () => TodoLocalDatasourceImpl(sl()),
  );

  sl.registerLazySingleton<TodoRepository>(() => TodoRepositoryImpl(sl()));

  sl.registerLazySingleton(() => GetTodos(sl()));
  sl.registerLazySingleton(() => AddTodo(sl()));
  sl.registerLazySingleton(() => UpdateTodo(sl()));
  sl.registerLazySingleton(() => DeleteTodo(sl()));
}
