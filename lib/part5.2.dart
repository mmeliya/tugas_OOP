class Expense {
  String description;
  double amount;
  String category;
  DateTime date;

  Expense({
    required this.description,
    required this.amount,
    required this.category,
    DateTime? date,
  }) : date = date ?? DateTime.now();

  // Method statistik (sesuai instruksi)
  double getAmountRounded() {
    // Membulatkan ke rupiah terdekat
    return amount.roundToDouble();
  }

  double getDailyAverage(int days) {
    if (days <= 0) return 0;
    return amount / days;
  }

  double projectedYearly() {
    // Asumsi: ini pengeluaran bulanan → dikali 12 bulan
    return amount * 12;
  }

  // Format tampilan jumlah uang tanpa package intl
  String getFormattedAmount() {
    return formatRupiah(amount);
  }

  // Helper: format rupiah, misal 159000 -> "Rp159.000"
  String formatRupiah(double value) {
    int intValue = value.round();
    String s = intValue.toString();
    // Sisipkan titik setiap 3 digit dari kanan
    String result = '';
    int count = 0;
    for (int i = s.length - 1; i >= 0; i--) {
      result = s[i] + result;
      count++;
      if (count % 3 == 0 && i != 0) {
        result = '.' + result;
      }
    }
    return 'Rp$result';
  }
}

void main() {
  var subscription = Expense(
    description: 'Netflix',
    amount: 159000, // Dalam rupiah (angka tanpa underscore juga valid)
    category: 'Hiburan',
  );

  print('Jumlah: ${subscription.getFormattedAmount()}');
  print('Dibulatkan: ${subscription.getAmountRounded().toStringAsFixed(0)}');
  print('Rata-rata harian (30 hari): ${subscription.getDailyAverage(30).toStringAsFixed(0)}');
  print('Proyeksi tahunan: ${subscription.projectedYearly().toStringAsFixed(0)}');
}
