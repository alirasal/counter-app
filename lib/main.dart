import 'package:counter/countcontrol.dart';
import 'package:counter/counter.dart';
import 'package:counter/counterproviderui.dart';
import 'package:counter/themecontroller.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => countercontroller()),
        ChangeNotifierProvider(create: (context) => Themecontroller()),
      ],
      child: Consumer<Themecontroller>(
        builder: (context, value, child) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: ThemeData.light(),
            darkTheme: ThemeData.dark(),
            themeMode: value.info,
            home: Counterproviderui(),
          );
        },
      ),
    ),
  );
}
