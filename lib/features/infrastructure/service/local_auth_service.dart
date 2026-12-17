import 'package:local_auth/local_auth.dart';
import 'package:local_auth_android/local_auth_android.dart';

class LocalAuthService {
  final LocalAuthentication _auth = LocalAuthentication();

  // Ver si hay biometría disponible
  Future<bool> isBiometricAvailable() async {
    // Recursos de autenticación de alguna biométria
    // return await _auth.canCheckBiometrics;
    // Si el dispositivo soporta biometría
    return await _auth.isDeviceSupported();
    // Por verse
    // return await _auth.stopAuthentication();
    //
    // return await _auth.getAvailableBiometrics().then(
    //   (biometrics) => biometrics.isNotEmpty,
    // );
  }

  // ver si hay alguna biometría inscrita
  Future<void> isBiometricInscription() async {
    final List<BiometricType> availableBiometrics = await _auth
        .getAvailableBiometrics();

    if (availableBiometrics.isNotEmpty) {
      print('Biometría disponible: $availableBiometrics');
    }
    if (availableBiometrics.contains(BiometricType.strong) ||
        availableBiometrics.contains(BiometricType.face)) {
      // Specific types of biometrics are available.
      // Use checks like this with caution!
      print('Biometría fuerte o reconocimiento facial disponible.');
    }
  }

  // Para autenticar al usuario
  Future<bool> authenticate({
    String? localizedReason,
    bool? biometricOnly,
    bool? persistent,
    bool? sensitiveTransaction,
    String? signInTitle,
    String? cancelButtonText,
    String? signInHint,
  }) async {
    try {
      final bool didAuthenticate = await _auth.authenticate(
        localizedReason:
            localizedReason ?? 'Autentíquese para acceder a esta función',
        biometricOnly: biometricOnly ?? true,
        persistAcrossBackgrounding: persistent ?? false,
        sensitiveTransaction: sensitiveTransaction ?? true,
        authMessages: [
          AndroidAuthMessages(
            signInTitle: signInTitle ?? 'Verificación biométrica',
            cancelButton: cancelButtonText ?? 'Cancelar',
            signInHint:
                signInHint ?? 'Utilice su huella digital para autenticarse',
          ),
        ],
      );
      return didAuthenticate;
    } on LocalAuthException catch (e) {
      if (e.code == LocalAuthExceptionCode.noBiometricHardware) {
        print('No hay hardware biométrico disponible. $e');
        return false;
      } else if (e.code == LocalAuthExceptionCode.temporaryLockout ||
          e.code == LocalAuthExceptionCode.biometricLockout) {
        print('La biometría está bloqueada. $e');
        return false;
      } else {
        print('Error al usar la autenticación biométrica. $e');
        return false;
      }
    }
  }
}
