import 'package:flutter/material.dart';

void main() {
  runApp(const PocketPlanApp());
}

// =====================================================
// WARNA APLIKASI - HIJAU SAGE
// =====================================================

const Color primaryGreen = Color(0xFF8FAF91);
const Color darkGreen = Color(0xFF527A59);
const Color lightGreen = Color(0xFFEAF2E9);
const Color backgroundColor = Color(0xFFF8FAF7);
const Color redColor = Color(0xFFE05252);
const Color incomeColor = Color(0xFF5C9B70);
const Color textColor = Color(0xFF303B32);

// =====================================================
// MODEL TRANSAKSI
// =====================================================

class Transaction {
  final String title;
  final double amount;
  final String type;
  final String category;
  final DateTime date;

  Transaction({
    required this.title,
    required this.amount,
    required this.type,
    required this.category,
    required this.date,
  });
}

// =====================================================
// ROOT APP
// =====================================================

class PocketPlanApp extends StatelessWidget {
  const PocketPlanApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'PocketPlan',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: backgroundColor,
        colorScheme: ColorScheme.fromSeed(
          seedColor: primaryGreen,
          primary: darkGreen,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: backgroundColor,
          foregroundColor: textColor,
          elevation: 0,
        ),
      ),
      home: const LoginPage(),
    );
  }
}

// =====================================================
// FORMAT RUPIAH
// =====================================================

String formatRupiah(double amount) {
  final value = amount.round().toString();
  final buffer = StringBuffer();

  for (int i = 0; i < value.length; i++) {
    buffer.write(value[i]);

    final remaining = value.length - i - 1;
    if (remaining > 0 && remaining % 3 == 0) {
      buffer.write('.');
    }
  }

  return 'Rp$buffer';
}

