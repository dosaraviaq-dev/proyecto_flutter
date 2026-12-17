import 'package:aplicacion_upea/config/constants/enviroments.dart';
import 'package:aplicacion_upea/features/auth/domain/datasources/auth_datasource.dart';
import 'package:aplicacion_upea/features/auth/domain/entities/user_entity.dart';
import 'package:aplicacion_upea/features/auth/infrastructure/mappers/user_mapper.dart';
import 'package:dio/dio.dart';

class AuthDatasourceImpl extends AuthDatasource {
  final dio = Dio(BaseOptions(baseUrl: Enviroments.apiUrl));

  @override
  Future<User> login(String email, String password) async {
    try {

      final respuesta = await dio.post(
        '/auth/login',
        data: {'email': email, 'password': password},
      );
      
      final usuario = UserMapper.userJsonToEntity(respuesta.data);
      return usuario;

    } catch (e) {
      throw Exception();
    }
  }
}
