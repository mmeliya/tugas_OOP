// Class dasar Expense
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

  // Method dasar untuk menampilkan detail pengeluaran
  void printDetails() {
    print('📌 PENGELUARAN');
    print('   Deskripsi: $description');
    print('   Jumlah: Rp${amount.toStringAsFixed(2)}');
    print('   Kategori: $category');
    print('   Tanggal: $date');
  }
}

// Class turunan TravelExpense
class TravelExpense extends Expense {
  String destination;
  int tripDuration; // dalam hari

  TravelExpense({
    required String description,
    required double amount,
    required this.destination,
    required this.tripDuration,
    DateTime? date,
  }) : super(
          description: description,
          amount: amount,
          category: 'Perjalanan',
          date: date ?? DateTime.now(),
        );

  // Mengembalikan biaya rata-rata per hari
  double getDailyCost() {
    if (tripDuration <= 0) return amount;
    return amount / tripDuration;
  }

  // Mengembalikan true jika destinasi di luar negeri
  bool isInternational() {
    // Cek sederhana: bisa diganti dengan list negara sebenarnya
    return destination.contains('Jepang') ||
        destination.contains('Singapura') ||
        destination.contains('Malaysia') ||
        destination.contains('Korea') ||
        destination.contains('Thailand') ||
        destination.contains('Amerika') ||
        destination.contains('Australia');
  }

  @override
  void printDetails() {
    print('✈️ PENGELUARAN PERJALANAN');
    super.printDetails(); // tampilkan data dari Expense
    print('   Destinasi: $destination');
    print('   Durasi: $tripDuration hari');
    print('   Biaya per hari: Rp${getDailyCost().toStringAsFixed(2)}');
    print('   Internasional: ${isInternational() ? "Ya 🌍" : "Tidak 🏠"}');
  }
}

void main() {
  var trip = TravelExpense(
    description: 'Liburan ke Tokyo',
    amount: 25000000.0,
    destination: 'Tokyo, Jepang',
    tripDuration: 7,
  );

  trip.printDetails();
}
