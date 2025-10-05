import 'package:fire_base_app/servises/firebase_database.dart';
import 'package:flutter/material.dart';

class EditShowdialoge extends StatelessWidget {
  final String id;
  final String titile;
  final String tasktitile;
  final String discription;

  const EditShowdialoge(
      {super.key,
      required this.id,
      required this.titile,
      required this.tasktitile,
      required this.discription});

  @override
  Widget build(BuildContext context) {
    final TextEditingController edittitilecontroller =
        TextEditingController(text: tasktitile);
    final TextEditingController editdiscriptionController =
        TextEditingController(text: discription);
    {
      return AlertDialog(
        title: Text(
          titile,
        ),
        content: SizedBox(
          height: 300,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('Titile'),
              TextField(
                controller: edittitilecontroller,
              ),
              const SizedBox(
                height: 30,
              ),
              const Text('Discription'),
              TextField(
                controller: editdiscriptionController,
              ),
              const SizedBox(
                height: 20,
              ),
              ElevatedButton(
                  onPressed: () async {
                    FirebaseDatabase firebaseDatabase = FirebaseDatabase();
                    await firebaseDatabase.updateTask(
                        id,
                        edittitilecontroller.text,
                        editdiscriptionController.text);
                    Navigator.pop(context);
                  },
                  child: const Text('edit Taks'))
            ],
          ),
        ),
      );
    }
  }
}
