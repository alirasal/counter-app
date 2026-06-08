import 'package:flutter/material.dart';

// class CounterScreen extends StatefulWidget {
//   const CounterScreen({super.key});

//   @override
//   State<CounterScreen> createState() => _CounterState();
// }
// class _CounterScreenState extends State<CounterScreen> {
//   int count = 0;

//   void increment() {
//     setState(() {
//       count++;
//     });
//   }

//   void decrement() {
//     setState(() {
//       count--;
//     });
//   }

// class _CounterState extends State<CounterScreen> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Center(
//         child: Container(
//           decoration: BoxDecoration(
//             color: const Color.fromARGB(255, 255, 255, 255),
//             border: Border.all(color: Colors.white),
//             borderRadius: BorderRadius.circular(1),
//           ),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Text("0", style: TextStyle(fontSize: 80)),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   IconButton(
//                     onPressed: () {},
//                     icon: Icon(Icons.remove_circle_outline_outlined),
//                     iconSize: 50,
//                   ),
//                   IconButton(
//                     onPressed: () {},
//                     icon: Icon(Icons.add_circle_outline),
//                     iconSize: 50,
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

class CounterScreen extends StatefulWidget {
  const CounterScreen({super.key});

  @override
  State<CounterScreen> createState() => _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {
  int count = 0;
  int saved = 0;

  void increment() {
    setState(() {
      count++;
    });
  }

  void decrement() {
    setState(() {
      if (count > 0) {
        count--;
      }
    });
  }

  void save() {
    setState(() {
      saved = count;
      count = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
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
              Text("$count", style: const TextStyle(fontSize: 80)),

              const SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    onPressed: decrement,
                    icon: Icon(Icons.remove_circle_outline),
                    iconSize: 50,
                  ),

                  const SizedBox(width: 20),

                  IconButton(
                    onPressed: increment,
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
                onPressed: save,
                child: Text(
                  "Save",
                  style: TextStyle(
                    color: const Color.fromARGB(255, 255, 255, 255),
                  ),
                ),
              ),
              SizedBox(height: 5),
              Text(
                "Saved Count: $saved",
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
