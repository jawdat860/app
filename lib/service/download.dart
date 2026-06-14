//
//
//
// import 'dart:convert';
// import 'dart:io';
// import 'dart:typed_data';
//
// import 'package:encrypt/encrypt.dart' as encrypt;
// import 'package:flutter_secure_storage/flutter_secure_storage.dart';
// import 'package:path_provider/path_provider.dart';
//
// Future<Uint8List> readDecryptedPdf(String fileName) async {
//   final storage = FlutterSecureStorage();
//   final keyString = await storage.read(key: 'encryption_key');
//   if (keyString == null) throw Exception("Key not found");
//
//   final key = encrypt.Key.fromBase64(keyString);
//   final iv = encrypt.IV.fromLength(16);
//   final encrypter = encrypt.Encrypter(encrypt.AES(key));
//
//   final dir = await getApplicationDocumentsDirectory();
//   final filePath = '${dir.path}/$fileName.enc';
//   final encryptedBytes = await File(filePath).readAsBytes();
//
//   final decrypted = encrypter.decryptBytes(
//       encrypt.Encrypted(encryptedBytes), iv: iv);
//
//   return Uint8List.fromList(decrypted);
// }
//
//
// Future<void> saveEncryptedPdf(Uint8List pdfBytes, String fileName) async {
//   final storage = FlutterSecureStorage();
//   final keyString = await storage.read(key: 'encryption_key') ??
//       base64UrlEncode(encrypt.Key.fromLength(32).bytes);
//
//   await storage.write(key: 'encryption_key', value: keyString);
//
//   final key = encrypt.Key.fromBase64(keyString);
//   final iv = encrypt.IV.fromLength(16);
//   final encrypter = encrypt.Encrypter(encrypt.AES(key));
//
//   final encrypted = encrypter.encryptBytes(pdfBytes, iv: iv);
//
//   final dir = await getApplicationDocumentsDirectory();
//   final filePath = '${dir.path}/$fileName.enc';
//   final file = File(filePath);
//   await file.writeAsBytes(encrypted.bytes);
//
//   // // خزّن في Hive
//   // final box = Hive.box<LectureModel>('lectures');
//   // box.put(fileName, LectureModel(
//   //   lectureId: fileName,
//   //   title: 'محاضرة مشفرة',
//   //   course: 'برمجة',
//   //   faculty: 'معلوماتية',
//   //   downloaded: true,
//   //   localPath: filePath,
//   //   lastAccessed: DateTime.now(),
//   // ));
// }
import 'dart:typed_data';

import 'package:a2zlibrary/shared/components/components.dart';
import 'package:a2zlibrary/shared/network/local/cache_helper.dart';
import 'package:a2zlibrary/shared/network/remote/dio_helper.dart';
import 'package:encrypt/encrypt.dart' as encrypt;
import 'package:fluttertoast/fluttertoast.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:sqflite/sqflite.dart';
Future<String> downloadAndEncryptFileWithDio(String url, String fileName) async {
  try {
    final dio = Dio();
    final response = await dio.get<List<int>>(
     "https://new.step-alpha.com/a2z_backend/public/storage/"+ url,
      options: Options(responseType: ResponseType.bytes),
    );
print(response);
    if (response.statusCode != 200 || response.data == null) {
      showToast(message: 'فشل', state: ToastStates.ERROR);
      throw Exception("فشل تحميل الملف");
    }else{

      showToast(message: 'تم تحميل الملف ', state: ToastStates.SUCCESS);

    }

    final bytes = response.data!;
    final key = encrypt.Key.fromUtf8('my32lengthsupersecretnooneknows1');
    final iv = encrypt.IV.fromSecureRandom(16); // IV عشوائي
    final encrypter = encrypt.Encrypter(encrypt.AES(key));

    final encrypted = encrypter.encryptBytes(bytes, iv: iv);
    final timestamp = DateTime.now().millisecondsSinceEpoch;

    final dir = await getApplicationDocumentsDirectory();
    final path = '${dir.path}/$timestamp-$fileName-$url.aes';
    final file = File(path);

    // حفظ IV أولاً، ثم البيانات المشفرة
    final fullData = iv.bytes + encrypted.bytes;
    await file.writeAsBytes(fullData);

    return path;
  } catch (e) {
    throw Exception("خطأ أثناء التحميل أو التشفير: $e");
  }
}

Future<Uint8List> decryptFile(String encryptedFilePath) async {
  final file = File(encryptedFilePath);
  final fullData = await file.readAsBytes();

  // استخرج الـ IV من أول 16 بايت
  final iv = encrypt.IV(fullData.sublist(0, 16));
  final encryptedBytes = fullData.sublist(16);

  final key = encrypt.Key.fromUtf8('my32lengthsupersecretnooneknows1');
  final encrypter = encrypt.Encrypter(encrypt.AES(key));

  final decrypted = encrypter.decryptBytes(
    encrypt.Encrypted(encryptedBytes),
    iv: iv,
  );

  return Uint8List.fromList(decrypted);
}
Future<String> saveDecryptedPdfToTemp(String encryptedFilePath) async {
  final decryptedBytes = await decryptFile(encryptedFilePath);

  final tempDir = await getTemporaryDirectory();
  final tempPath = '${tempDir.path}/temp_decrypted.pdf';
  final tempFile = File(tempPath);

  await tempFile.writeAsBytes(decryptedBytes);

  return tempPath;
}

Future<bool> checkInternetConnection() async {
  var connectivityResult = await Connectivity().checkConnectivity();

  // تحقق من نوع الاتصال أولاً
  if (connectivityResult == ConnectivityResult.none) {
    return false;
  }

  // تحقق من توفر الإنترنت فعلياً
  bool hasInternet = await InternetConnectionChecker().hasConnection;
  return hasInternet;
}
String extractCodeFromPath(String path) {
  final regex = RegExp(r'-(.+)\.pdf');
  final match = regex.firstMatch(path);

  if (match != null) {
    return match.group(1)!;
  } else {
    return '';
  }
}
Future<void> performFullReset() async {
  try {

    final dbPath = await getDatabasesPath();
    final databaseFile = File('$dbPath/library.db'); // استبدل بالاسم الفعلي
    if (await databaseFile.exists()) {
      await deleteDatabase(databaseFile.path);
    }

    // 2. حذف الملفات المشفّرة
    final docDir = await getApplicationDocumentsDirectory();
    final files = Directory(docDir.path).listSync();
    for (var file in files) {
      if (file is File && file.path.endsWith('.aes')) {
        await file.delete();
      }
    }
    var token = await CacheHelper.getData(key: 'token') ?? "";
await DioHelper.postData(url: 'reset', data: {
  'token':token


}).then((value){
  print("222222222222222222");
print(value);
  print("222222222222222222");
  if(value.statusCode==200){
    showToast(message: "تم التهيئة بنجاح", state: ToastStates.SUCCESS );


  }
  else{


    showToast(message: "حدث خطأ اثناء التهيئة", state: ToastStates.ERROR );

  }


}).catchError((e){

  print("333333333");
print(e);
  showToast(message: "حدث خطأ اثناء التهيئة", state: ToastStates.ERROR );


});

    // 3. ممكن تضيف إعادة تشغيل أو إظهار رسالة نجاح
    print("تم الحذف الكامل بنجاح");

  } catch (e) {
    print("خطأ أثناء عملية إعادة الضبط: $e");
  }
}
