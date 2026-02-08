import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:writingpad/model/Note_model.dart';

class NoteController extends GetxController {
 // List<NoteModel> notes = [];
  final Box box = Hive.box("notes");

 TextEditingController titleclt=TextEditingController();
 TextEditingController descriptionclt=TextEditingController();

  void addnote(NoteModel note) {
    box.add(note);
    update();
  }

  void deletenote(int index) {
    box.deleteAt(index);
    update();
  }

  void updatenote(int index, NoteModel note) {
    box.putAt(index, note);
    update();
  }
}
