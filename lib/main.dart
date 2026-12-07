
import 'package:flutter/material.dart';

void main() => runApp(const AcrossAccessApp());

const blue = Color(0xFF1877F2);
const darkBlue = Color(0xFF123B70);
const lightBlue = Color(0xFFEAF3FF);

class AcrossAccessApp extends StatelessWidget {
  const AcrossAccessApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Across Access',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: blue),
        scaffoldBackgroundColor: const Color(0xFFF6F9FF),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selected = 0;

  final pages = const [
    PaymentPage(),
    AIPage(),
    HealthPage(),
    AccountantPage(),
  ];

  final names = ['Payment', 'Across AI', 'Health', 'Accountant'];
  final icons = [
    Icons.account_balance_wallet,
    Icons.smart_toy,
    Icons.health_and_safety,
    Icons.calculate,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: blue,
        foregroundColor: Colors.white,
        title: const Text(
          'ACROSS ACCESS',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            onPressed: () {
              showAboutDialog(
                context: context,
                applicationName: 'Across Access',
                applicationVersion: '1.0 Demo',
                applicationLegalese: 'Created by Ramu Ban',
              );
            },
            icon: const Icon(Icons.info_outline),
          ),
        ],
      ),
      body: IndexedStack(index: selected, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selected,
        onDestinationSelected: (i) => setState(() => selected = i),
        destinations: List.generate(
          4,
          (i) => NavigationDestination(
            icon: Icon(icons[i]),
            label: names[i],
          ),
        ),
      ),
    );
  }
}

// ---------------- COMMON WIDGETS ----------------

Widget heading(String title, {String? subtitle}) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 12, top: 8),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title,
            style: const TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
                color: darkBlue)),
        if (subtitle != null)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(subtitle,
                style: const TextStyle(color: Colors.black54)),
          ),
      ],
    ),
  );
}

Widget panel({required Widget child}) {
  return Card(
    elevation: 1,
    color: Colors.white,
    margin: const EdgeInsets.only(bottom: 12),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16),
    ),
    child: Padding(padding: const EdgeInsets.all(16), child: child),
  );
}

Widget actionTile(
  BuildContext context,
  String title,
  String subtitle,
  IconData icon,
  VoidCallback onTap,
) {
  return Card(
    color: Colors.white,
    child: ListTile(
      leading: CircleAvatar(
        backgroundColor: lightBlue,
        child: Icon(icon, color: blue),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap,
    ),
  );
}

String money(double value) => '₹${value.toStringAsFixed(2)}';

void message(BuildContext context, String text) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text(text)),
  );
}

// ---------------- PAYMENT SYSTEM ----------------

class PaymentPage extends StatefulWidget {
  const PaymentPage({super.key});

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  double balance = 10000;
  final List<String> transactions = ['Demo wallet created'];
  final amountController = TextEditingController();
  final nameController = TextEditingController();

  void paymentDialog(String type) {
    amountController.clear();
    nameController.clear();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(type),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: 'Name / Description',
              ),
            ),
            TextField(
              controller: amountController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Amount',
                prefixText: '₹ ',
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              final amount = double.tryParse(amountController.text);
              if (amount == null || amount <= 0) {
                message(context, 'Enter a valid amount');
                return;
              }

              setState(() {
                if (type == 'Receive') {
                  balance += amount;
                } else {
                  if (amount > balance) {
                    message(context, 'Insufficient demo balance');
                    return;
                  }
                  balance -= amount;
                }
                transactions.insert(
                  0,
                  '$type: ${money(amount)} - ${nameController.text}',
                );
              });
              Navigator.pop(ctx);
            },
            child: const Text('Confirm Demo'),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    amountController.dispose();
    nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        heading('Payment Dashboard',
            subtitle: 'Your money management space'),
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [blue, darkBlue],
            ),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('DEMO WALLET BALANCE',
                  style: TextStyle(color: Colors.white70)),
              const SizedBox(height: 12),
              Text(
                money(balance),
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 32,
                    fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text('Across Access Wallet',
                  style: TextStyle(color: Colors.white)),
            ],
          ),
        ),
        const SizedBox(height: 18),
        Row(
          children: [
            Expanded(
              child: FilledButton.icon(
                onPressed: () => paymentDialog('Send'),
                icon: const Icon(Icons.send),
                label: const Text('Send'),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: FilledButton.icon(
                onPressed: () => paymentDialog('Receive'),
                icon: const Icon(Icons.call_received),
                label: const Text('Receive'),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        OutlinedButton.icon(
          onPressed: () => paymentDialog('Withdraw'),
          icon: const Icon(Icons.account_balance),
          label: const Text('Withdraw'),
        ),
        heading('Account Management'),
        panel(
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Wallet ID: DEMO-001'),
              SizedBox(height: 8),
              Text('Account Status: Demo'),
              SizedBox(height: 8),
              Text('Real bank connection: Not connected'),
            ],
          ),
        ),
        heading('Transaction History'),
        if (transactions.isEmpty)
          const Text('No transactions yet'),
        ...transactions.map(
          (t) => Card(
            child: ListTile(
              leading: const Icon(Icons.receipt_long, color: blue),
              title: Text(t),
            ),
          ),
        ),
        panel(
          child: const Text(
            'Important: This is a demonstration wallet. '
            'It does not transfer real money or connect to a bank. '
            'A secure payment provider and backend are required.',
          ),
        ),
      ],
    );
  }
}

