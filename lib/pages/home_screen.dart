import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fire_base_app/pages/login_page.dart';
import 'package:fire_base_app/servises/firebase_auth.dart';
import 'package:fire_base_app/servises/firebase_database.dart';
import 'package:fire_base_app/widgets/edit_showdialoge.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  TextEditingController titileController = TextEditingController();
  TextEditingController discriptionController = TextEditingController();

  Stream? taskStream;

  getLoadon() async {
    taskStream = await FirebaseDatabase().getTasks();

    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    getLoadon();
  }


  

  Widget allTaks() {
    return StreamBuilder(
      stream: taskStream,
      builder: (context, AsyncSnapshot snapshot) {
        return snapshot.hasData
            ? ListView.builder(
                itemCount: snapshot.data.docs.length,
                itemBuilder: (context, index) {
                  DocumentSnapshot ds = snapshot.data.docs[index];
                  return Container(
                    padding: EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.5), // shadow color
                          spreadRadius: 1, // how wide the shadow spreads
                          blurRadius: 0, // softening
                          offset:
                              Offset(0, 3), // changes position of shadow (x, y)
                        ),
                      ],
                    ),
                    margin: EdgeInsets.all(20),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Column(
                              children: [
                                Row(
                                  children: [
                                    Text('Titile:'),
                                    Text("${ds['titile']}"),
                                  ],
                                ),
                                Row(
                                  children: [
                                    Text('Discription :'),
                                    Text("${ds['discription']}"),
                                  ],
                                )
                              ],
                            ),
                            Spacer(),
                            InkWell(
                              child: Icon(Icons.edit),
                              onTap: () {
                                showDialog(
                                  context: context,
                                  builder: (context) {
                                    return EditShowdialoge(
                                        id: ds.id,
                                        titile: 'edit',
                                        tasktitile: ds['titile'],
                                        discription: ds['discription']);
                                  },
                                );
                              },
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            InkWell(
                                onTap: () {
                                  FirebaseDatabase().deleteTask(ds.id);
                                },
                                child: Icon(Icons.delete))
                          ],
                        )
                      ],
                    ),
                  );
                },
              )
            : Container(
                height: double.infinity,
                child: Center(
                  child: Text('No Tasks found'),
                ),
              );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    FirebaseAuthentication firebaseauth = FirebaseAuthentication();
    final User? user = FirebaseAuth.instance.currentUser;
    print(user?.displayName);
    final String name = user?.displayName ?? user?.email ?? 'user';
    return Scaffold(
      appBar: AppBar(
        title: Text('Hi $name'),
        centerTitle: true,
        actions: [
          GestureDetector(
              onTap: () async {
                final logoutt = await firebaseauth.logout();
                if (logoutt == null) {
                  Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => LoginPage(),
                      ));
                }
              },
              child: const Padding(
                padding: EdgeInsets.only(right: 30),
                child: Icon(Icons.logout),
              )),
        ],
      ),
      body: Expanded(child: allTaks()),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          addTaskdialoge(
            context: context,
            titile: 'Add Task',
            addtitileController: titileController,
            adddiscriptionController: discriptionController,
            ontap: () {
              final FirebaseAuth _auth = FirebaseAuth.instance;
              final user = _auth.currentUser;
              if (user == null) return;

              FirebaseDatabase firebaseDatabase = FirebaseDatabase();
              firebaseDatabase.addTask(
                  titile: titileController.text,
                  discription: discriptionController.text);
              Navigator.pop(context);
              titileController.clear();
              discriptionController.clear();
            },
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  void addTaskdialoge(
      {required BuildContext context,
      required String titile,
      required VoidCallback ontap,
      required TextEditingController addtitileController,
      required TextEditingController adddiscriptionController}) {
    showDialog(
      context: context,
      builder: (context) {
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
                  controller: addtitileController,
                ),
                const SizedBox(
                  height: 30,
                ),
                const Text('Discription'),
                TextField(
                  controller: adddiscriptionController,
                ),
                const SizedBox(
                  height: 20,
                ),
                ElevatedButton(onPressed: ontap, child: const Text('Add Taks'))
              ],
            ),
          ),
        );
      },
    );
  }
}
