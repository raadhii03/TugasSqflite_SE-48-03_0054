import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'controller/barang_contoller.dart';
import 'data/dao/barang_dao.dart';
import 'data/db/db_helper.dart';
import 'data/repo/barang_repo.dart';
import 'presentation/pages/barang_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  final dbHelper = DbHelper();
  final barangDao = BarangDao(dbHelper);
  final barangRepo = BarangRepo(barangDao);
  Get.put<BarangContoller>(BarangContoller(barangRepo), permanent: true);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Barang SQLite GetX',
      debugShowCheckedModeBanner: false,
      home: BarangPage(),
    );
  }
}