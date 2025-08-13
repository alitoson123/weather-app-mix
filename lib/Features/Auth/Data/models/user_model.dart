import '../../Domain/Entities/user_entity.dart';

class UserModel extends UserEntity {
  UserModel(
      {required super.email,
      required super.phone,
      required super.id});

  factory UserModel.supabaseUser(user) => UserModel(
        email: user.email.toString(),
        phone: user.phone.toString(),
        id: user.id.toString(),
      );
}
