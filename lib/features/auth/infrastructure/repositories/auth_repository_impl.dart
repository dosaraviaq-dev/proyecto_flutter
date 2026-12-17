import 'package:aplicacion_upea/features/auth/domain/datasources/auth_datasource.dart';
import 'package:aplicacion_upea/features/auth/domain/entities/user_entity.dart';
import 'package:aplicacion_upea/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl extends AuthRepository {
  final AuthDatasource datasource;

  AuthRepositoryImpl({required this.datasource});

  @override
  Future<User> login(String email, String password) {
    return datasource.login(email, password);
  }
}
