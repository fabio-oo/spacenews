import 'package:firebase_auth/firebase_auth.dart';

class AuthService {

  static final auth =
      FirebaseAuth.instance;

////////////////////////////////////////////////
/// REGISTER
////////////////////////////////////////////////

  static Future<String?>
      register({

    required String email,

    required String password,

  }) async {

    try {

      await auth
          .createUserWithEmailAndPassword(

        email:
            email,

        password:
            password,
      );

      return null;

    } on FirebaseAuthException
    catch (e) {

      return e.message;

    } catch (e) {

      return e.toString();
    }
  }

////////////////////////////////////////////////
/// LOGIN
////////////////////////////////////////////////

  static Future<String?>
      login({

    required String email,

    required String password,

  }) async {

    try {

      await auth
          .signInWithEmailAndPassword(

        email:
            email,

        password:
            password,
      );

      return null;

    } on FirebaseAuthException
    catch (e) {

      return e.message;

    } catch (e) {

      return e.toString();
    }
  }

////////////////////////////////////////////////
/// LOGOUT
////////////////////////////////////////////////

  static Future logout()
  async {

    await auth.signOut();
  }

  static Future<String?>
reset(
String email,
)
async{

try{

await FirebaseAuth
.instance

.sendPasswordResetEmail(

email:
email,
);

return null;

}

on FirebaseAuthException
catch(e){

return e.message;

}
}

}