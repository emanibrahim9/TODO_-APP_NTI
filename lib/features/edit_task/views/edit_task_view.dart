import 'package:flutter/material.dart';

class EditTaskView extends StatelessWidget {
  const EditTaskView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Row(
              children: [
                Container(
                  width: double.infinity,
                  height: 20,
                  decoration: BoxDecoration(color: Colors.red),
                ),
                Container(
                  width: 20,
                  decoration: BoxDecoration(color: Colors.red),
                  child: Text("data"),
                ),
                Container(
                  width: double.infinity,
                  height: 20,
                  decoration: BoxDecoration(color: Colors.red),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
