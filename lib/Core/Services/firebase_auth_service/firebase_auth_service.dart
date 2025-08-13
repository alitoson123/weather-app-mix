import 'package:e_commerce_app/main.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

const webClientId =
    '1072987074708-hsmq41gtl8j9agcodbokjds90kn67nv8.apps.googleusercontent.com';
//const iosClientId =
//    '<iOS client ID that you registered on Google Cloud, for example my-ios.apps.googleusercontent.com';

class Auth {
  Future<User> signInWithEmailAndPasswordAndIsLoginCheck({
    required String email,
    required String password,

  }) async {
    try {
      final AuthResponse res = await supabase.auth.signInWithPassword(
        email: email,
        password: password,
      );
      //  final Session? session = res.session;
      final User? user = res.user;

      if (user == null) {
        throw Exception('User not found after sign in');
      }


      return user;
    } on AuthException catch (e) {
      throw Exception('Error: ${e.message}');
    } on Exception catch (k) {
      throw Exception('Unexpected error: $k');
    }
  }



  Future<User> SignUpMethod({
    required String email,
    required String password,
  }) async {
    try {
      final AuthResponse res = await supabase.auth.signUp(
        email: email,
        password: password,
      );
      //  final Session? session = res.session;
      final User? user = res.user;

      if (user == null) {
        throw Exception('User not found after sign up');
      }

      return user;
    } on AuthException catch (e) {
      throw Exception('Error: ${e.message}');
    } on Exception catch (k) {
      throw Exception('Unexpected error: $k');
    }
  }

  /*Future<void> ForgetPasswordMethod(String email) async {
    try {
      await Supabase.instance.client.auth.resetPasswordForEmail(
        email,
        redirectTo:
            'https://myapp.com/reset', 
      );
    } on AuthException catch (e) {
      throw Exception('Error: ${e.message}');
    } on Exception catch (e) {
      throw Exception('Unexpected error: $e');
    }
  }*/

  Future<User> signInWithGoogle() async {
    final GoogleSignIn googleSignIn = GoogleSignIn(
      serverClientId: webClientId,
    );
    final googleUser = await googleSignIn.signIn();
    final googleAuth = await googleUser!.authentication;
    final accessToken = googleAuth.accessToken;
    final idToken = googleAuth.idToken;
    if (accessToken == null) {
      throw 'No Access Token found.';
    }
    if (idToken == null) {
      throw 'No ID Token found.';
    }
    final response = await supabase.auth.signInWithIdToken(
      provider: OAuthProvider.google,
      idToken: idToken,
      accessToken: accessToken,
    );
    return response.user!;
  }
}