// =====================================================
// LOGIN PAGE
// =====================================================

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  static final Map<String, String> accounts = {
    'user@gmail.com': '123456',
  };

  bool isRegister = false;
  bool obscurePassword = true;

  void submit() {
    final email = emailController.text.trim();
    final password = passwordController.text;

    if (email.isEmpty || password.isEmpty) {
      showMessage('Email dan password harus diisi.');
      return;
    }

    if (!email.contains('@')) {
      showMessage('Masukkan alamat email yang benar.');
      return;
    }

    if (isRegister) {
      if (accounts.containsKey(email)) {
        showMessage('Email sudah terdaftar.');
        return;
      }

      accounts[email] = password;
      showMessage('Pendaftaran berhasil. Silakan login.');
      setState(() {
        isRegister = false;
        passwordController.clear();
      });
      return;
    }

    if (accounts[email] == password) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => MainPage(email: email),
        ),
      );
    } else {
      showMessage('Email atau password salah.');
    }
  }

  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(28),
            child: Column(
              children: [
                Container(
                  width: 90,
                  height: 90,
                  decoration: BoxDecoration(
                    color: lightGreen,
                    borderRadius: BorderRadius.circular(28),
                  ),
                  child: const Icon(
                    Icons.account_balance_wallet_rounded,
                    size: 48,
                    color: darkGreen,
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  'PocketPlan',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: darkGreen,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Kelola uangmu, rencanakan masa depanmu.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey),
                ),
                const SizedBox(height: 35),
                TextField(
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: inputDecoration(
                    'Email',
                    Icons.email_outlined,
                  ),
                ),
                const SizedBox(height: 15),
                TextField(
                  controller: passwordController,
                  obscureText: obscurePassword,
                  decoration: inputDecoration(
                    'Password',
                    Icons.lock_outline,
                  ).copyWith(
                    suffixIcon: IconButton(
                      icon: Icon(
                        obscurePassword
                            ? Icons.visibility_off
                            : Icons.visibility,
                      ),
                      onPressed: () {
                        setState(() {
                          obscurePassword = !obscurePassword;
                        });
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 25),
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: submit,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: darkGreen,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: Text(
                      isRegister ? 'Daftar' : 'Login',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 15),
                TextButton(
                  onPressed: () {
                    setState(() {
                      isRegister = !isRegister;
                    });
                  },
                  child: Text(
                    isRegister
                        ? 'Sudah punya akun? Login'
                        : 'Belum punya akun? Daftar',
                    style: const TextStyle(color: darkGreen),
                  ),
                ),
                const SizedBox(height: 15),
                const Text(
                  'Akun demo: user@gmail.com\nPassword: 123456',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// =====================================================
// MAIN PAGE DAN NAVBAR
// =====================================================

class MainPage extends StatefulWidget {
  final String email;

  const MainPage({super.key, required this.email});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int selectedIndex = 0;

  double budget = 1000000;

  final List<Transaction> transactions = [];

  double get income {
    return transactions
        .where((t) => t.type == 'Pemasukan')
        .fold(0, (sum, t) => sum + t.amount);
  }

  double get expense {
    return transactions
        .where((t) => t.type == 'Pengeluaran')
        .fold(0, (sum, t) => sum + t.amount);
  }

  double get availableBudget => budget + income;

  double get remainingBudget => availableBudget - expense;

  double get balance => income - expense;

  void addTransaction(
    String title,
    double amount,
    String type,
    String category,
  ) {
    setState(() {
      transactions.insert(
        0,
        Transaction(
          title: title,
          amount: amount,
          type: type,
          category: category,
          date: DateTime.now(),
        ),
      );
    });

    final message = remainingBudget < 0
        ? 'Peringatan! Anggaran Anda minus ${formatRupiah(remainingBudget.abs())}.'
        : type == 'Pemasukan'
            ? 'Pemasukan berhasil ditambahkan. Sisa anggaran ${formatRupiah(remainingBudget)}.'
            : 'Pengeluaran berhasil dicatat. Sisa anggaran ${formatRupiah(remainingBudget)}.';

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor:
            remainingBudget < 0 ? redColor : darkGreen,
        duration: const Duration(seconds: 4),
      ),
    );
  }

  void deleteTransaction(int index) {
    setState(() {
      transactions.removeAt(index);
    });
  }

  void changeBudget(double newBudget) {
    setState(() {
      budget = newBudget;
    });
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomePage(
        email: widget.email,
        income: income,
        expense: expense,
        balance: balance,
        budget: budget,
        remainingBudget: remainingBudget,
        transactions: transactions,
        onSeeTransactions: () {
          setState(() => selectedIndex = 1);
        },
      ),
      TransactionPage(
        transactions: transactions,
        onAdd: addTransaction,
        onDelete: deleteTransaction,
      ),
      BudgetPage(
        budget: budget,
        availableBudget: availableBudget,
        expense: expense,
        remainingBudget: remainingBudget,
        onChangeBudget: changeBudget,
      ),
      StatisticsPage(
        income: income,
        expense: expense,
        transactions: transactions,
      ),
      ProfilePage(email: widget.email),
    ];

    return Scaffold(
      body: IndexedStack(
        index: selectedIndex,
        children: pages,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          setState(() => selectedIndex = index);
        },
        backgroundColor: Colors.white,
        indicatorColor: lightGreen,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home, color: darkGreen),
            label: 'Beranda',
          ),
          NavigationDestination(
            icon: Icon(Icons.receipt_long_outlined),
            selectedIcon: Icon(Icons.receipt_long, color: darkGreen),
            label: 'Transaksi',
          ),
          NavigationDestination(
            icon: Icon(Icons.account_balance_wallet_outlined),
            selectedIcon: Icon(
              Icons.account_balance_wallet,
              color: darkGreen,
            ),
            label: 'Anggaran',
          ),
          NavigationDestination(
            icon: Icon(Icons.bar_chart_outlined),
            selectedIcon: Icon(Icons.bar_chart, color: darkGreen),
            label: 'Statistik',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person, color: darkGreen),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}

// =====================================================
// BERANDA
// =====================================================

class HomePage extends StatelessWidget {
  final String email;
  final double income;
  final double expense;
  final double balance;
  final double budget;
  final double remainingBudget;
  final List<Transaction> transactions;
  final VoidCallback onSeeTransactions;

  const HomePage({
    super.key,
    required this.email,
    required this.income,
    required this.expense,
    required this.balance,
    required this.budget,
    required this.remainingBudget,
    required this.transactions,
    required this.onSeeTransactions,
  });

  @override
  Widget build(BuildContext context) {
    final isMinus = remainingBudget < 0;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'PocketPlan',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: darkGreen,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Belum ada notifikasi baru.'),
                ),
              );
            },
            icon: const Icon(Icons.notifications_none),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          Text(
            'Halo, ${email.split('@').first}!',
            style: const TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
              color: textColor,
            ),
          ),
          const SizedBox(height: 5),
          const Text(
            'Yuk, pantau kondisi keuanganmu hari ini.',
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 20),
          const FinanceCarousel(),
          const SizedBox(height: 22),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: darkGreen,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Total Saldo',
                  style: TextStyle(color: Colors.white70),
                ),
                const SizedBox(height: 10),
                Text(
                  formatRupiah(balance),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 18),
                Row(
                  children: [
                    Expanded(
                      child: summaryItem(
                        Icons.arrow_downward,
                        'Pemasukan',
                        income,
                        Colors.white,
                      ),
                    ),
                    Expanded(
                      child: summaryItem(
                        Icons.arrow_upward,
                        'Pengeluaran',
                        expense,
                        Colors.white,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          const Text(
            'Ringkasan Anggaran',
            style: sectionTitleStyle,
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: cardDecoration(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Sisa Anggaran',
                  style: TextStyle(color: Colors.grey),
                ),
                const SizedBox(height: 8),
                Text(
                  formatRupiah(remainingBudget),
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: isMinus ? redColor : darkGreen,
                  ),
                ),
                const SizedBox(height: 12),
                if (isMinus)
                  const Text(
                    'Pengeluaran sudah melebihi anggaran tersedia!',
                    style: TextStyle(
                      color: redColor,
                      fontWeight: FontWeight.w600,
                    ),
                  )
                else
                  const Text(
                    'Tetap atur pengeluaran agar keuangan terjaga.',
                    style: TextStyle(color: Colors.grey),
                  ),
                const SizedBox(height: 15),
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(
                    value: (budget + income) <= 0
                        ? 0
                        : (expense / (budget + income))
                            .clamp(0.0, 1.0),
                    minHeight: 9,
                    backgroundColor: lightGreen,
                    color: isMinus ? redColor : primaryGreen,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Transaksi Terbaru',
                style: sectionTitleStyle,
              ),
              TextButton(
                onPressed: onSeeTransactions,
                child: const Text(
                  'Lihat Semua',
                  style: TextStyle(color: darkGreen),
                ),
              ),
            ],
          ),
          if (transactions.isEmpty)
            const EmptyView(
              message: 'Belum ada transaksi.',
              icon: Icons.receipt_long_outlined,
            )
          else
            ...transactions.take(4).map(
                  (transaction) => TransactionCard(
                    transaction: transaction,
                  ),
                ),
        ],
      ),
    );
  }
}

