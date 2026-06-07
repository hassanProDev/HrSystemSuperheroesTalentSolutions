import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:meta/meta.dart';
import 'package:superheros/data/entity/unit_manger.dart';
import 'package:superheros/data/firebase_data/unit_manager_firebase.dart';
import 'package:superheros/data/firebase_data/user_auth.dart';
import 'package:superheros/data/model/unit_manager_model.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitial());
  UserAuth userAuth = UserAuth();
  UnitManagerFirebase unitManagerFirebase = UnitManagerFirebase();

  Future<void> login({
    required String emailAddress,
    required String password,
  }) async {
    try {
      emit(LoginLoading());
      await userAuth.login(emailAddress: emailAddress, password: password);
      final credential = FirebaseAuth.instance.currentUser;
      emit(
        LoginSuccess(
          route: credential!.photoURL!,
          mailActive: credential.emailVerified,
        ),
      );
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        print('No user found for that email.');
        emit(LoginFailure(error: 'No user found for that email.'));
      } else if (e.code == 'wrong-password') {
        print('Wrong password provided for that user.');
        emit(LoginFailure(error: 'Wrong password provided for that user.'));
      }
    }
  }

  Future<void> createUnitManagerAccount({
    required UnitManagerModel user,
    required String route,
  }) async {
    try {
      emit(SignUpLoading());
      await userAuth.createAccount(user: user, route: route);
      await unitManagerFirebase.addManager(user);
      emit(SignUpSuccess(message: "User created"));
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        print('The password provided is too weak.');
        emit(SignUpFailure(error: 'The password provided is too weak.'));
      } else if (e.code == 'email-already-in-use') {
        print('The account already exists for that email.');
        emit(
          SignUpFailure(error: 'The account already exists for that email.'),
        );
      }
    } catch (e) {
      print(e);
      emit(SignUpFailure(error: e.toString()));
    }
  }

  void resetPassword(String email) {
    try {
      emit(ResetPasswordLoading());

      FirebaseAuth.instance.sendPasswordResetEmail(email: email);
      emit(ResetPasswordSuccess(message: "password reset sent to your mail "));
    } on Exception catch (e) {
      emit(ResetPasswordFailure(error: e.toString()));
    }
  }
}
