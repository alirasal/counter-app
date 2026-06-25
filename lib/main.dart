import 'package:counter/countcontrol.dart';
import 'package:counter/counter.dart';
import 'package:counter/counterproviderui.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ChangeNotifierProvider(
        create: (context) => countercontroller(),
        child: Counterproviderui(),
      ),
    ),
  );
}
