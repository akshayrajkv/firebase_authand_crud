import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirebaseDatabase {
  final FirebaseAuth _auth = FirebaseAuth.instance;

// add task


  Future addTask({required String titile, required String discription}) async {
    try {
      final user = _auth.currentUser;
      if (user == null) return;
      final taskData = {
        'titile': titile,
        'discription': discription,
        'userid': user.uid
      };

      return await FirebaseFirestore.instance
          .collection('User')
          .doc(user.uid)
          .collection('Task')
          .add(taskData);
    } catch (e) {
      print("faild to add task :$e");
    }
  }

// get task using strem here


  Stream<QuerySnapshot> getTasks() {
    final user = _auth.currentUser;
    try {
      return FirebaseFirestore.instance
          .collection('User')
          .doc(user!.uid)
          .collection('Task')
          .snapshots();
    } catch (e) {
      print("faild to gettask $e");
      return Stream.empty();
    }
  }

// update task

  Future updateTask(String id, String titile, String discription) async {
    final user = _auth.currentUser;
    final taskData = {
      'titile': titile,
      'discription': discription,
      'userid': user!.uid
    };
    try {
      return await FirebaseFirestore.instance
          .collection('User')
          .doc(user!.uid)
          .collection('Task')
          .doc(id)
          .update(taskData);
    } catch (e) {
      print("faild to  update task:$e");
    }
  }

  // delete task

  Future deleteTask(String id) async {
    final user = _auth.currentUser;
    try {
      return await FirebaseFirestore.instance
          .collection('User')
          .doc(user!.uid)
          .collection('Task')
          .doc(id)
          .delete();
    } catch (e) {
      print('Faild to delete task :$e');
    }
  }
}
