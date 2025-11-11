abstract class PaymentMethod {
  String get name;
  String get icon;

  bool validate();

  void processPayment(double amount);
}

void showReceipt(double amount, String methodName) {
  print('--- Struk Pembayaran ---');
  print('Metode: $methodName');
  print('Jumlah: \$${amount.toStringAsFixed(2)}');
  print('Tanggal: ${DateTime.now()}');
  print('------------------------');
}

class Cryptocurrency extends PaymentMethod {
  final String walletAddress;
  final String coinType;

  Cryptocurrency({
    required this.walletAddress,
    required this.coinType,
  });

  @override
  String get name => 'Dompet $coinType';

  @override
  String get icon => '₿';

  // Validasi wallet address tidak kosong (sesuai instruksi)
  @override
  bool validate() {
    return walletAddress.isNotEmpty;
  }

  @override
  void processPayment(double amount) {
    if (!validate()) {
      print('❌ Alamat wallet tidak boleh kosong');
      return;
    }

    print('$icon Memproses pembayaran dengan $coinType...');

    // Aman terhadap alamat yang terlalu pendek: kalau pendek tampil utuh
    if (walletAddress.length >= 10) {
      print('Wallet: ${walletAddress.substring(0, 6)}...${walletAddress.substring(walletAddress.length - 4)}');
    } else {
      print('Wallet: $walletAddress');
    }

    print('⏳ Menunggu konfirmasi blockchain...');
    // Simulasi konfirmasi selesai — panggil showReceipt
    showReceipt(amount, name);
  }
}

/// Kelas Expense sederhana yang bisa dibayar dengan PaymentMethod
class Expense {
  final String description;
  final double amount;
  final String category;

  Expense({
    required this.description,
    required this.amount,
    required this.category,
  });

  void payWith(PaymentMethod method) {
    print('\n--- Membayar: $description ---');
    print('Kategori: $category');
    print('Nominal: \$${amount.toStringAsFixed(2)}');
    method.processPayment(amount);
  }
}

void main() {
  var btc = Cryptocurrency(
    walletAddress: '1A1zP1eP5QGefi2DMPTfTL5SLmv7DivfNa',
    coinType: 'Bitcoin',
  );

  var expense = Expense(
    description: 'Pembelian online',
    amount: 250.0,
    category: 'Belanja',
  );

  expense.payWith(btc);
}
