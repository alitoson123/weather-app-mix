import 'package:dartz/dartz.dart';
import 'package:e_commerce_app/Core/Errors/failure.dart';
import 'package:e_commerce_app/Core/Services/firebase_auth_service/firebase_auth_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../Domain/Entities/user_entity.dart';
import '../../Domain/Repos/auth_repo.dart';
import '../models/user_model.dart';

class AuthRepoImpl extends AuthRepo {
  final Auth authObject;

  AuthRepoImpl({required this.authObject});
  @override
  Future<Either<Failure, UserEntity>> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      final user = await authObject.signInWithEmailAndPasswordAndIsLoginCheck(
        email: email,
        password: password,
      );
      return right(UserModel.supabaseUser(user));
    } catch (e) {
      final errorMessage = e.toString().replaceFirst('Exception: ', '');
      return left(Failure(errMessage: errorMessage));
    }
  }

  @override
  Future<Either<Failure, UserEntity>> signup({
    required String email,
    required String password,
  }) async {
    try {
      var user =
          await authObject.SignUpMethod(email: email, password: password);

      return right(UserModel.supabaseUser(user));
    } catch (e) {
      final errorMessage = e.toString().replaceFirst('Exception: ', '');
      return left(Failure(errMessage: errorMessage));
    }
  }

  @override
  Future<Either<Failure, UserEntity>> signInWithGoogle() async {
    try {
      final user = await authObject.signInWithGoogle();

      return right(UserModel.supabaseUser(user));
    } on FirebaseAuthException catch (e) {
      return left(Failure(errMessage: e.message.toString()));
    }
  }
}
