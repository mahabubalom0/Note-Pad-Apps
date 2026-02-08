import 'package:hive/hive.dart';
part 'Note_model.g.dart';

@HiveType(typeId: 0)
class NoteModel {
  @HiveField(0)
  String title;
  @HiveField(1)
  String description;
  @HiveField(2)
  String date;
  @HiveField(3)

  NoteModel(this.title, this.description, this.date);
}
