import 'package:get/get.dart';
import '../../data/repo/barang_repo.dart';
import '../../model/Barang.dart';

class BarangContoller extends GetxController {
  final BarangRepo _repo;

  BarangContoller(this._repo);

  final RxList<Barang> barangList = <Barang>[].obs;
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadBarang();
  }

  Future<void> loadBarang() async {
    try {
      isLoading.value = true;
      final items = await _repo.fetchAll();
      barangList.assignAll(items);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> addBarang(Barang barang) async {
    await _repo.insert(barang);
    await loadBarang();
  }

  Future<void> updateBarang(Barang barang) async {
    await _repo.update(barang);
    await loadBarang();
  }

  Future<void> deleteBarang(int id) async {
    await _repo.delete(id);
    await loadBarang();
  }
}