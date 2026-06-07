import 'package:firebase_auth/firebase_auth.dart';
import 'package:superheros/data/entity/unit_manger.dart';

class UserAuth{
  Future<void> login({required String emailAddress, required String password})async{
      final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
          email: emailAddress,
          password: password
      );
  }

  Future<void> createAccount({required UnitManger user,required String route})async{
    try {
      final credential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: user.mail,
        password: user.password,
      );
      final auth=FirebaseAuth.instance.currentUser;
      await auth?.sendEmailVerification();
      await auth?.updateDisplayName(user.name);
      await auth?.updatePhotoURL(route);
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        print('The password provided is too weak.');
      } else if (e.code == 'email-already-in-use') {
        print('The account already exists for that email.');
      }
    } catch (e) {
      print(e);
    }
  }

  void resetPassword(String email)async{
    await FirebaseAuth.instance.sendPasswordResetEmail(email: email);
  }
}