import 'dart:io';

import 'barang_simpanan.dart';
import 'barang_reguler.dart';
import 'barang_pendingin.dart';

void main(){
  List<BarangSimpanan> daftargudangA = [];
  List<BarangSimpanan> daftargudangB = [];
  List<BarangSimpanan> daftargudangC = [];
  List<BarangSimpanan> daftargudangD = [];
  var pin = 2026;
  var sistemjalan = false;

  void menukeluar_selesai(){
    exit(0);
  }

  void menuutama(){
    print("=========================================");
    print("   NUSANTARA COLD & DRY STORAGE SYSTEM   ");
    print("=========================================");
    print("1. Input Penyimpanan Barang Baru");
    print("2. Lihat Stok & Audit Pendapatan Gudang");
    print("3. Kalkulator Simulasi Biaya & Denda Gudang");
    print("4. Pengambilan / Keluarkan Barang");
    print("5. Keluar");
    print("=========================================");
    stdout.write("Pilih Opsi Menu Di Atas (1/2/3/4/5) = ");
    int pilihopsi = int.parse(stdin.readLineSync()!);

    switch(pilihopsi){
      case 1 :
        print("=========================================");
        print("     MENU INPUT PENYIMPANAN BARANG       ");
        print("=========================================");
        print("1. Simpan di Gudang A");
        print("2. Simpan di Gudang B");
        print("3. Simpan di Gudang C");
        print("4. Simpan di Gudang D");
        print("=========================================");
        stdout.write("Pilih Gudang (A/B/C/D) = ");
        var pilihgudang = stdin.readLineSync()?.toUpperCase();

        if(pilihgudang == 'A' || pilihgudang == 'B' || pilihgudang == 'C' || pilihgudang == 'D'){
          print("Opsi Berhasil Masuk");
        }else{
          print("Masukkan Ulang Opsi Gudang!!");
        }

        switch(pilihgudang){
          case 'A' :
            print("Masukkan Kode Resi Barang = ");
            var masukresi = stdin.readLineSync();

            print("Masukkan Nama Barang = ");
            var masuknama = stdin.readLineSync();

            print("Masukkan Tarif Simpan Per Hari = ");
            var masuktarif = double.parse(stdin.readLineSync()!);

            print("Masukkan Lama Simpan (Hari) = ");
            var masukhari = int.parse(stdin.readLineSync()!);

            print("Jenis Ruang (1. Dry Storage / 2. Cold Storage) = ");
            var jenisruang = int.parse(stdin.readLineSync()!);

            if(jenisruang == 1){
              print("Masukkan Kode Rak Penyimpanan = ");
              var inputRak = stdin.readLineSync();
              daftargudangA.add(BarangReguler(koderesi: masukresi, namabarang: masuknama,
              tarifperhari: masuktarif, lamasimpan: masukhari, jenisrak: inputRak));
            }else{
              print("Masukkan Target Suhu Ruang (Celcius) = ");
              var inputSuhu = int.parse(stdin.readLineSync()!);
              daftargudangA.add(BarangPendingin(koderesi: masukresi, namabarang: masuknama,
              tarifperhari: masuktarif, lamasimpan: masukhari, suhucelcius: inputSuhu));
            }

            print("Anda Sudah Memasukkan Data Barang di Gudang A");
            break;

          case 'B' :
            print("Masukkan Kode Resi Barang = ");
            var masukresi = stdin.readLineSync();

            print("Masukkan Nama Barang = ");
            var masuknama = stdin.readLineSync();

            print("Masukkan Tarif Simpan Per Hari = ");
            var masuktarif = double.parse(stdin.readLineSync()!);

            print("Masukkan Lama Simpan (Hari) = ");
            var masukhari = int.parse(stdin.readLineSync()!);

            print("Jenis Ruang (1. Dry Storage / 2. Cold Storage) = ");
            var jenisruang = int.parse(stdin.readLineSync()!);

            if(jenisruang == 1){
              print("Masukkan Kode Rak Penyimpanan = ");
              var inputRak = stdin.readLineSync();
              daftargudangB.add(BarangReguler(koderesi: masukresi, namabarang: masuknama,
              tarifperhari: masuktarif, lamasimpan: masukhari, jenisrak: inputRak));
            }else{
              print("Masukkan Target Suhu Ruang (Celcius) = ");
              var inputSuhu = int.parse(stdin.readLineSync()!);
              daftargudangB.add(BarangPendingin(koderesi: masukresi, namabarang: masuknama,
              tarifperhari: masuktarif, lamasimpan: masukhari, suhucelcius: inputSuhu));
            }

            print("Anda Sudah Memasukkan Data Barang di Gudang B");
            break;

          case 'C' :
            print("Masukkan Kode Resi Barang = ");
            var masukresi = stdin.readLineSync();

            print("Masukkan Nama Barang = ");
            var masuknama = stdin.readLineSync();

            print("Masukkan Tarif Simpan Per Hari = ");
            var masuktarif = double.parse(stdin.readLineSync()!);

            print("Masukkan Lama Simpan (Hari) = ");
            var masukhari = int.parse(stdin.readLineSync()!);

            print("Jenis Ruang (1. Dry Storage / 2. Cold Storage) = ");
            var jenisruang = int.parse(stdin.readLineSync()!);

            if(jenisruang == 1){
              print("Masukkan Kode Rak Penyimpanan = ");
              var inputRak = stdin.readLineSync();
              daftargudangC.add(BarangReguler(koderesi: masukresi, namabarang: masuknama,
              tarifperhari: masuktarif, lamasimpan: masukhari, jenisrak: inputRak));
            }else{
              print("Masukkan Target Suhu Ruang (Celcius) = ");
              var inputSuhu = int.parse(stdin.readLineSync()!);
              daftargudangC.add(BarangPendingin(koderesi: masukresi, namabarang: masuknama,
              tarifperhari: masuktarif, lamasimpan: masukhari, suhucelcius: inputSuhu));
            }

            print("Anda Sudah Memasukkan Data Barang di Gudang C");
            break;

          case 'D' :
            print("Masukkan Kode Resi Barang = ");
            var masukresi = stdin.readLineSync();

            print("Masukkan Nama Barang = ");
            var masuknama = stdin.readLineSync();

            print("Masukkan Tarif Simpan Per Hari = ");
            var masuktarif = double.parse(stdin.readLineSync()!);

            print("Masukkan Lama Simpan (Hari) = ");
            var masukhari = int.parse(stdin.readLineSync()!);

            print("Jenis Ruang (1. Dry Storage / 2. Cold Storage) = ");
            var jenisruang = int.parse(stdin.readLineSync()!);

            if(jenisruang == 1){
              print("Masukkan Kode Rak Penyimpanan = ");
              var inputRak = stdin.readLineSync();
              daftargudangD.add(BarangReguler(koderesi: masukresi, namabarang: masuknama,
              tarifperhari: masuktarif, lamasimpan: masukhari, jenisrak: inputRak));
            }else{
              print("Masukkan Target Suhu Ruang (Celcius) = ");
              var inputSuhu = int.parse(stdin.readLineSync()!);
              daftargudangD.add(BarangPendingin(koderesi: masukresi, namabarang: masuknama,
              tarifperhari: masuktarif, lamasimpan: masukhari, suhucelcius: inputSuhu));
            }

            print("Anda Sudah Memasukkan Data Barang di Gudang D");
            break;
        }
        break;

      case 2:
        print("=========================================");
        print("    AUDIT STOK & PENDAPATAN GUDANG       ");
        print("=========================================");
        print("1. Gudang A");
        print("2. Gudang B");
        print("3. Gudang C");
        print("4. Gudang D");
        print("Cek Gudang yang Ingin Diaudit");
        print("=========================================");
        stdout.write("Pilih Gudang (A/B/C/D) = ");
        var gudangaudit = stdin.readLineSync()!.toUpperCase();

        if(gudangaudit == 'A' || gudangaudit == 'B' || gudangaudit == 'C' || gudangaudit == 'D'){
          print("Opsi Berhasil Masuk");
        }else{
          print("Masukkan Ulang Opsi Gudang!!");
        }

        switch(gudangaudit){
          case 'A':
            print("=========================================");
            print("         DAFTAR BARANG GUDANG-A          ");
            print("=========================================");

            if(daftargudangA.isEmpty){
              print("Data Barang di Gudang A Belum Tersimpan!!!");
            }else{
              var totalpendapatan = 0.0;
              for(int i = 0; i < daftargudangA.length; i++){
                stdout.write("${i + 1}. ");
                daftargudangA[i].cetakbarang();
                totalpendapatan = totalpendapatan + ((daftargudangA[i].tarifperhari ?? 0) * (daftargudangA[i].lamasimpan ?? 0));
              }
              print("Total Omzet Dasar Gudang A = $totalpendapatan");
            }
            print("=========================================");
            break;

          case 'B':
            print("=========================================");
            print("         DAFTAR BARANG GUDANG-B          ");
            print("=========================================");

            if(daftargudangB.isEmpty){
              print("Data Barang di Gudang B Belum Tersimpan!!!");
            }else{
              var totalpendapatan = 0.0;
              for(int i = 0; i < daftargudangB.length; i++){
                stdout.write("${i + 1}. ");
                daftargudangB[i].cetakbarang();
                totalpendapatan = totalpendapatan + ((daftargudangB[i].tarifperhari ?? 0) * (daftargudangB[i].lamasimpan ?? 0));
              }
              print("Total Omzet Dasar Gudang B = $totalpendapatan");
            }
            print("=========================================");
            break;

          case 'C':
            print("=========================================");
            print("         DAFTAR BARANG GUDANG-C          ");
            print("=========================================");

            if(daftargudangC.isEmpty){
              print("Data Barang di Gudang C Belum Tersimpan!!!");
            }else{
              var totalpendapatan = 0.0;
              for(int i = 0; i < daftargudangC.length; i++){
                stdout.write("${i + 1}. ");
                daftargudangC[i].cetakbarang();
                totalpendapatan = totalpendapatan + ((daftargudangC[i].tarifperhari ?? 0) * (daftargudangC[i].lamasimpan ?? 0));
              }
              print("Total Omzet Dasar Gudang C = $totalpendapatan");
            }
            print("=========================================");
            break;

          case 'D':
            print("=========================================");
            print("         DAFTAR BARANG GUDANG-D          ");
            print("=========================================");

            if(daftargudangD.isEmpty){
              print("Data Barang di Gudang D Belum Tersimpan!!!");
            }else{
              var totalpendapatan = 0.0;
              for(int i = 0; i < daftargudangD.length; i++){
                stdout.write("${i + 1}. ");
                daftargudangD[i].cetakbarang();
                totalpendapatan = totalpendapatan + ((daftargudangD[i].tarifperhari ?? 0) * (daftargudangD[i].lamasimpan ?? 0));
              }
              print("Total Omzet Dasar Gudang D = $totalpendapatan");
            }
            print("=========================================");
            break;
        }
        break;

      case 3:
        print("=========================================");
        print("  KALKULATOR SIMULASI BIAYA & DENDA      ");
        print("=========================================");
        print("1. Ruang Dry Storage (Reguler)");
        print("2. Ruang Cold Storage (Pendingin)");
        print("=========================================");
        stdout.write("Pilih Tipe Gudang (1/2) = ");
        var pilihruang = int.parse(stdin.readLineSync()!);

        print("Masukkan Tarif Simpan Per Hari = ");
        var masuktarif = double.parse(stdin.readLineSync()!);

        print("Masukkan Lama Simpan (Hari) = ");
        var masukhari = int.parse(stdin.readLineSync()!);

        print("Masukkan Jumlah Palet Barang = ");
        var masukpalet = int.parse(stdin.readLineSync()!);

        print("Masukkan Hari Keterlambatan Ambil = ");
        var masuktelat = int.parse(stdin.readLineSync()!);

        if(pilihruang == 1){
          var reguler = BarangReguler();
          var totalbayar = reguler.hitungtotalgudang(masuktarif, masukhari, masukpalet, masuktelat, false);
          print("Total Biaya Dry Storage = $totalbayar");
        }else{
          var pendingin = BarangPendingin();
          var totalbayar = pendingin.hitungtotalgudang(masuktarif, masukhari, masukpalet, masuktelat, true);
          print("Total Biaya Cold Storage = $totalbayar");
        }
        print("=========================================");
        break;

      case 4:
        print("=========================================");
        print("    MENU PENGAMBILAN / KELUAR BARANG     ");
        print("=========================================");
        print("1. Gudang A");
        print("2. Gudang B");
        print("3. Gudang C");
        print("4. Gudang D");
        print("=========================================");
        stdout.write("Pilih Gudang (A/B/C/D) = ");
        var gudanghapus = stdin.readLineSync()!.toUpperCase();

        if(gudanghapus == 'A' || gudanghapus == 'B' || gudanghapus == 'C' || gudanghapus == 'D'){
          print("Opsi Berhasil Masuk");
        }else{
          print("Masukkan Ulang Opsi Gudang!!");
        }

        switch(gudanghapus){
          case 'A':
            if(daftargudangA.isEmpty){
              print("Data Barang di Gudang A Masih Kosong!!!");
            }else{
              for(int i = 0; i < daftargudangA.length; i++){
                stdout.write("${i + 1}. ");
                daftargudangA[i].cetakbarang();
              }
              stdout.write("Masukkan Kode Resi Barang yang Diambil = ");
              var resihapus = stdin.readLineSync();

              bool ada = daftargudangA.any((element) => element.koderesi == resihapus);
              if(ada){
                daftargudangA.removeWhere((element) => element.koderesi == resihapus);
                print("Barang Berhasil Dikeluarkan dari Gudang A!");
              }else{
                print("Kode Resi Tidak Ditemukan!");
              }
            }
            break;

          case 'B':
            if(daftargudangB.isEmpty){
              print("Data Barang di Gudang B Masih Kosong!!!");
            }else{
              for(int i = 0; i < daftargudangB.length; i++){
                stdout.write("${i + 1}. ");
                daftargudangB[i].cetakbarang();
              }
              stdout.write("Masukkan Kode Resi Barang yang Diambil = ");
              var resihapus = stdin.readLineSync();

              bool ada = daftargudangB.any((element) => element.koderesi == resihapus);
              if(ada){
                daftargudangB.removeWhere((element) => element.koderesi == resihapus);
                print("Barang Berhasil Dikeluarkan dari Gudang B!");
              }else{
                print("Kode Resi Tidak Ditemukan!");
              }
            }
            break;

          case 'C':
            if(daftargudangC.isEmpty){
              print("Data Barang di Gudang C Masih Kosong!!!");
            }else{
              for(int i = 0; i < daftargudangC.length; i++){
                stdout.write("${i + 1}. ");
                daftargudangC[i].cetakbarang();
              }
              stdout.write("Masukkan Kode Resi Barang yang Diambil = ");
              var resihapus = stdin.readLineSync();

              bool ada = daftargudangC.any((element) => element.koderesi == resihapus);
              if(ada){
                daftargudangC.removeWhere((element) => element.koderesi == resihapus);
                print("Barang Berhasil Dikeluarkan dari Gudang C!");
              }else{
                print("Kode Resi Tidak Ditemukan!");
              }
            }
            break;

          case 'D':
            if(daftargudangD.isEmpty){
              print("Data Barang di Gudang D Masih Kosong!!!");
            }else{
              for(int i = 0; i < daftargudangD.length; i++){
                stdout.write("${i + 1}. ");
                daftargudangD[i].cetakbarang();
              }
              stdout.write("Masukkan Kode Resi Barang yang Diambil = ");
              var resihapus = stdin.readLineSync();

              bool ada = daftargudangD.any((element) => element.koderesi == resihapus);
              if(ada){
                daftargudangD.removeWhere((element) => element.koderesi == resihapus);
                print("Barang Berhasil Dikeluarkan dari Gudang D!");
              }else{
                print("Kode Resi Tidak Ditemukan!");
              }
            }
            break;
        }
        break;

      case 5:
        menukeluar_selesai();
        break;
    }
  }

  void menumasukpin(){
    print("=============================");
    print("        MASUK PIN ANDA       ");
    print("=============================");
    stdout.write("Masukkan PIN Anda (Angka) = ");
    var masukpinn = int.parse(stdin.readLineSync()!);

    if(masukpinn == pin){
      print("Selamat Anda Berhasil Memasukkan PIN yang Benar!!!");
      sistemjalan = true;
    }else{
      print("PIN Salah! Mohon untuk Mencoba Lagi");
    }
  }

  while(sistemjalan == false){
    menumasukpin();
  }

  while(sistemjalan == true){
    menuutama();
  }
}