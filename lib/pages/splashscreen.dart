import 'package:fire_base_app/pages/home_screen.dart';
import 'package:fire_base_app/pages/login_page.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class Splashscreen extends StatefulWidget {
  const Splashscreen({super.key});

  @override
  State<Splashscreen> createState() => _SplashscreenState();
}

class _SplashscreenState extends State<Splashscreen> {
  @override
  void initState() {
    super.initState();
  _checklogin();

  }

  void _checklogin()async{
    await Future.delayed(const Duration(seconds: 2));
    final user =FirebaseAuth.instance.currentUser;
    if(!mounted)return;
    if(user!=null){
      Navigator.pushReplacement(context,MaterialPageRoute(builder: (context) =>const HomeScreen(),));
    }else{
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) =>const LoginPage(),));
    }
  }
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text('FireBase'),
      ),
    );
  }
}