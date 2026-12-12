mixin TarifGudang {
  double hitungtotalgudang(double tarif, int hari, int jumlahpalet, int telathari, bool pendingin) {
    double total = tarif * hari * jumlahpalet;

    if (pendingin == true) {
      total = total + (hari * jumlahpalet * 45000);
    } else {
      total = total + 100000;
    }

    if (jumlahpalet > 10) {
      total = total + ((jumlahpalet - 10) * 35000);
    }

    if (hari >= 14) {
      total = total * 0.85;
    }

    total = total * 1.11;

    if (telathari > 0) {
      total = total + (telathari * 120000);
      if (telathari > 5) {
        total = total + 500000;
      }
    }

    return total;
  }
}