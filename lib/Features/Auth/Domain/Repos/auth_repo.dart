import 'package:dartz/dartz.dart';
import 'package:e_commerce_app/Core/Errors/failure.dart';
import '../Entities/user_entity.dart';

abstract class AuthRepo {
  Future<Either<Failure, UserEntity>> signInWithEmailAndPassword({
    required String email,
    required String password,
  });

  Future<Either<Failure, UserEntity>> signup({
    required String email,
    required String password,
  });
  /*Future<Either<Failure, void>> forgetPassword({
    required String email,
  });*/
  Future<Either<Failure, UserEntity>> signInWithGoogle();
}
