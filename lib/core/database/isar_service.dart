import 'package:isar_community/isar.dart';
import 'package:path_provider/path_provider.dart';
import 'package:smart_todo/features/todo/data/models/todo_model.dart';

class IsarService {
  static Future<Isar> init() async {
    final dir = await getApplicationDocumentsDirectory();

    return await Isar.open([TodoModelSchema], directory: dir.path);
  }
}