// ---------------- ACROSS AI ----------------

class AIPage extends StatefulWidget {
  const AIPage({super.key});

  @override
  State<AIPage> createState() => _AIPageState();
}

class _AIPageState extends State<AIPage> {
  final controller = TextEditingController();
  final List<Map<String, String>> chats = [
    {
      'role': 'AI',
      'text': 'Welcome to Across AI. How can I help you today?'
    }
  ];

  void send() {
    final value = controller.text.trim();
    if (value.isEmpty) return;

    setState(() {
      chats.add({'role': 'You', 'text': value});
      chats.add({
        'role': 'AI',
        'text':
            'Thank you for your question. This is the Across AI demo dashboard. '
                'Connect an AI API to receive real AI-generated answers.'
      });
    });
    controller.clear();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: heading('Across AI',
              subtitle: 'One intelligent assistant for many possibilities'),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            itemCount: chats.length,
            itemBuilder: (context, index) {
              final chat = chats[index];
              final isUser = chat['role'] == 'You';
              return Align(
                alignment:
                    isUser ? Alignment.centerRight : Alignment.centerLeft,
                child: Container(
                  constraints: const BoxConstraints(maxWidth: 300),
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: isUser ? lightBlue : Colors.white,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Text('${chat['role']}: ${chat['text']}'),
                ),
              );
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: controller,
                  decoration: const InputDecoration(
                    hintText: 'Ask Across AI...',
                    border: OutlineInputBorder(),
                  ),
                  onSubmitted: (_) => send(),
                ),
              ),
              IconButton(
                onPressed: send,
                icon: const Icon(Icons.send, color: blue),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ---------------- HEALTH SYSTEM ----------------

class HealthPage extends StatefulWidget {
  const HealthPage({super.key});

  @override
  State<HealthPage> createState() => _HealthPageState();
}

class _HealthPageState extends State<HealthPage> {
  final searchController = TextEditingController();

  final List<String> diseases = const [
    'Common Cold', 'Influenza (Flu)', 'COVID-19', 'Pneumonia',
    'Tuberculosis', 'Asthma', 'Bronchitis', 'COPD',
    'Sinusitis', 'Allergic Rhinitis', 'Hypertension',
    'Low Blood Pressure', 'Heart Disease', 'Heart Attack',
    'Stroke', 'Diabetes Type 1', 'Diabetes Type 2',
    'Hypoglycemia', 'Obesity', 'High Cholesterol',
    'Anemia', 'Iron Deficiency', 'Thalassemia', 'Dengue',
    'Malaria', 'Typhoid', 'Cholera', 'Diarrhea',
    'Constipation', 'Food Poisoning', 'Gastritis',
    'Acid Reflux', 'Peptic Ulcer', 'Appendicitis',
    'Hepatitis A', 'Hepatitis B', 'Hepatitis C',
    'Jaundice', 'Fatty Liver', 'Kidney Stones',
    'Chronic Kidney Disease', 'Urinary Tract Infection',
    'Urinary Incontinence', 'Migraine', 'Tension Headache',
    'Epilepsy', 'Meningitis', 'Parkinson Disease',
    'Alzheimer Disease', 'Depression', 'Anxiety Disorder',
    'Insomnia', 'Bipolar Disorder', 'Schizophrenia',
    'Arthritis', 'Osteoarthritis', 'Rheumatoid Arthritis',
    'Osteoporosis', 'Back Pain', 'Sciatica',
    'Gout', 'Skin Allergy', 'Eczema', 'Psoriasis',
    'Acne', 'Ringworm', 'Scabies', 'Chickenpox',
    'Measles', 'Mumps', 'Rubella', 'Conjunctivitis',
    'Cataract', 'Glaucoma', 'Dental Caries',
    'Gum Disease', 'Ear Infection', 'Tonsillitis',
    'Thyroid Disease', 'Hypothyroidism', 'Hyperthyroidism',
    'PCOS', 'Endometriosis', 'Menstrual Disorders',
    'Urinary Stones', 'Prostate Enlargement',
    'Pregnancy Complications', 'Piles',
    'Anal Fissure', 'Hernia', 'Varicose Veins',
    'Cancer', 'Breast Cancer', 'Lung Cancer',
    'Colorectal Cancer', 'Leukemia', 'Sepsis',
    'Snake Bite', 'Heat Stroke'
  ];

  List<String> get filtered {
    final q = searchController.text.toLowerCase();
    return diseases.where((d) => d.toLowerCase().contains(q)).toList();
  }

  void diseaseDetails(String name) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(name),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('ABOUT',
                  style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 5),
              Text(
                '$name is a health condition that needs assessment '
                'based on the person, medical history and clinical findings.',
              ),
              const SizedBox(height: 12),
              const Text('POSSIBLE SYMPTOMS',
                  style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 5),
              const Text(
                'Symptoms depend on the condition and may differ between '
                'people. A qualified health professional should assess '
                'new, severe or persistent symptoms.',
              ),
              const SizedBox(height: 12),
              const Text('TESTS AND TREATMENT',
                  style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 5),
              const Text(
                'Diagnosis may require a physical examination or tests. '
                'Treatment depends on the confirmed diagnosis and should '
                'be decided by a qualified clinician.',
              ),
              const SizedBox(height: 12),
              const Text('MEDICINE SAFETY',
                  style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 5),
              const Text(
                'No medicine or dose is prescribed here. Do not start, '
                'stop or share medicines without professional advice. '
                'Medicine choice depends on age, allergies, pregnancy, '
                'other conditions and possible interactions.',
              ),
              const SizedBox(height: 12),
              const Text(
                'Seek emergency help for severe breathing difficulty, '
                'chest pain, unconsciousness, seizures, severe bleeding '
                'or sudden weakness. Snake bites require immediate '
                'emergency medical care. Do not wait for symptoms.',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void appointmentDialog() {
    final name = TextEditingController();
    final phone = TextEditingController();
    final reason = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Doctor Appointment Request'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: name,
                decoration: const InputDecoration(labelText: 'Patient Name'),
              ),
              TextField(
                controller: phone,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(labelText: 'Phone Number'),
              ),
              TextField(
                controller: reason,
                decoration: const InputDecoration(labelText: 'Reason'),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              Navigator.pop(ctx);
              message(context,
                  'Demo request recorded on this screen only. No doctor has been booked.');
            },
            child: const Text('Submit Demo Request'),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        heading('Health Dashboard',
            subtitle: 'Health information and doctor services'),
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: blue,
            borderRadius: BorderRadius.circular(18),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.health_and_safety,
                  color: Colors.white, size: 35),
              SizedBox(height: 8),
              Text('Your Health Matters',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold)),
              Text('Learn, understand and seek professional care.',
                  style: TextStyle(color: Colors.white)),
            ],
          ),
        ),
        const SizedBox(height: 12),
        actionTile(
          context,
          'Online Doctor Dashboard',
          'Appointment request demo',
          Icons.medical_services,
          appointmentDialog,
        ),
        actionTile(
          context,
          'Emergency Information',
          'When to seek urgent medical care',
          Icons.emergency,
          () {
            showDialog(
              context: context,
              builder: (ctx) => AlertDialog(
                title: const Text('Emergency Help'),
                content: const Text(
                  'For chest pain, severe breathing difficulty, '
                  'stroke signs, unconsciousness, severe bleeding, '
                  'poisoning or snake bite, seek emergency medical help '
                  'immediately. Do not rely on this app for emergencies.',
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(ctx),
                    child: const Text('Close'),
                  )
                ],
              ),
            );
          },
        ),
        heading('Health Information',
            subtitle: '${diseases.length} health topics'),
        TextField(
          controller: searchController,
          decoration: InputDecoration(
            hintText: 'Search health topic...',
            prefixIcon: const Icon(Icons.search),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
          onChanged: (_) => setState(() {}),
        ),
        const SizedBox(height: 10),
        ...filtered.map(
          (d) => Card(
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: lightBlue,
                child: Icon(Icons.health_and_safety, color: blue),
              ),
              title: Text(d),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () => diseaseDetails(d),
            ),
          ),
        ),
        panel(
          child: const Text(
            'Medical information only. This is not a diagnosis or '
            'prescription service. The current disease pages are topic '
            'placeholders, not verified individual medical guides. '
            'Consult a qualified doctor for diagnosis and treatment.',
          ),
        ),
      ],
    );
  }
}

