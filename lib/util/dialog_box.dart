import 'package:app_manager/util/my_button.dart';
import 'package:flutter/material.dart';

class DialogBox extends StatelessWidget {
  final controller;
  VoidCallback onSave;
  VoidCallback onCancel;
  DialogBox({
    super.key,
    required this.controller,
    required this.onSave,
    required this.onCancel,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.yellow,
      content: Container(
        height: 120,
        child: Column(
          children: [
            // user input
            TextField(
              controller: controller,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Ajouter une nouvelle tâche",
              ),
            ),

            //btns save and cancel
            Row(
              spacing: 12,
              children: [
                //save btn
                MyButton(text: "Sauvegarder", onPressed: onSave),
                //cancel btn
                MyButton(text: "Annuler", onPressed: onCancel),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
