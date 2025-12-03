import 'dart:io';
import 'package:path_provider/path_provider.dart';

Future<File> getUserFile() async {
  final dir = await getApplicationDocumentsDirectory();
  return File('${dir.path}/user_data.txt'); // ملف موحد
}

// حفظ البيانات كسطر واحد
Future<void> saveUserData(String username, String password) async {
  final file = await getUserFile();
  String content = 'username: $username , password: $password';
  await file.writeAsString(content);
}

// قراءة البيانات
Future<Map<String, String>?> readUserData() async {
  try {
    final file = await getUserFile();
    if (!await file.exists()) return null;

    final content = await file.readAsString();
    final parts = content.split(',');
    String username = parts[0].replaceFirst('username:', '').trim();
    String password = parts[1].replaceFirst('password:', '').trim();

    return {'username': username, 'password': password};
  } catch (e) {
    return null;
  }
}
