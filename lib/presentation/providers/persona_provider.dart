import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'persona_provider.g.dart';

@riverpod
Map<String, dynamic> datosPersona(Ref ref){
  return {
    'nombre': 'Dennis Saravia',
    'correo': 'dennis@gmail.com',
    // 'telefono': 78858558
  };
}