// ---------------- ACCOUNTANT MANAGEMENT ----------------

class JournalEntry {
  final String date;
  final String description;
  final String debit;
  final String credit;
  final double amount;

  JournalEntry({
    required this.date,
    required this.description,
    required this.debit,
    required this.credit,
    required this.amount,
  });
}

class AccountantPage extends StatefulWidget {
  const AccountantPage({super.key});

  @override
  State<AccountantPage> createState() => _AccountantPageState();
}

class _AccountantPageState extends State<AccountantPage> {
  final List<JournalEntry> entries = [];
  final descriptionController = TextEditingController();
  final amountController = TextEditingController();

  final List<String> accounts = [
    'Cash',
    'Bank',
    'Capital',
    'Sales',
    'Service Income',
    'Purchase',
    'Rent Expense',
    'Salary Expense',
    'Electricity Expense',
    'Transport Expense',
    'Equipment',
    'Loan Payable',
    'Accounts Receivable',
    'Accounts Payable',
  ];

  String selectedType = 'Income';
  String selectedAccount = 'Cash';

  double debitTotal(String account) {
    return entries
        .where((e) => e.debit == account)
        .fold(0, (sum, e) => sum + e.amount);
  }

  double creditTotal(String account) {
    return entries
        .where((e) => e.credit == account)
        .fold(0, (sum, e) => sum + e.amount);
  }

