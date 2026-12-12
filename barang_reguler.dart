import 'barang_simpanan.dart';
import 'tarif_gudang.dart';

class BarangReguler extends BarangSimpanan with TarifGudang {
  String? _jenisrak;

  get getjenisrak {
    return _jenisrak;
  }

  set setjenisrak(inputrak) {
    _jenisrak = inputrak;
  }

  BarangReguler({
    super.koderesi,
    super.namabarang,
    super.tarifperhari,
    super.lamasimpan,
    String? jenisrak,
  }) {
    _jenisrak = jenisrak;
  }

  @override
  void cetakbarang() {
    var totalbiaya = hitungtotalgudang(tarifperhari ?? 0, lamasimpan ?? 0, 5, 0, false);
    print("Kode Resi : $koderesi || Barang : $namabarang [Dry Storage] || Tarif/Hari : $tarifperhari || Lama : $lamasimpan Hari || Rak : $getjenisrak || Estimasi Biaya (5 Palet) : $totalbiaya");
  }
}