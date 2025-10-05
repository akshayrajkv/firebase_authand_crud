import 'package:fire_base_app/pages/home_screen.dart';
import 'package:fire_base_app/servises/firebase_auth.dart';
import 'package:flutter/material.dart';

class SignupPage extends StatefulWidget {
  SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final _formkey = GlobalKey<FormState>();
    final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passController = TextEditingController();
  final repassController = TextEditingController();
  bool obscuretext = true;
  void obscure() {
    setState(() {
      obscuretext = !obscuretext;
    });
  }

  @override
  Widget build(BuildContext context) {
        FirebaseAuthentication firebaseauth = FirebaseAuthentication();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Singup '),
        centerTitle: true,
      ),
      body: Form(
        key: _formkey,
        child: SingleChildScrollView(
          child: Column(
            children: [
              const Text('singn up'),
              const SizedBox(
                height: 40,
              ),
                 Container(
                padding: const EdgeInsets.all(20),
                child: TextFormField(
                  controller: nameController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter the username';
                    } else {
                      return null;
                    }
                  },
                  decoration: const InputDecoration(
                    hintText: 'Name',
                  ),
                ),
              ),
              const SizedBox(
                height: 20,
              ),
            
              Container(
                padding: const EdgeInsets.all(20),
                child: TextFormField(
                  controller: emailController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter the email';
                    } else {
                      return null;
                    }
                  },
                  decoration: const InputDecoration(
                    hintText: 'email',
                  ),
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              Container(
                padding: const EdgeInsets.all(20),
                child: TextFormField(
                  obscureText: obscuretext,
                    controller: passController,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter the password';
                      } else {
                        return null;
                      }
                    },
                    decoration: InputDecoration(
                      hintText: 'password',
                      suffixIcon: GestureDetector(
                        onTap: () {
                          obscure();
                        },
                        child: obscuretext
                            ? const Icon(Icons.lock)
                            : const Icon(Icons.remove_red_eye),
                      ),
                    )),
              ),
              const SizedBox(
                height: 20,
              ),
              Container(
                padding: const EdgeInsets.all(20),
                child: TextFormField(
                  obscureText: obscuretext,
                    controller: repassController,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please  Re Enter The Password';
                      } else {
                        return null;
                      }
                    },
                    decoration: InputDecoration(
                      hintText: 'password',
                      suffixIcon: GestureDetector(
                        onTap: () {
                          obscure();
                        },
                        child: obscuretext
                            ? const Icon(Icons.lock)
                            : const Icon(Icons.remove_red_eye),
                      ),
                    )),
              ),
              const SizedBox(
                height: 50,
              ),
              ElevatedButton(
                onPressed: () async{
                  _formkey.currentState!.validate();
            final register =   await firebaseauth. registeruser(emailController.text, passController.text,context ,nameController.text);
            if(register==null){
              Navigator.push(context,MaterialPageRoute(builder: (context) => HomeScreen(),));
            }
                },
                child:const Text('Signup'),
              ),
                const   SizedBox(
                    height: 30,
                  ),
                  GestureDetector(
                    onTap: ()async{
                      bool login =await firebaseauth.singInWithGoogle();
                      if(login==true){
                        Navigator.pushReplacement(context,MaterialPageRoute(builder: (context) =>HomeScreen(),));
                      }
                    },
                    child: Image.network('https://upload.wikimedia.org/wikipedia/commons/thumb/c/c1/Google_%22G%22_logo.svg/768px-Google_%22G%22_logo.svg.png',
                    height: 60,
                    width: 60,),
                  )
            ],
          ),
        ),
      ),
    );
  }
}
