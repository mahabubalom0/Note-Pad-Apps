import 'package:flutter/material.dart';

class FevoriteScreens extends StatefulWidget {
  const FevoriteScreens({super.key});

  @override
  State<FevoriteScreens> createState() => _FevoriteScreensState();
}

class _FevoriteScreensState extends State<FevoriteScreens> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Text("fevarite")));
  }
}
