import 'package:counter/countcontrol.dart';
import 'package:counter/themecontroller.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Counterproviderui extends StatelessWidget {
  const Counterproviderui({super.key});

  @override
  Widget build(BuildContext context) {
    final fulldata = context.watch<countercontroller>();
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 0, 0, 0),
      body: Center(
        child: Container(
          width: 350,
          height: 500,
          decoration: BoxDecoration(
            color: const Color.fromARGB(255, 221, 173, 173),

            boxShadow: [
              BoxShadow(
                color: Color.fromARGB(255, 221, 173, 173),
                blurRadius: 42,
                offset: Offset(0, 0),
                blurStyle: BlurStyle.outer,
              ),
            ],
            borderRadius: BorderRadius.circular(10),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                fulldata.result.count.toString(),
                style: const TextStyle(fontSize: 80),
              ),

              const SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    onPressed: () {
                      context.read<countercontroller>().decrement();
                    },
                    icon: Icon(Icons.remove_circle_outline),
                    iconSize: 50,
                  ),

                  const SizedBox(width: 20),

                  IconButton(
                    onPressed: () {
                      context.read<countercontroller>().increment();
                    },
                    icon: const Icon(Icons.add_circle_outline),
                    iconSize: 50,
                  ),
                ],
              ),
              SizedBox(height: 10),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 0, 0, 0),
                ),
                onPressed: () {
                  context.read<countercontroller>().save();
                },
                child: Text(
                  "Save ",
                  style: TextStyle(
                    color: const Color.fromARGB(255, 255, 255, 255),
                  ),
                ),
              ),
              SizedBox(height: 5),
              Text(
                "Saved Count: ${fulldata.saved}",
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Switch(
                value: context.watch<Themecontroller>().dark,
                onChanged: (value) {
                  context.read<Themecontroller>().changetheme();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
