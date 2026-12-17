import 'package:aplicacion_upea/features/products/presentation/providers/persona_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

class PersonaScreen extends ConsumerWidget {
  const PersonaScreen({super.key});

  @override
  Widget build(BuildContext context, ref) {
    final persona = ref.watch(datosPersonaProvider);
    print(persona);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sección Persona'),
      ),
      body: Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,      
        children: [
          Text('Nombre: ${persona['nombre']}', style: TextStyle(fontSize: 20)),
          Text('Correo: ${persona['correo']}', style: TextStyle(fontSize: 20)),
        ],
      ),
    ),);
  }
}