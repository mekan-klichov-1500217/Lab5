import 'package:flutter/material.dart';

class Problem4 extends StatelessWidget {
  const Problem4({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Problem 4 – Advanced Layout',
      home: Scaffold(
        appBar: AppBar(title: const Text('Advanced Layout')),
        body: Center(
          //Uncomment the task to test
          
          //child: _task1(),
          //child: _task2(),
          //child: _task3(),
          child: _task4(),
        ),
      ),
    );
  }

  // Task 1 – Expanded red & green equally
  Widget _task1() {
    return Row(
      children: [
        Expanded(child: Container(height: 100, color: Colors.red)),
        Expanded(child: Container(height: 100, color: Colors.green)),
      ],
    );
  }

  // Task 2 – Flex ratio 1 : 2
  Widget _task2() {
    return Row(
      children: [
        Expanded(flex: 1, child: Container(height: 100, color: Colors.red)),
        Expanded(flex: 2, child: Container(height: 100, color: Colors.green)),
      ],
    );
  }

  // Task 3 – Column instead of Row
  Widget _task3() {
    return Column(
      children: [
        Expanded(flex: 1, child: Container(color: Colors.red)),
        Expanded(flex: 2, child: Container(color: Colors.green)),
      ],
    );
  }

  // Task 4 – Spacer pushes boxes apart
  Widget _task4() {
    return Row(
      children: [
        Container(width: 100, height: 100, color: Colors.red),
        const Spacer(),
        Container(width: 100, height: 100, color: Colors.green),
      ],
    );
  }
}
