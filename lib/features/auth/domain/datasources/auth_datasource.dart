import 'package:aplicacion_upea/features/auth/domain/entities/user_entity.dart';

abstract class AuthDatasource {
  Future<User> login(String email, String password);
}
