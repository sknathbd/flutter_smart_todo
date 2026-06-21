import 'package:isar_community/isar.dart';

part 'todo_model.g.dart';

@collection
class TodoModel {
  Id isarId = Isar.autoIncrement;
  @Index(unique: true)
  late String id;
  late String title;
  late bool completed;
}
