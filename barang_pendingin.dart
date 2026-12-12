import 'barang_simpanan.dart';
import 'tarif_gudang.dart';

class BarangPendingin extends BarangSimpanan with TarifGudang {
  int? _suhucelcius;

  get getsuhucelcius {
    return _suhucelcius;
  }

  set setsuhucelcius(inputsuhu) {
    _suhucelcius = inputsuhu;
  }

  BarangPendingin({
    super.koderesi,
    super.namabarang,
    super.tarifperhari,
    super.lamasimpan,
    int? suhucelcius,
  }) {
    _suhucelcius = suhucelcius;
  }

  @override
  void cetakbarang() {
    var totalbiaya = hitungtotalgudang(tarifperhari ?? 0, lamasimpan ?? 0, 5, 0, true);
    print("Kode Resi : $koderesi || Barang : $namabarang [Cold Storage] || Tarif/Hari : $tarifperhari || Lama : $lamasimpan Hari || Suhu : $getsuhucelcius C || Estimasi Biaya (5 Palet) : $totalbiaya");
  }
}