  double get totalDebit =>
      entries.fold(0, (sum, e) => sum + e.amount);

  double get totalCredit =>
      entries.fold(0, (sum, e) => sum + e.amount);

  double get cashBalance =>
      debitTotal('Cash') - creditTotal('Cash');

  double get bankBalance =>
      debitTotal('Bank') - creditTotal('Bank');

  double get incomeTotal =>
      creditTotal('Sales') +
      creditTotal('Service Income');

  double get expenseTotal =>
      debitTotal('Purchase') +
      debitTotal('Rent Expense') +
      debitTotal('Salary Expense') +
      debitTotal('Electricity Expense') +
      debitTotal('Transport Expense');

  double get profit => incomeTotal - expenseTotal;

  void addEntry() {
    descriptionController.clear();
    amountController.clear();
    selectedType = 'Income';
    selectedAccount = 'Cash';

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialog) => AlertDialog(
          title: const Text('Add Accounting Entry'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                DropdownButtonFormField<String>(
                  value: selectedType,
                  decoration: const InputDecoration(labelText: 'Entry Type'),
                  items: const [
                    DropdownMenuItem(value: 'Income', child: Text('Income')),
                    DropdownMenuItem(value: 'Expense', child: Text('Expense')),
                  ],
                  onChanged: (v) {
                    if (v != null) {
                      setDialog(() => selectedType = v);
                    }
                  },
                ),
                TextField(
                  controller: descriptionController,
                  decoration:
                      const InputDecoration(labelText: 'Description'),
                ),
                TextField(
                  controller: amountController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Amount',
                    prefixText: '₹ ',
                  ),
                ),
                const SizedBox(height: 8),
                DropdownButtonFormField<String>(
                  value: selectedAccount,
                  decoration:
                      const InputDecoration(labelText: 'Account / Method'),
                  items: const [
                    DropdownMenuItem(value: 'Cash', child: Text('Cash')),
                    DropdownMenuItem(value: 'Bank', child: Text('Bank')),
                  ],
                  onChanged: (v) {
                    if (v != null) {
                      setDialog(() => selectedAccount = v);
                    }
                  },
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () {
                final amount = double.tryParse(amountController.text);
                if (amount == null || amount <= 0) {
                  message(context, 'Enter a valid amount');
                  return;
                }

                final description =
                    descriptionController.text.trim().isEmpty
                        ? selectedType
                        : descriptionController.text.trim();

                setState(() {
                  if (selectedType == 'Income') {
                    entries.add(
                      JournalEntry(
                        date: DateTime.now().toString().substring(0, 10),
                        description: description,
                        debit: selectedAccount,
                        credit: 'Service Income',
                        amount: amount,
                      ),
                    );
                  } else {
                    entries.add(
                      JournalEntry(
                        date: DateTime.now().toString().substring(0, 10),
                        description: description,
                        debit: 'Rent Expense',
                        credit: selectedAccount,
                        amount: amount,
                      ),
                    );
                  }
                });
                Navigator.pop(ctx);
              },
              child: const Text('Save Entry'),
            ),
          ],
        ),
      ),
    );
  }

  void showReport(String title, Widget content) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ReportPage(title: title, child: content),
      ),
    );
  }

  Widget reportRow(String title, double value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(child: Text(title)),
          Text(money(value),
              style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget ledgerView() {
    return ListView(
      shrinkWrap: true,
      children: accounts.map((account) {
        final debit = debitTotal(account);
        final credit = creditTotal(account);
        final balance = debit - credit;
        return panel(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(account,
                  style: const TextStyle(fontWeight: FontWeight.bold)),
              reportRow('Total Debit', debit),
              reportRow('Total Credit', credit),
              reportRow(
                balance >= 0 ? 'Debit Balance' : 'Credit Balance',
                balance.abs(),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget trialBalanceView() {
    return Column(
      children: [
        ...accounts.map((account) {
          final difference = debitTotal(account) - creditTotal(account);
          return ListTile(
            title: Text(account),
            trailing: Text(
              difference >= 0
                  ? 'Dr ${money(difference)}'
                  : 'Cr ${money(difference.abs())}',
            ),
          );
        }),
        const Divider(),
        reportRow('Total Debit', totalDebit),
        reportRow('Total Credit', totalCredit),
        reportRow('Difference', (totalDebit - totalCredit).abs()),
      ],
    );
  }

  Widget cashBookView() {
    return Column(
      children: [
        reportRow('Cash Received', debitTotal('Cash')),
        reportRow('Cash Paid', creditTotal('Cash')),
        const Divider(),
        reportRow('Cash Balance', cashBalance),
        const SizedBox(height: 12),
        reportRow('Bank Received', debitTotal('Bank')),
        reportRow('Bank Paid', creditTotal('Bank')),
        reportRow('Bank Balance', bankBalance),
      ],
    );
  }

  Widget profitLossView() {
    return Column(
      children: [
        reportRow('Sales', creditTotal('Sales')),
        reportRow('Service Income', creditTotal('Service Income')),
        reportRow('Total Income', incomeTotal),
        const Divider(),
        reportRow('Purchases', debitTotal('Purchase')),
        reportRow('Rent', debitTotal('Rent Expense')),
        reportRow('Salary', debitTotal('Salary Expense')),
        reportRow('Electricity', debitTotal('Electricity Expense')),
        reportRow('Transport', debitTotal('Transport Expense')),
        reportRow('Total Expenses', expenseTotal),
        const Divider(),
        reportRow('Net Profit / Loss', profit),
      ],
    );
  }

  Widget balanceSheetView() {
    final assets = cashBalance +
        bankBalance +
        (debitTotal('Equipment') - creditTotal('Equipment')) +
        (debitTotal('Accounts Receivable') -
            creditTotal('Accounts Receivable'));

    final liabilities =
        creditTotal('Loan Payable') -
            debitTotal('Loan Payable') +
        creditTotal('Accounts Payable') -
            debitTotal('Accounts Payable');

    final capital =
        creditTotal('Capital') - debitTotal('Capital');

    return Column(
      children: [
        heading('Assets'),
        reportRow('Cash', cashBalance),
        reportRow('Bank', bankBalance),
        reportRow(
          'Equipment',
          debitTotal('Equipment') - creditTotal('Equipment'),
        ),
        reportRow(
          'Accounts Receivable',
          debitTotal('Accounts Receivable') -
              creditTotal('Accounts Receivable'),
        ),
        reportRow('Total Assets', assets),
        const Divider(),
        heading('Liabilities'),
        reportRow('Loan Payable', creditTotal('Loan Payable')),
        reportRow('Accounts Payable', creditTotal('Accounts Payable')),
        reportRow('Total Liabilities', liabilities),
        const Divider(),
        heading('Owner Equity'),
        reportRow('Capital', capital),
        reportRow('Current Period Profit / Loss', profit),
        reportRow('Total Equity', capital + profit),
        const Divider(),
        reportRow('Liabilities + Equity', liabilities + capital + profit),
      ],
    );
  }

  Widget journalView() {
    if (entries.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(20),
        child: Text('No journal entries yet. Add your first entry.'),
      );
    }

    return Column(
      children: entries.reversed.map((e) {
        return panel(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(e.description,
                  style: const TextStyle(fontWeight: FontWeight.bold)),
              Text('Date: ${e.date}'),
              const SizedBox(height: 6),
              Text('Debit: ${e.debit}'),
              Text('Credit: ${e.credit}'),
              Text('Amount: ${money(e.amount)}'),
            ],
          ),
        );
      }).toList(),
    );
  }

  @override
  void dispose() {
    descriptionController.dispose();
    amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        heading('Accountant Management',
            subtitle: 'Business accounting dashboard'),
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: darkBlue,
            borderRadius: BorderRadius.circular(18),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Net Profit / Loss',
                  style: TextStyle(color: Colors.white70)),
              const SizedBox(height: 8),
              Text(
                money(profit),
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 30,
                    fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                'Cash: ${money(cashBalance)}  |  Bank: ${money(bankBalance)}',
                style: const TextStyle(color: Colors.white),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        FilledButton.icon(
          onPressed: addEntry,
          icon: const Icon(Icons.add),
          label: const Text('Add Income / Expense Entry'),
        ),
        heading('Accounting Reports'),
        actionTile(
          context,
          'Journal',
          'All debit and credit transactions',
          Icons.menu_book,
          () => showReport('Journal', journalView()),
        ),
        actionTile(
          context,
          'Ledger',
          'Account-wise debit and credit balances',
          Icons.book,
          () => showReport('Ledger', ledgerView()),
        ),
        actionTile(
          context,
          'Trial Balance',
          'Check debit and credit totals',
          Icons.balance,
          () => showReport('Trial Balance', trialBalanceView()),
        ),
        actionTile(
          context,
          'Cash Book',
          'Cash and bank transactions summary',
          Icons.payments,
          () => showReport('Cash Book', cashBookView()),
        ),
        actionTile(
          context,
          'Profit & Loss Account',
          'Income, expenses and net result',
          Icons.trending_up,
          () => showReport('Profit & Loss', profitLossView()),
        ),
        actionTile(
          context,
          'Balance Sheet',
          'Assets, liabilities and owner equity',
          Icons.account_balance,
          () => showReport('Balance Sheet', balanceSheetView()),
        ),
        heading('Recent Journal Entries'),
        journalView(),
        panel(
          child: const Text(
            'Accounting note: This is a starter demonstration. '
            'Income and expense entries use simplified accounts. '
            'A complete business accounting system needs editable '
            'chart of accounts, opening balances, tax rules, '
            'adjustments, closing entries and persistent storage. '
            'Verify reports before using them for real business or tax filing.',
          ),
        ),
      ],
    );
  }
}

// ---------------- REPORT PAGE ----------------

class ReportPage extends StatelessWidget {
  final String title;
  final Widget child;

  const ReportPage({
    super.key,
    required this.title,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        backgroundColor: blue,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [child],
      ),
    );
  }
}
