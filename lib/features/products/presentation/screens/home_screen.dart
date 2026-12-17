import 'package:aplicacion_upea/config/theme/dark_mode_provider.dart';
import 'package:aplicacion_upea/features/infrastructure/service/local_auth_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, ref) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Inicio'),
        actions: [
          IconButton(
            tooltip: 'Cambiar modo',
            onPressed: () => ref.read(darkModeProvider.notifier).cambiarModo(),
            icon: Icon(
              Theme.of(context).brightness == Brightness.dark
                  ? Icons.light_mode
                  : Icons.dark_mode,
            ),
          ),
        ],
      ),
      body: Center(
        child: FilledButton.icon(
          onPressed: () => context.push('/persona'),
          label: const Text('Navegar a persona'),
          icon: const Icon(Icons.person),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final auth =await LocalAuthService().authenticate();
          if(auth){
            print('Accedio');
          }else{
            print('Error no es el dueño');
          }
        },
        child: const Icon(Icons.fingerprint),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
