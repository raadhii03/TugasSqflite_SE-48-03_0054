import 'package:get/get.dart';
import 'presentation/controller/barang_contoller.dart';
import 'data/db/db_helper.dart';
import 'data/dao/barang_dao.dart';
import 'data/repo/barang_repo.dart';

class AppBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DbHelper>(() => DbHelper(), fenix: true);
    Get.lazyPut<BarangDao>(() => BarangDao(Get.find<DbHelper>()), fenix: true);
    Get.lazyPut<BarangRepo>(() => BarangRepo(Get.find<BarangDao>()), fenix: true);
    Get.lazyPut<BarangContoller>(() => BarangContoller(Get.find<BarangRepo>()), fenix: true);
  }
}