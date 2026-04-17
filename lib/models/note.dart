import 'package:hive/hive.dart';

part 'note.g.dart';

@HiveType(typeId: 0)
class Note extends HiveObject {
  @HiveField(0)
  late String id;

  @HiveField(1)
  late String title;

  @HiveField(2)
  late String content;

  @HiveField(3)
  late String createdAt; // store as ISO string e.g. DateTime.now().toIso8601String()

  @HiveField(4)
  late bool isAiGenerated; // true if saved from AI response, false if manually typed
}
