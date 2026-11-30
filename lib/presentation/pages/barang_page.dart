import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controller/barang_contoller.dart';
import '../../model/Barang.dart';

class BarangPage extends StatelessWidget {
  BarangPage({super.key});

  final BarangContoller controller = Get.find<BarangContoller>();

  void _openFormDialog(BuildContext context, {Barang? item}) {
    final namaController = TextEditingController(text: item?.nama ?? '');
    final hargaController = TextEditingController(
      text: item != null ? item.harga.toString() : '',
    );
    final stokController = TextEditingController(
      text: item != null ? item.stok.toString() : '',
    );
    final formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(item == null ? 'Tambah Barang' : 'Update Barang'),
          content: Form(
            key: formKey,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextFormField(
                    controller: namaController,
                    decoration: const InputDecoration(labelText: 'Nama Barang'),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Nama barang wajib diisi';
                      }
                      return null;
                    },
                  ),
                  TextFormField(
                    controller: hargaController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: 'Harga'),
                    validator: (value) {
                      if (value == null || int.tryParse(value.trim()) == null) {
                        return 'Masukkan angka harga yang valid';
                      }
                      return null;
                    },
                  ),
                  TextFormField(
                    controller: stokController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: 'Stok'),
                    validator: (value) {
                      if (value == null || int.tryParse(value.trim()) == null) {
                        return 'Masukkan angka stok yang valid';
                      }
                      return null;
                    },
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: const Text('Batal'),
            ),
            ElevatedButton(
              onPressed: () async {
                if (!(formKey.currentState?.validate() ?? false)) return;

                final nama = namaController.text.trim();
                final harga = int.parse(hargaController.text.trim());
                final stok = int.parse(stokController.text.trim());

                if (item == null) {
                  await controller.addBarang(
                    Barang(nama: nama, harga: harga, stok: stok),
                  );
                } else {
                  await controller.updateBarang(
                    item.copyWith(nama: nama, harga: harga, stok: stok),
                  );
                }

                if (dialogContext.mounted) {
                  Navigator.of(dialogContext).pop();
                }
              },
              child: const Text('Simpan'),
            ),
          ],
        );
      },
    );
  }

  void _openDeleteDialog(BuildContext context, Barang item) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Hapus Barang'),
          content: Text('Hapus "${item.nama}" dari database?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: const Text('Batal'),
            ),
            ElevatedButton(
              onPressed: () async {
                if (item.id != null) {
                  await controller.deleteBarang(item.id!);
                }
                if (dialogContext.mounted) {
                  Navigator.of(dialogContext).pop();
                }
              },
              child: const Text('Hapus'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Barang Home'),
      ),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.all(12),
            child: Text(
              'Daftar Barang',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value && controller.barangList.isEmpty) {
                return const Center(child: CircularProgressIndicator());
              }
              if (controller.barangList.isEmpty) {
                return const Center(child: Text('Belum ada data'));
              }
              return ListView.builder(
                itemCount: controller.barangList.length,
                itemBuilder: (context, index) {
                  final item = controller.barangList[index];
                  return ListTile(
                    title: Text(item.nama),
                    subtitle: Text('Harga: ${item.harga} | Stok: ${item.stok}'),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          tooltip: 'Update',
                          icon: const Icon(Icons.edit),
                          onPressed: () => _openFormDialog(context, item: item),
                        ),
                        IconButton(
                          tooltip: 'Delete',
                          icon: const Icon(Icons.delete),
                          onPressed: () => _openDeleteDialog(context, item),
                        ),
                      ],
                    ),
                  );
                },
              );
            }),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _openFormDialog(context),
        child: const Icon(Icons.add),
      ),
    );
  }
}
