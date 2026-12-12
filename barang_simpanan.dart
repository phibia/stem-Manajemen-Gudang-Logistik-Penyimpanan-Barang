class BarangSimpanan {
  String? koderesi;
  String? namabarang;
  double? tarifperhari;
  int? lamasimpan;

  BarangSimpanan({
    this.koderesi,
    this.namabarang,
    this.tarifperhari,
    this.lamasimpan,
  });

  void cetakbarang() {
    print("Kode Resi : $koderesi || Barang : $namabarang || Tarif/Hari : $tarifperhari || Lama Simpan : $lamasimpan Hari");
  }
}