const TextStyle sectionTitleStyle = TextStyle(
  fontSize: 18,
  fontWeight: FontWeight.bold,
  color: textColor,
);

Widget summaryItem(
  IconData icon,
  String title,
  double amount,
  Color color,
) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        children: [
          Icon(icon, color: color, size: 17),
          const SizedBox(width: 5),
          Text(title, style: TextStyle(color: color)),
        ],
      ),
      const SizedBox(height: 6),
      Text(
        formatRupiah(amount),
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.bold,
          fontSize: 16,
        ),
      ),
    ],
  );
}

// =====================================================
// CAROUSEL BERANDA
// =====================================================

class FinanceCarousel extends StatefulWidget {
  const FinanceCarousel({super.key});

  @override
  State<FinanceCarousel> createState() => _FinanceCarouselState();
}

class _FinanceCarouselState extends State<FinanceCarousel> {
  final PageController controller = PageController();
  int currentPage = 0;

  final List<Map<String, dynamic>> slides = [
    {
      'title': 'Atur Keuangan Lebih Mudah',
      'subtitle': 'Catat pemasukan dan pengeluaranmu.',
      'icon': Icons.account_balance_wallet_rounded,
    },
    {
      'title': 'Kontrol Pengeluaran',
      'subtitle': 'Ketahui ke mana uangmu digunakan.',
      'icon': Icons.pie_chart_rounded,
    },
    {
      'title': 'Rencanakan Masa Depan',
      'subtitle': 'Mulai kebiasaan finansial yang baik.',
      'icon': Icons.savings_rounded,
    },
  ];

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 155,
          child: PageView.builder(
            controller: controller,
            itemCount: slides.length,
            onPageChanged: (index) {
              setState(() => currentPage = index);
            },
            itemBuilder: (context, index) {
              final slide = slides[index];

              return Container(
                margin: const EdgeInsets.only(right: 5),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: index == 1 ? darkGreen : lightGreen,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            slide['title'],
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: index == 1
                                  ? Colors.white
                                  : darkGreen,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            slide['subtitle'],
                            style: TextStyle(
                              color: index == 1
                                  ? Colors.white70
                                  : Colors.black54,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 10),
                    Icon(
                      slide['icon'],
                      size: 55,
                      color: index == 1
                          ? Colors.white
                          : darkGreen,
                    ),
                  ],
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            slides.length,
            (index) => AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              margin: const EdgeInsets.symmetric(horizontal: 3),
              width: currentPage == index ? 20 : 7,
              height: 7,
              decoration: BoxDecoration(
                color: currentPage == index
                    ? darkGreen
                    : primaryGreen.withOpacity(0.35),
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// =====================================================
// HALAMAN TRANSAKSI
// =====================================================

class TransactionPage extends StatelessWidget {
  final List<Transaction> transactions;
  final Function(String, double, String, String) onAdd;
  final Function(int) onDelete;

  const TransactionPage({
    super.key,
    required this.transactions,
    required this.onAdd,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Transaksi',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          showAddTransaction(context, onAdd);
        },
        backgroundColor: darkGreen,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('Tambah'),
      ),
      body: transactions.isEmpty
          ? const EmptyView(
              message: 'Belum ada transaksi.\nTambahkan transaksi pertamamu.',
              icon: Icons.receipt_long_outlined,
            )
          : ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 90),
              itemCount: transactions.length,
              itemBuilder: (context, index) {
                return Dismissible(
                  key: ObjectKey(transactions[index]),
                  direction: DismissDirection.endToStart,
                  background: Container(
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 20),
                    margin: const EdgeInsets.only(bottom: 10),
                    decoration: BoxDecoration(
                      color: redColor,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: const Icon(
                      Icons.delete,
                      color: Colors.white,
                    ),
                  ),
                  confirmDismiss: (direction) async {
                    final confirm = await showDialog<bool>(
                      context: context,
                      builder: (dialogContext) {
                        return AlertDialog(
                          title: const Text('Hapus Transaksi?'),
                          content: const Text(
                            'Apakah kamu yakin ingin menghapus transaksi ini?',
                          ),
                          actions: [
                            TextButton(
                              onPressed: () {
                                Navigator.pop(dialogContext, false);
                              },
                              child: const Text(
                                'Batal',
                                style: TextStyle(color: Colors.grey),
                              ),
                            ),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: redColor,
                                foregroundColor: Colors.white,
                              ),
                              onPressed: () {
                                Navigator.pop(dialogContext, true);
                              },
                              child: const Text('Hapus'),
                            ),
                          ],
                        );
                      },
                    );

                    return confirm ?? false;
                  },
                  onDismissed: (_) => onDelete(index),
                  child: TransactionCard(
                    transaction: transactions[index],
                  ),
                );
              },
            ),
    );
  }
}

