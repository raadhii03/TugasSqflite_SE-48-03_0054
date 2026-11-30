class Barang {
  final int? id;
  final String nama;
  final int harga;
  final int stok;

  Barang({
    this.id,
    required this.nama,
    required this.harga,
    required this.stok,
  });

  factory Barang.fromMap(Map<String, dynamic> map) {
    return Barang(
      id: map['id'] as int?,
      nama: map['nama'] as String? ?? '',
      harga: (map['harga'] as num?)?.toInt() ?? 0,
      stok: (map['stok'] as num?)?.toInt() ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    final map = <String, dynamic>{
      'nama': nama,
      'harga': harga,
      'stok': stok,
    };
    if (id != null) {
      map['id'] = id;
    }
    return map;
  }

  Barang copyWith({
    int? id,
    String? nama,
    int? harga,
    int? stok,
  }) {
    return Barang(
      id: id ?? this.id,
      nama: nama ?? this.nama,
      harga: harga ?? this.harga,
      stok: stok ?? this.stok,
    );
  }
}
