import 'package:flutter/material.dart';

class Problem3 extends StatefulWidget {
  const Problem3({super.key});

  @override
  State<Problem3> createState() => _Problem3State();
}

class _Problem3State extends State<Problem3> {
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("TextField")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              obscureText: true,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Enter your password",
                icon: Icon(Icons.person),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                print("Password: ${_controller.text}");
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("You typed: ${_controller.text}")),
                );
              },
              child: const Text("Show Value"),
            ),
         ],
        ),
      ),
    );
  }

}
