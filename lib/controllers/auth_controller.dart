import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';

class AuthController extends GetxController{

  FirebaseAuth _auth = FirebaseAuth.instance;

  Rxn<User> firebaseUser = Rxn<User>();


  @override
  void onReady() {
    firebaseUser.bindStream(_auth.authStateChanges());
  }



  void signUp(String email,String password)async{

    try{
await _auth.createUserWithEmailAndPassword(email: email, password: password);
    }
    catch(e){
      Get.snackbar("SignUp Error", e.toString());
    }

  }

  void login(String email,String password)async{
    try{
     await _auth.signInWithEmailAndPassword(email: email, password: password);
    }catch(e){
      Get.snackbar("SignUp Error", e.toString());
    }
  }


  void logOut() async {
   await _auth.signOut();
  }


}