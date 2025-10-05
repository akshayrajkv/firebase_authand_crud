import 'package:fire_base_app/pages/home_screen.dart';
import 'package:fire_base_app/pages/signup_page.dart';
import 'package:fire_base_app/servises/firebase_auth.dart';
import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  TextEditingController emailController = TextEditingController();

  TextEditingController passwordcontroller = TextEditingController();

  final _formkey = GlobalKey<FormState>();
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
        title: const Text('Login screen'),
        centerTitle: true,
      ),
      body: Center(
        child: Form(
          key: _formkey,
          child: SingleChildScrollView(
            child: Column(
              children: [
                const Text('Login'),
                const SizedBox(
                  height: 30,
                ),
                Container(
                  padding: const EdgeInsets.all(20),
                  child: TextFormField(
                    controller: emailController,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'please enter email';
                      } else {
                        return null;
                      }
                    },
                    decoration: const InputDecoration(labelText: 'email'),
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
                Container(
                    padding: const EdgeInsets.all(20),
                    child: TextFormField(
                      obscureText: obscuretext,
                      controller: passwordcontroller,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'please enter Password';
                        } else {
                          return null;
                        }
                      },
                      decoration: InputDecoration(
                        labelText: 'Password',
                        suffixIcon: GestureDetector(
                          onTap: () {
                            obscure();
                          },
                          child: obscuretext
                              ? const Icon(
                                  Icons.no_encryption_gmailerrorred_outlined)
                              : const Icon(Icons.remove_red_eye),
                        ),
                      ),
                    )),
                const SizedBox(
                  height: 60,
                ),
                ElevatedButton(
                    onPressed: () async {
                      if (_formkey.currentState!.validate()) {
                        final singin = await firebaseauth. signin(
                            email: emailController.text,
                            password: passwordcontroller.text);
                          
                        if (singin == null) {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>const HomeScreen(),
                                
                              ));
                              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Login Succsus')));
                        } else {
                    
                          ScaffoldMessenger.of(context)
                              .showSnackBar(SnackBar(content: Text(singin)));
                        }
                      }
                      
                    },
                    child: const Text('Login'),
                    ),
                const SizedBox(
                  height: 50,
                ),
                GestureDetector(
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => SignupPage(),
                          ));
                    },
                    child: const Text(
                      ' sing up',
                      style: TextStyle(color: Colors.green),
                    )),
                  const   SizedBox(
                      height: 30,
                    ),
                  InkWell(
                    onTap: ()async{
                      
                 bool login =   await  firebaseauth.singInWithGoogle();
                 if(login==true){
                  Navigator.pushReplacement(context,MaterialPageRoute(builder: (context) =>const HomeScreen(),));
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
      ),
    );
  }
}
