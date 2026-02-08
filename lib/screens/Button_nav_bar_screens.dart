import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:writingpad/controller/Note_Controller.dart';
import 'package:writingpad/model/Note_model.dart';
import 'package:writingpad/screens/Fevorite_screens.dart';
import 'package:writingpad/screens/Note_pad_screens.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:writingpad/utlis/AllColors.dart';
import 'package:writingpad/utlis/AllIcons.dart';

class ButtonNavBarScreens extends StatefulWidget {
  const ButtonNavBarScreens({super.key});

  @override
  State<ButtonNavBarScreens> createState() => _ButtonNavBarScreensState();
}

class _ButtonNavBarScreensState extends State<ButtonNavBarScreens> {
  // Getx Object
  NoteController controller = Get.put(NoteController());

  List<Widget> pages = [NotePadScreens(), FevoriteScreens()];

  // TextEditingController _titlecontriller = TextEditingController();
  // TextEditingController _descriptioncontroller = TextEditingController();

  int _currentindex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton(
        child: Icon(AllIcons.add, color: AllColors.white, size: 30),
        backgroundColor: AllColors.black,
        onPressed: () {
          _showAlatdilog(context);
        },
      ),
      bottomNavigationBar: GNav(
        backgroundColor: AllColors.brown.withOpacity(.7),

        textSize: 40,
        tabBorderRadius: 100,
        tabActiveBorder: Border.all(
          color: AllColors.purple,
          width: 1,
        ), // tab button border
        tabBorder: Border.all(
          color: Colors.grey,
          width: 1,
        ), // tab button border
        tabShadow: [
          BoxShadow(color: AllColors.red.withOpacity(0.3), blurRadius: 8),
        ], // tab button shadow
        curve: Curves.bounceInOut, // tab animation curves
        // duration: Duration(milliseconds: 1), // tab animation duration
        gap: 8, // the tab button gap between icon and text
        color: const Color.fromARGB(255, 181, 75, 75), // unselected icon color
        activeColor: Colors.purple,

        // selected icon and text color
        iconSize: 30, // tab button icon size
        tabBackgroundColor: AllColors.brown.withOpacity(0.1),
        // selected tab background color
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 5),
        selectedIndex: _currentindex,
        onTabChange: (value) {
          setState(() {
            _currentindex = value;
          });
        }, // navigation bar padding
        tabs: [
          GButton(icon: AllIcons.noteiscons, text: 'Note'),
          GButton(icon: AllIcons.fevoriteicons, text: 'Fevorite'),
        ],
      ),
      body: pages[_currentindex],
    );
  }

  void _showAlatdilog(BuildContext context) {
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (BuildContext context) {
        return Center(
          child: SingleChildScrollView(
            child: AlertDialog(
              title: Text("Create a AlartDailog"),
              content: Column(
                children: [
                  TextField(
                    controller: controller.titleclt,
                    decoration: InputDecoration(hintText: "enter youre title"),
                  ),
                  TextField(
                    controller: controller.descriptionclt,
                    decoration: InputDecoration(
                      hintText: "enter youre description",

                      fillColor: AllColors.black,
                    ),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text("Cancel"),
                  style: TextButton.styleFrom(
                    backgroundColor: AllColors.red,
                    foregroundColor: AllColors.white,
                  ),
                ),
                TextButton(
                  onPressed: () {
                    controller.addnote(
                      NoteModel(
                        controller.titleclt.text,
                        controller.descriptionclt.text,
                        '7jun 2025',
                      ),
                    );
                    Navigator.pop(context);
                  },
                  child: Text("save"),
                  style: TextButton.styleFrom(
                    backgroundColor: AllColors.brown,
                    foregroundColor: AllColors.white,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