// =====================================================
// FORM TAMBAH TRANSAKSI
// =====================================================

void showAddTransaction(
  BuildContext context,
  Function(String, double, String, String) onAdd,
) {
  final titleController = TextEditingController();
  final amountController = TextEditingController();
  final categoryController = TextEditingController();

  String selectedType = 'Pengeluaran';
  String selectedCategory = 'Makanan';

  List<String> getCategories(String type) {
    if (type == 'Pemasukan') {
      return [
        'Transfer',
        'Uang Saku',
        'Uang Kiriman Orang Tua',
        'Beasiswa',
        'Hadiah',
        'Bonus',
        'Freelance',
        'Hasil Penjualan',
        'Refund',
        'Lainnya',
      ];
    }

    return [
      'Makanan',
      'Transportasi',
      'Belanja',
      'Pendidikan',
      'Hiburan',
      'Kost/Tempat Tinggal',
      'Tagihan',
      'Kesehatan',
      'Kebutuhan Kuliah',
      'Lainnya',
    ];
  }

  showDialog(
    context: context,
    builder: (dialogContext) {
      return StatefulBuilder(
        builder: (context, setDialogState) {
          final categories = getCategories(selectedType);

          return AlertDialog(
            title: const Text(
              'Tambah Transaksi',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: darkGreen,
              ),
            ),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  DropdownButtonFormField<String>(
                    value: selectedType,
                    decoration: inputDecoration(
                      'Jenis Transaksi',
                      Icons.swap_horiz,
                    ),
                    items: const [
                      DropdownMenuItem(
                        value: 'Pemasukan',
                        child: Text('Pemasukan'),
                      ),
                      DropdownMenuItem(
                        value: 'Pengeluaran',
                        child: Text('Pengeluaran'),
                      ),
                    ],
                    onChanged: (value) {
                      if (value != null) {
                        setDialogState(() {
                          selectedType = value;
                          selectedCategory =
                              value == 'Pemasukan' ? 'Transfer' : 'Makanan';
                          categoryController.clear();
                        });
                      }
                    },
                  ),
                  const SizedBox(height: 14),
                  TextField(
                    controller: titleController,
                    decoration: inputDecoration(
                      'Nama transaksi',
                      Icons.edit_note,
                    ),
                  ),
                  const SizedBox(height: 14),
                  TextField(
                    controller: amountController,
                    keyboardType: TextInputType.number,
                    decoration: inputDecoration(
                      'Jumlah (Rp)',
                      Icons.payments_outlined,
                    ),
                  ),
                  const SizedBox(height: 14),
                  DropdownButtonFormField<String>(
                    value: selectedCategory,
                    isExpanded: true,
                    decoration: inputDecoration(
                      'Kategori',
                      Icons.category_outlined,
                    ),
                    items: categories.map((category) {
                      return DropdownMenuItem(
                        value: category,
                        child: Text(category),
                      );
                    }).toList(),
                    onChanged: (value) {
                      if (value != null) {
                        setDialogState(() {
                          selectedCategory = value;
                        });
                      }
                    },
                  ),
                  if (selectedCategory == 'Lainnya') ...[
                    const SizedBox(height: 14),
                    TextField(
                      controller: categoryController,
                      decoration: inputDecoration(
                        'Tuliskan nama kategori',
                        Icons.edit_outlined,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(dialogContext);
                },
                child: const Text(
                  'Batal',
                  style: TextStyle(color: Colors.grey),
                ),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: darkGreen,
                  foregroundColor: Colors.white,
                ),
                onPressed: () {
                  final title = titleController.text.trim();
                  final amount = double.tryParse(
                    amountController.text
                        .replaceAll('.', '')
                        .replaceAll(',', ''),
                  );

                  final finalCategory =
                      selectedCategory == 'Lainnya'
                          ? categoryController.text.trim()
                          : selectedCategory;

                  if (title.isEmpty ||
                      amount == null ||
                      amount <= 0 ||
                      finalCategory.isEmpty) {
                    ScaffoldMessenger.of(dialogContext).showSnackBar(
                      const SnackBar(
                        content: Text(
                          'Lengkapi nama, jumlah, dan kategori transaksi.',
                        ),
                      ),
                    );
                    return;
                  }

                  onAdd(
                    title,
                    amount,
                    selectedType,
                    finalCategory,
                  );

                  Navigator.pop(dialogContext);
                },
                child: const Text('Simpan'),
              ),
            ],
          );
        },
      );
    },
  ).then((_) {
    titleController.dispose();
    amountController.dispose();
    categoryController.dispose();
  });
}

