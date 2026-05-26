import 'package:hive/hive.dart';

class LocalStorage {
  static late Box _box;

  static const String question= 'question';
  static const answer = 'answer';

  static init() {
    _box = Hive.box('users');
  }

  static cachdata(String key, String value) {
    _box.put(key, value);
  }

  static getdata(String key) {
    return _box.get(key);
  }

  static void clearUserData(String question,String answer) {
    _box.delete(question);
    _box.delete(answer);
  }

}
