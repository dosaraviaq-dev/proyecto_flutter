import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'dark_mode_provider.g.dart';

@riverpod
class DarkModeNotifier extends _$DarkModeNotifier {
  @override
  bool build() => false;

  void cambiarModo() {
    state = !state;
  }
}
