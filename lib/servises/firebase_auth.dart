import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';

class FirebaseAuthentication {
  
Future<String?> registeruser(
    String email, String password, BuildContext context, String name) async {
  try {
    UserCredential cred =
        await FirebaseAuth.instance.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    await cred.user?.updateDisplayName(name);
    await cred.user?.reload();
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text('Registration success')));
    return null;
  } on FirebaseAuthException catch (e) {
    if (e.code == 'weak-password') {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Weak password')));
    }
    if (e.code == 'email-already-in-use') {
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Email is already in use')));
    }
    return e.message;
  } catch (e) {
    print(e);
    return e.toString();
  }
}

Future<String?> signin(
    {required String email, required String password}) async {
  try {
    
      await googleSingin.signOut();
    await FirebaseAuth.instance
        .signInWithEmailAndPassword(email: email, password: password);
        print('login succsus');
        print("Provider ID: ${FirebaseAuth.instance.currentUser?.providerData.first.providerId}");
    return null;
    
  } on FirebaseAuthException catch (e) {
    if (e.code == 'user-not-found') {
      return 'User note found';
    } else if (e.code == 'wrong-password') {
      return 'Your enteres wrong password';
    } else if (e.code == 'invalid-email') {
      return 'The email address is not valid';
    }
    return e.message;
  } catch (e) {
    print(e);
    return 'something went wrong';
  }
}


// google sign in

final auth =  FirebaseAuth.instance;
final googleSingin = GoogleSignIn();

Future<bool> singInWithGoogle ()async{
  try{
        final GoogleSignInAccount?googleSignInAccount =await googleSingin.signIn();

        if(googleSignInAccount ==null){
          return false;
        }
        // get authentication Tokens
        final GoogleSignInAuthentication googleSignInAuthentication =await googleSignInAccount.authentication;

        final AuthCredential authCredential = GoogleAuthProvider.credential(
          accessToken: googleSignInAuthentication.accessToken,
          idToken: googleSignInAuthentication.idToken,
        );

        await auth.signInWithCredential(authCredential);
        return true;



  }on FirebaseAuthException catch(e){
    print( e);
    return false;

  }
}
Future<String?> logout() async {
  await googleSingin.signOut(
  );
  await FirebaseAuth.instance.signOut();
  print('logout done');
  return null;
}

}