// =====================================================
// KARTU TRANSAKSI
// =====================================================

class TransactionCard extends StatelessWidget {
  final Transaction transaction;

  const TransactionCard({
    super.key,
    required this.transaction,
  });

  @override
  Widget build(BuildContext context) {
    final isIncome = transaction.type == 'Pemasukan';

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(15),
      decoration: cardDecoration(),
      child: Row(
        children: [
          Container(
            width: 45,
            height: 45,
            decoration: BoxDecoration(
              color: isIncome ? lightGreen : const Color(0xFFFFEEEE),
              borderRadius: BorderRadius.circular(13),
            ),
            child: Icon(
              isIncome
                  ? Icons.arrow_downward
                  : Icons.arrow_upward,
              color: isIncome ? incomeColor : redColor,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  transaction.title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: textColor,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${transaction.category} • ${transaction.date.day}/${transaction.date.month}/${transaction.date.year}',
                  style: const TextStyle(
                    fontSize: 11,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
          Text(
            '${isIncome ? '+' : '-'}${formatRupiah(transaction.amount)}',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: isIncome ? incomeColor : redColor,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}

// =====================================================
// HALAMAN ANGGARAN
// =====================================================

class BudgetPage extends StatelessWidget {
  final double budget;
  final double availableBudget;
  final double expense;
  final double remainingBudget;
  final Function(double) onChangeBudget;

  const BudgetPage({
    super.key,
    required this.budget,
    required this.availableBudget,
    required this.expense,
    required this.remainingBudget,
    required this.onChangeBudget,
  });

  void showBudgetDialog(BuildContext context) {
    final controller = TextEditingController(
      text: budget.round().toString(),
    );

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Atur Anggaran'),
          content: TextField(
            controller: controller,
            keyboardType: TextInputType.number,
            decoration: inputDecoration(
              'Anggaran awal (Rp)',
              Icons.account_balance_wallet_outlined,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Batal'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: darkGreen,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                final value = double.tryParse(
                  controller.text.replaceAll('.', '').replaceAll(',', ''),
                );

                if (value == null || value < 0) {
                  ScaffoldMessenger.of(dialogContext).showSnackBar(
                    const SnackBar(
                      content: Text('Masukkan anggaran yang benar.'),
                    ),
                  );
                  return;
                }

                onChangeBudget(value);
                Navigator.pop(dialogContext);
              },
              child: const Text('Simpan'),
            ),
          ],
        );
      },
    ).then((_) => controller.dispose());
  }

  @override
  Widget build(BuildContext context) {
    final isMinus = remainingBudget < 0;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Anggaran',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: darkGreen,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Sisa Anggaran Saat Ini',
                  style: TextStyle(color: Colors.white70),
                ),
                const SizedBox(height: 12),
                Text(
                  formatRupiah(remainingBudget),
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: isMinus ? const Color(0xFFFFB8B8) : Colors.white,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  isMinus
                      ? 'Anggaran Anda sudah minus!'
                      : 'Pantau penggunaan anggaranmu.',
                  style: const TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          budgetInfoCard(
            'Anggaran Awal',
            budget,
            Icons.account_balance_wallet_outlined,
          ),
          budgetInfoCard(
            'Total Pemasukan',
            availableBudget - budget,
            Icons.trending_up,
            valueColor: incomeColor,
          ),
          budgetInfoCard(
            'Anggaran Tersedia',
            availableBudget,
            Icons.wallet_outlined,
          ),
          budgetInfoCard(
            'Total Pengeluaran',
            expense,
            Icons.trending_down,
            valueColor: redColor,
          ),
          budgetInfoCard(
            'Sisa Anggaran',
            remainingBudget,
            Icons.savings_outlined,
            valueColor: isMinus ? redColor : darkGreen,
          ),
          const SizedBox(height: 15),
          ElevatedButton.icon(
            onPressed: () => showBudgetDialog(context),
            icon: const Icon(Icons.edit),
            label: const Text('Ubah Anggaran Awal'),
            style: ElevatedButton.styleFrom(
              backgroundColor: darkGreen,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.all(15),
            ),
          ),
        ],
      ),
    );
  }
}

