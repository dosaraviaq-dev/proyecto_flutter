import 'package:aplicacion_upea/features/auth/infrastructure/datasource/auth_datasource_impl.dart';
import 'package:material_ui/material_ui.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Placeholder(),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final user = await AuthDatasourceImpl().login('test1@google.com','Abc123');          
          print(
            """
            ${user.fullName}
            ${user.email}
            """
          );
        },
        child: const Icon(Icons.login_outlined),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}