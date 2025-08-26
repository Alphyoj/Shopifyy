import 'package:hive_flutter/hive_flutter.dart';

class LocalStorage {
  static const cartBox = 'cart_box';
  static const settingsBox = 'settings_box';

  static Future<void> init() async {
    await Hive.openBox(cartBox);
    await Hive.openBox(settingsBox);
  }
}