Widget budgetInfoCard(
  String title,
  double amount,
  IconData icon, {
  Color valueColor = textColor,
}) {
  return Container(
    margin: const EdgeInsets.only(bottom: 12),
    padding: const EdgeInsets.all(16),
    decoration: cardDecoration(),
    child: Row(
      children: [
        Icon(icon, color: darkGreen, size: 25),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            title,
            style: const TextStyle(color: textColor),
          ),
        ),
        Text(
          formatRupiah(amount),
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: valueColor,
          ),
        ),
      ],
    ),
  );
}

// =====================================================
// HALAMAN STATISTIK
// =====================================================

class StatisticsPage extends StatelessWidget {
  final double income;
  final double expense;
  final List<Transaction> transactions;

  const StatisticsPage({
    super.key,
    required this.income,
    required this.expense,
    required this.transactions,
  });

  @override
  Widget build(BuildContext context) {
    final total = income + expense;
    final incomePercent = total == 0 ? 0.0 : income / total;
    final expensePercent = total == 0 ? 0.0 : expense / total;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Statistik',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          const Text(
            'Ringkasan Keuangan',
            style: sectionTitleStyle,
          ),
          const SizedBox(height: 15),
          Row(
            children: [
              Expanded(
                child: statisticCard(
                  'Pemasukan',
                  income,
                  incomeColor,
                  Icons.trending_up,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: statisticCard(
                  'Pengeluaran',
                  expense,
                  redColor,
                  Icons.trending_down,
                ),
              ),
            ],
          ),
          const SizedBox(height: 22),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: cardDecoration(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Perbandingan Keuangan',
                  style: sectionTitleStyle,
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Pemasukan'),
                    Text(
                      '${(incomePercent * 100).toStringAsFixed(1)}%',
                      style: const TextStyle(
                        color: incomeColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                LinearProgressIndicator(
                  value: incomePercent,
                  minHeight: 10,
                  backgroundColor: lightGreen,
                  color: incomeColor,
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Pengeluaran'),
                    Text(
                      '${(expensePercent * 100).toStringAsFixed(1)}%',
                      style: const TextStyle(
                        color: redColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                LinearProgressIndicator(
                  value: expensePercent,
                  minHeight: 10,
                  backgroundColor: const Color(0xFFFFEEEE),
                  color: redColor,
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: cardDecoration(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Jumlah Transaksi',
                  style: sectionTitleStyle,
                ),
                const SizedBox(height: 10),
                Text(
                  '${transactions.length} transaksi tercatat',
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: darkGreen,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

Widget statisticCard(
  String title,
  double amount,
  Color color,
  IconData icon,
) {
  return Container(
    padding: const EdgeInsets.all(15),
    decoration: cardDecoration(),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: color, size: 25),
        const SizedBox(height: 12),
        Text(title, style: const TextStyle(color: Colors.grey)),
        const SizedBox(height: 5),
        Text(
          formatRupiah(amount),
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ],
    ),
  );
}

// =====================================================
// HALAMAN PROFIL
// =====================================================

class ProfilePage extends StatelessWidget {
  final String email;

  const ProfilePage({
    super.key,
    required this.email,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Profil',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          const SizedBox(height: 20),
          CircleAvatar(
            radius: 48,
            backgroundColor: lightGreen,
            child: const Icon(
              Icons.person,
              size: 55,
              color: darkGreen,
            ),
          ),
          const SizedBox(height: 15),
          const Text(
            'Pengguna PocketPlan',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            email,
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 30),
          profileMenu(
            Icons.person_outline,
            'Informasi Akun',
            () {
              showDialog(
                context: context,
                builder: (_) => AlertDialog(
                  title: const Text('Informasi Akun'),
                  content: Text('Email: $email'),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Tutup'),
                    ),
                  ],
                ),
              );
            },
          ),
          profileMenu(
            Icons.info_outline,
            'Tentang PocketPlan',
            () {
              showAboutDialog(
                context: context,
                applicationName: 'PocketPlan',
                applicationVersion: '1.0.0',
                children: const [
                  Text(
                    'PocketPlan adalah aplikasi sederhana untuk membantu '
                    'pengguna mencatat pemasukan, pengeluaran, dan mengelola anggaran.',
                  ),
                ],
              );
            },
          ),
          profileMenu(
            Icons.logout,
            'Keluar',
            () {
              showDialog(
                context: context,
                builder: (dialogContext) => AlertDialog(
                  title: const Text('Keluar dari akun?'),
                  content: const Text(
                    'Apakah kamu yakin ingin keluar dari PocketPlan?',
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(dialogContext),
                      child: const Text('Batal'),
                    ),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: darkGreen,
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () {
                        Navigator.pop(dialogContext);
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const LoginPage(),
                          ),
                          (route) => false,
                        );
                      },
                      child: const Text('Keluar'),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

Widget profileMenu(
  IconData icon,
  String title,
  VoidCallback onTap,
) {
  return Container(
    margin: const EdgeInsets.only(bottom: 10),
    decoration: cardDecoration(),
    child: ListTile(
      leading: Icon(icon, color: darkGreen),
      title: Text(title),
      trailing: const Icon(
        Icons.chevron_right,
        color: Colors.grey,
      ),
      onTap: onTap,
    ),
  );
}

// =====================================================
// WIDGET UMUM
// =====================================================

InputDecoration inputDecoration(
  String label,
  IconData icon,
) {
  return InputDecoration(
    labelText: label,
    prefixIcon: Icon(icon, color: darkGreen),
    filled: true,
    fillColor: backgroundColor,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(13),
      borderSide: BorderSide.none,
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(13),
      borderSide: const BorderSide(color: Color(0xFFE1E9E0)),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(13),
      borderSide: const BorderSide(
        color: darkGreen,
        width: 1.5,
      ),
    ),
  );
}

BoxDecoration cardDecoration() {
  return BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(17),
    border: Border.all(
      color: const Color(0xFFE8EEE7),
    ),
  );
}

class EmptyView extends StatelessWidget {
  final String message;
  final IconData icon;

  const EmptyView({
    super.key,
    required this.message,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 50),
      child: Column(
        children: [
          Icon(
            icon,
            size: 55,
            color: primaryGreen,
          ),
          const SizedBox(height: 12),
          Text(
            message,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.grey,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}