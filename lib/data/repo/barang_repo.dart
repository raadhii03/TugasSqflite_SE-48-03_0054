import '../../model/Barang.dart';
import '../dao/barang_dao.dart';

class BarangRepo {
  final BarangDao _dao;

  BarangRepo(this._dao);

  Future<List<Barang>> fetchAll() => _dao.getAllBarang();

  Future<int> insert(Barang barang) => _dao.insertBarang(barang);

  Future<int> update(Barang barang) => _dao.updateBarang(barang);

  Future<int> delete(int id) => _dao.deleteBarang(id);
}