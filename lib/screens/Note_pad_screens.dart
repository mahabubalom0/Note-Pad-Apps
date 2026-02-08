import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:writingpad/controller/Note_Controller.dart';
import 'package:writingpad/model/Note_model.dart';
import 'package:writingpad/utlis/AllColors.dart';
import 'package:writingpad/utlis/AllIcons.dart';
import 'package:writingpad/utlis/AllStyles.dart';
import 'package:writingpad/widgets/customeButton.dart';
import 'package:writingpad/widgets/customeTextfiled.dart';

class NotePadScreens extends StatefulWidget {
  const NotePadScreens({super.key});

  @override
  State<NotePadScreens> createState() => _NotePadScreensState();
}

class _NotePadScreensState extends State<NotePadScreens> {
  //Getx object
  NoteController controller = Get.put(NoteController());
  final Box box = Hive.box("notes");

  // TextEditingController titlecontroller = TextEditingController();
  // TextEditingController descriptioncontroller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AllColors.brown[300],
        title: Text(
          "NotePad",
          style: AllStyle.subhaddingstyle.copyWith(
            fontSize: 25,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SizedBox(
        width: Get.width,
        child: GetBuilder<NoteController>(
          builder: (_) {
            return box.isEmpty
                ? SizedBox(
                    height: Get.height,

                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Icon(AllIcons.folder, size: 60),
                        Text(
                          "Folder Emply",
                          style: TextStyle(
                            fontSize: 21,
                            fontWeight: FontWeight.bold,
                            color: AllColors.black,
                          ),
                        ),
                      ],
                    ),
                  )
                : ValueListenableBuilder(
                    valueListenable: box.listenable(),
                    builder: (context, value, child) {
                      return ListView.builder(
                        itemCount: box.keys.length,
                        itemBuilder: (context, index) {
                          NoteModel note = box.getAt(index);
                          return ListTile(
                            title: Text(note.title),
                            subtitle: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,

                              children: [
                              Text(note.description),
                              Text(note.date)
                            ],),

                            trailing: SizedBox(
                              width:
                                  100, // একটি নির্দিষ্ট উইডথ দিন অথবা Row তে minSize ব্যবহার করুন
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                mainAxisSize:
                                    MainAxisSize.min, // এটিই আসল সমাধান
                                children: [
                                  IconButton(
                                    onPressed: () {
                                      _showDailog(context, index );
                                    },
                                    icon: Icon(
                                      AllIcons.edite,
                                      color: AllColors.brown,
                                    ),
                                  ),
                                  IconButton(
                                    onPressed: () {
                                      controller.deletenote(index);
                                    },
                                    icon: Icon(
                                      AllIcons.deleate,
                                      color: AllColors.red,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      );
                    },
                  );
          },
        ),
      ),
    );
  }

  void _showDailog(BuildContext context, int index) {
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (BuildContext context) {
        return Center(
          child: SingleChildScrollView(
            child: AlertDialog(
              backgroundColor: AllColors.brown,

              content: Column(
                children: [
                  Custometextfiled(
                    laveltext: "Title",
                    hintText: "Title",
                    controller: controller.titleclt,
                  ),
                  SizedBox(height: 10,),
                  Custometextfiled(
                    laveltext: "Description",
                    hintText: "Description",
                    controller: controller.descriptionclt,
                  ),
                ],
              ),
              actions: [
                Customebutton(
                  onTap: () {
                    setState(() {
                      controller.updatenote(
                        index,
                        NoteModel(
                          controller.titleclt.text,
                          controller.descriptionclt.text,
                          "7aug,2026",
                        ),
                      );
                      Get.back();
                    });
                  },
                  text: "Updated",
                  boxcolor: AllColors.purple,
                ),
                Customebutton(
                  onTap: () {
                    Get.back();
                  },
                  text: "Cancel",
                  boxcolor: Colors.red,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
