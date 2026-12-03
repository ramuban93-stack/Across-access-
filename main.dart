
import 'package:flutter/material.dart';
import 'dart:math' as math;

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
      ),
      home: const HomePage(),
    );
  }
}

void openPage(BuildContext context, Widget page) {
  Navigator.push(
    context,
    MaterialPageRoute(builder: (_) => page),
  );
}

// ================= HOME =================

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      ['Accountant Management', Icons.account_balance, const AccountantPage()],
      ['Health Information', Icons.health_and_safety, const HealthPage()],
      ['Online Doctor', Icons.medical_services, const DoctorPage()],
      ['Across AI', Icons.smart_toy, const AiPage()],
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('ACROSS ACCESS'),
        backgroundColor: blue,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [blue, darkBlue],
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'YOUR WORLD. ONE PLATFORM.',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 12),
                Text(
                  'One platform, many possibilities.',
                  style: TextStyle(color: Colors.white),
                ),
                SizedBox(height: 20),
                Text(
                  'Created by Ramu Ban',
                  style: TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          ...items.map((item) {
            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                contentPadding: const EdgeInsets.all(16),
                leading: CircleAvatar(
                  backgroundColor: lightBlue,
                  child: Icon(item[1] as IconData, color: blue),
                ),
                title: Text(
                  item[0] as String,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                trailing: const Icon(Icons.arrow_forward_ios, size: 17),
                onTap: () => openPage(context, item[2] as Widget),
              ),
            );
          }),
        ],
      ),
    );
  }
}

// ================= ACCOUNTING MODEL =================

class Entry {
  final String date;
  final String account;
  final String particulars;
  final double debit;
  final double credit;

  Entry({
    required this.date,
    required this.account,
    required this.particulars,
    required this.debit,
    required this.credit,
  });
}

// ================= ACCOUNTANT =================

class AccountantPage extends StatefulWidget {
  const AccountantPage({super.key});

  @override
  State<AccountantPage> createState() => _AccountantPageState();
}

class _AccountantPageState extends State<AccountantPage> {
  final List<Entry> entries = [];

  double get totalDebit =>
      entries.fold(0, (s, e) => s + e.debit);

  double get totalCredit =>
      entries.fold(0, (s, e) => s + e.credit);

  Future<void> addEntry() async {
    final result = await Navigator.push<Entry>(
      context,
      MaterialPageRoute(builder: (_) => const AddEntryPage()),
    );

    if (result != null) {
      setState(() => entries.add(result));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Accountant Management'),
        leading: const BackButton(),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Financial Dashboard',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),

          Row(
            children: [
              Expanded(child: summaryCard('Total Debit', totalDebit)),
              const SizedBox(width: 8),
              Expanded(child: summaryCard('Total Credit', totalCredit)),
            ],
          ),

          const SizedBox(height: 12),

          summaryCard(
            'Difference',
            (totalDebit - totalCredit).abs(),
          ),

          const SizedBox(height: 20),

          const Text(
            'QUICK CALCULATOR',
            style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          const Calculator(),

          const SizedBox(height: 20),

          const Text(
            'ACCOUNTING MANAGEMENT',
            style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 10),

          FilledButton.icon(
            onPressed: addEntry,
            icon: const Icon(Icons.add),
            label: const Text('Add Journal Entry'),
          ),

          const SizedBox(height: 12),

          bookTile(context, 'Journal Entries',
              JournalPage(entries: entries)),
          bookTile(context, 'General Ledger',
              LedgerPage(entries: entries)),
          bookTile(context, 'Trial Balance',
              TrialBalancePage(entries: entries)),
          bookTile(context, 'Trading Account',
              AccountReportPage(title: 'Trading Account', entries: entries)),
          bookTile(context, 'Profit & Loss Account',
              AccountReportPage(title: 'Profit & Loss Account', entries: entries)),
          bookTile(context, 'Balance Sheet',
              AccountReportPage(title: 'Balance Sheet', entries: entries)),
          bookTile(context, 'Final Accounts',
              AccountReportPage(title: 'Final Accounts', entries: entries)),

          const SizedBox(height: 20),

          const Text(
            'BILL AND RECEIPT MANAGEMENT',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
          const SizedBox(height: 8),
          const Card(
            child: Padding(
              padding: EdgeInsets.all(14),
              child: Text(
                'Camera / Gallery बाट बिल फोटो Upload गर्ने, OCR बाट '
                'रकम पढ्ने र Journal Entry स्वतः बनाउने सुविधा '
                'Android GitHub संस्करणमा जोडिनेछ।',
              ),
            ),
          ),

          const SizedBox(height: 12),
          const Text(
            'Created by Ramu Ban',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }
}

Widget summaryCard(String title, double amount) {
  return Card(
    color: lightBlue,
    child: Padding(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title),
          const SizedBox(height: 8),
          Text(
            '₹${amount.toStringAsFixed(2)}',
            style: const TextStyle(
              fontSize: 18,
              color: darkBlue,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    ),
  );
}

Widget bookTile(BuildContext context, String title, Widget page) {
  return Card(
    child: ListTile(
      leading: const Icon(Icons.menu_book, color: blue),
      title: Text(title),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: () => openPage(context, page),
    ),
  );
}

// ================= CALCULATOR =================

class Calculator extends StatefulWidget {
  const Calculator({super.key});

  @override
  State<Calculator> createState() => _CalculatorState();
}

class _CalculatorState extends State<Calculator> {
  final a = TextEditingController();
  final b = TextEditingController();

  final principal = TextEditingController();
  final rate = TextEditingController();
  final time = TextEditingController();

  String operation = '+';
  String interestType = 'Simple Interest';

  double? result;
  double? interest;
  double? total;

  void calculate() {
    final x = double.tryParse(a.text);
    final y = double.tryParse(b.text);

    if (x == null || y == null) {
      show('दुवै नम्बर सही लेख्नुहोस्।');
      return;
    }

    double answer = 0;

    switch (operation) {
      case '+':
        answer = x + y;
        break;
      case '-':
        answer = x - y;
        break;
      case '×':
        answer = x * y;
        break;
      case '÷':
        if (y == 0) {
          show('Zero ले भाग गर्न मिल्दैन।');
          return;
        }
        answer = x / y;
        break;
    }

    setState(() => result = answer);
  }

  void calculateInterest() {
    final p = double.tryParse(principal.text);
    final r = double.tryParse(rate.text);
    final t = double.tryParse(time.text);

    if (p == null || r == null || t == null ||
        p < 0 || r < 0 || t < 0) {
      show('Principal, Rate र Time सही लेख्नुहोस्।');
      return;
    }

    double amount;

    if (interestType == 'Simple Interest') {
      amount = p + (p * r * t / 100);
    } else {
      amount = p * math.pow(1 + r / 100, t).toDouble();
    }

    setState(() {
      total = amount;
      interest = amount - p;
    });
  }

  void show(String text) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(text)),
    );
  }

  @override
  void dispose() {
    a.dispose();
    b.dispose();
    principal.dispose();
    rate.dispose();
    time.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Basic Calculator',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            TextField(
              controller: a,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'First Number',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 8),

            DropdownButtonFormField<String>(
              value: operation,
              decoration: const InputDecoration(
                labelText: 'Operation',
                border: OutlineInputBorder(),
              ),
              items: ['+', '-', '×', '÷'].map((v) {
                return DropdownMenuItem(value: v, child: Text(v));
              }).toList(),
              onChanged: (v) => setState(() => operation = v!),
            ),
            const SizedBox(height: 8),

            TextField(
              controller: b,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Second Number',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 10),

            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: calculate,
                child: const Text('Calculate'),
              ),
            ),

            if (result != null)
              Text(
                'Result: ${result!.toStringAsFixed(2)}',
                style: const TextStyle(
                  fontSize: 20,
                  color: blue,
                  fontWeight: FontWeight.bold,
                ),
              ),

            const Divider(height: 32),

            const Text(
              'Interest Calculator',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            DropdownButtonFormField<String>(
              value: interestType,
              decoration: const InputDecoration(
                labelText: 'Interest Type',
                border: OutlineInputBorder(),
              ),
              items: ['Simple Interest', 'Compound Interest'].map((v) {
                return DropdownMenuItem(value: v, child: Text(v));
              }).toList(),
              onChanged: (v) => setState(() => interestType = v!),
            ),

            const SizedBox(height: 8),

            TextField(
              controller: principal,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Principal Amount',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 8),

            TextField(
              controller: rate,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Interest Rate (%)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 8),

            TextField(
              controller: time,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Time (Years)',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 10),

            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: calculateInterest,
                child: const Text('Calculate Interest'),
              ),
            ),

            if (interest != null) ...[
              const SizedBox(height: 12),
              Text('Interest: ₹${interest!.toStringAsFixed(2)}'),
              Text(
                'Total Amount: ₹${total!.toStringAsFixed(2)}',
                style: const TextStyle(
                  fontSize: 20,
                  color: blue,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// ================= ADD JOURNAL =================

class AddEntryPage extends StatefulWidget {
  const AddEntryPage({super.key});

  @override
  State<AddEntryPage> createState() => _AddEntryPageState();
}

class _AddEntryPageState extends State<AddEntryPage> {
  final account = TextEditingController();
  final particulars = TextEditingController();
  final debit = TextEditingController();
  final credit = TextEditingController();

  @override
  void dispose() {
    account.dispose();
    particulars.dispose();
    debit.dispose();
    credit.dispose();
    super.dispose();
  }

  void save() {
    final d = double.tryParse(debit.text) ?? 0;
    final c = double.tryParse(credit.text) ?? 0;

    if (account.text.trim().isEmpty ||
        particulars.text.trim().isEmpty ||
        d < 0 || c < 0 ||
        (d == 0 && c == 0) ||
        (d > 0 && c > 0)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Account, Particulars र एउटा रकम सही लेख्नुहोस्।'),
        ),
      );
      return;
    }

    final now = DateTime.now();

    Navigator.pop(
      context,
      Entry(
        date: '${now.day}/${now.month}/${now.year}',
        account: account.text.trim(),
        particulars: particulars.text.trim(),
        debit: d,
        credit: c,
      ),
    );
  }

  Widget field(TextEditingController c, String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: c,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Journal Entry'),
        leading: const BackButton(),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          field(account, 'Account Name'),
          field(particulars, 'Particulars / Description'),
          TextField(
            controller: debit,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Debit Amount',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: credit,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Credit Amount',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 18),
          FilledButton(
            onPressed: save,
            child: const Text('Save Journal Entry'),
          ),
        ],
      ),
    );
  }
}

// ================= JOURNAL =================

class JournalPage extends StatelessWidget {
  final List<Entry> entries;
  const JournalPage({super.key, required this.entries});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Journal Entries')),
      body: entries.isEmpty
          ? const Center(child: Text('No Journal Entries Yet'))
          : SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: SingleChildScrollView(
                child: DataTable(
                  columns: const [
                    DataColumn(label: Text('Date')),
                    DataColumn(label: Text('Account')),
                    DataColumn(label: Text('Particulars')),
                    DataColumn(label: Text('Debit')),
                    DataColumn(label: Text('Credit')),
                  ],
                  rows: entries.map((e) {
                    return DataRow(cells: [
                      DataCell(Text(e.date)),
                      DataCell(Text(e.account)),
                      DataCell(Text(e.particulars)),
                      DataCell(Text(e.debit.toStringAsFixed(2))),
                      DataCell(Text(e.credit.toStringAsFixed(2))),
                    ]);
                  }).toList(),
                ),
              ),
            ),
    );
  }
}

// ================= LEDGER =================

class LedgerPage extends StatelessWidget {
  final List<Entry> entries;
  const LedgerPage({super.key, required this.entries});

  @override
  Widget build(BuildContext context) {
    final Map<String, List<Entry>> groups = {};

    for (final e in entries) {
      groups.putIfAbsent(e.account, () => []).add(e);
    }

    return Scaffold(
      appBar: AppBar(title: const Text('General Ledger')),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: groups.entries.map((group) {
          final d = group.value.fold<double>(0, (s, e) => s + e.debit);
          final c = group.value.fold<double>(0, (s, e) => s + e.credit);

          return Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    group.key,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text('Debit: ₹${d.toStringAsFixed(2)}'),
                  Text('Credit: ₹${c.toStringAsFixed(2)}'),
                  Text('Balance: ₹${(d - c).abs().toStringAsFixed(2)}'),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

// ================= TRIAL BALANCE =================

class TrialBalancePage extends StatelessWidget {
  final List<Entry> entries;
  const TrialBalancePage({super.key, required this.entries});

  @override
  Widget build(BuildContext context) {
    final d = entries.fold<double>(0, (s, e) => s + e.debit);
    final c = entries.fold<double>(0, (s, e) => s + e.credit);

    return Scaffold(
      appBar: AppBar(title: const Text('Trial Balance')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          summaryCard('Total Debit', d),
          summaryCard('Total Credit', c),
          summaryCard('Difference', (d - c).abs()),
          Card(
            child: ListTile(
              title: const Text('Trial Balance Status'),
              subtitle: Text(
                (d - c).abs() < 0.005 ? 'Balanced' : 'Not Balanced',
              ),
              leading: Icon(
                (d - c).abs() < 0.005
                    ? Icons.check_circle
                    : Icons.warning,
                color: (d - c).abs() < 0.005
                    ? Colors.green
                    : Colors.orange,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ================= FINANCIAL REPORTS =================

class AccountReportPage extends StatelessWidget {
  final String title;
  final List<Entry> entries;

  const AccountReportPage({
    super.key,
    required this.title,
    required this.entries,
  });

  @override
  Widget build(BuildContext context) {
    final d = entries.fold<double>(0, (s, e) => s + e.debit);
    final c = entries.fold<double>(0, (s, e) => s + e.credit);

    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        leading: const BackButton(),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 15),
          summaryCard('Total Debit', d),
          summaryCard('Total Credit', c),
          summaryCard('Net Difference', (d - c).abs()),
          const SizedBox(height: 12),
          const Text(
            'यो प्रारम्भिक कारोबार सारांश हो। वास्तविक Trading Account, '
            'Profit & Loss र Balance Sheet बनाउन आय, खर्च, सम्पत्ति, '
            'दायित्व, पूँजी, Opening Stock र Adjustments छुट्टाछुट्टै '
            'वर्गीकरण गर्न आवश्यक छ।',
          ),
        ],
      ),
    );
  }
}

// ================= HEALTH =================

class Disease {
  final String name;
  final String nepali;
  final String symptoms;
  final String medicine;
  final String warning;

  const Disease(
    this.name,
    this.nepali,
    this.symptoms,
    this.medicine,
    this.warning,
  );
}

const diseases = <Disease>[
  Disease('Common Cold', 'रुघाखोकी',
      'नाक बग्ने, हाच्छिउँ, घाँटी दुख्ने र खोकी।',
      'लक्षणअनुसार उपचार हुन्छ। चिकित्सक वा फार्मासिस्टसँग सल्लाह लिनुहोस्।',
      'सास फेर्न गाह्रो भए अस्पताल जानुहोस्।'),

  Disease('Influenza', 'फ्लु',
      'ज्वरो, खोकी, शरीर दुख्ने र थकान।',
      'केही अवस्थामा चिकित्सकले antiviral औषधि दिन सक्छन्।',
      'गम्भीर लक्षण भए तुरुन्त जाँच गराउनुहोस्।'),

  Disease('Dengue', 'डेंगु',
      'ज्वरो, शरीर दुख्ने, टाउको दुख्ने र वाकवाकी।',
      'विशेष antiviral औषधि छैन। Aspirin र Ibuprofen नलिनुहोस्।',
      'रक्तस्राव वा पेट दुखे तुरुन्त अस्पताल जानुहोस्।'),

  Disease('Malaria', 'मलेरिया',
      'ज्वरो, जाडो लाग्ने र पसिना आउने।',
      'परीक्षणपछि चिकित्सकले औषधि निर्धारण गर्छन्।',
      'भ्रम वा दौरा भए आपत्कालीन सहायता लिनुहोस्।'),

  Disease('Diabetes', 'मधुमेह',
      'धेरै तिर्खा, बारम्बार पिसाब र थकान।',
      'औषधि वा Insulin चिकित्सकले निर्धारण गर्छन्।',
      'रक्तशर्करा नियमित जाँच गर्नुहोस्।'),

  Disease('Hypertension', 'उच्च रक्तचाप',
      'धेरैजसो अवस्थामा स्पष्ट लक्षण हुँदैन।',
      'रक्तचापको औषधि चिकित्सकले निर्धारण गर्छन्।',
      'छाती दुखे तुरुन्त उपचार लिनुहोस्।'),

  Disease('Asthma', 'दम',
      'खोकी, सिठी आवाज र सास फेर्न गाह्रो।',
      'Inhaler उपचार चिकित्सकले निर्धारण गर्छन्।',
      'सास फेर्न अत्यन्त गाह्रो भए आपत्कालीन सहायता लिनुहोस्।'),

  Disease('Pneumonia', 'निमोनिया',
      'खोकी, ज्वरो, छाती दुख्ने र सास फेर्न गाह्रो।',
      'कारणअनुसार उपचार फरक हुन्छ।',
      'सास फेर्न कठिनाइ भए तुरुन्त अस्पताल जानुहोस्।'),

  Disease('Gastritis', 'ग्यास्ट्राइटिस',
      'पेट पोल्ने, वाकवाकी र अपच।',
      'कारणअनुसार उपचार चिकित्सकले निर्धारण गर्छन्।',
      'रगत बान्ता भए तुरुन्त अस्पताल जानुहोस्।'),

  Disease('Migraine', 'माइग्रेन',
      'टाउको दुख्ने, वाकवाकी र उज्यालो सहन गाह्रो।',
      'औषधि चिकित्सकले अवस्था हेरेर निर्धारण गर्छन्।',
      'अचानक अत्यन्त कडा टाउको दुखे जाँच गराउनुहोस्।'),
];

class HealthPage extends StatefulWidget {
  const HealthPage({super.key});

  @override
  State<HealthPage> createState() => _HealthPageState();
}

class _HealthPageState extends State<HealthPage> {
  final search = TextEditingController();

  @override
  void dispose() {
    search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filtered = diseases.where((d) {
      final q = search.text.toLowerCase();
      return d.name.toLowerCase().contains(q) ||
          d.nepali.contains(q);
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Health Information'),
        leading: const BackButton(),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Disease Library',
            style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: search,
            onChanged: (_) => setState(() {}),
            decoration: const InputDecoration(
              prefixIcon: Icon(Icons.search),
              hintText: 'Search Disease...',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          ...filtered.map((d) {
            return Card(
              child: ListTile(
                leading: const Icon(
                  Icons.health_and_safety,
                  color: blue,
                ),
                title: Text(d.name),
                subtitle: Text(d.nepali),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () => openPage(
                  context,
                  DiseasePage(disease: d),
                ),
              ),
            );
          }),
          const SizedBox(height: 10),
          const Text(
            'यो 10 रोगको सुरुवाती नमुना हो, 500 रोगको पूरा सूची होइन। '
            'औषधिको विवरण सामान्य जानकारी हो, Prescription होइन।',
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}

class DiseasePage extends StatelessWidget {
  final Disease disease;
  const DiseasePage({super.key, required this.disease});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(disease.name),
        leading: const BackButton(),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            disease.nepali,
            style: const TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
              color: blue,
            ),
          ),
          healthCard('Disease Name', disease.name),
          healthCard('Symptoms / लक्षण', disease.symptoms),
          healthCard('Medicine Information / औषधि', disease.medicine),
          healthCard('Warning / सावधानी', disease.warning),
        ],
      ),
    );
  }
}

Widget healthCard(String title, String value) {
  return Card(
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: blue,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(value),
        ],
      ),
    ),
  );
}

// ================= ONLINE DOCTOR =================

class DoctorPage extends StatelessWidget {
  const DoctorPage({super.key});

  @override
  Widget build(BuildContext context) {
    final services = [
      'Doctor Registration',
      'Patient Registration',
      'Book Appointment',
      'Video Consultation',
      'Doctor Chat',
      'Prescription Management',
      'Medical History',
      'Doctor Availability',
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Online Doctor'),
        leading: const BackButton(),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Doctor & Patient Center',
            style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          ...services.map((service) {
            return Card(
              child: ListTile(
                leading: const Icon(Icons.medical_services, color: blue),
                title: Text(service),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => openPage(
                  context,
                  DoctorServicePage(title: service),
                ),
              ),
            );
          }),
          const Text(
            'वास्तविक Doctor Booking, Video र Chat का लागि '
            'Verified Doctor र Secure Backend आवश्यक हुन्छ।',
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}

class DoctorServicePage extends StatelessWidget {
  final String title;
  const DoctorServicePage({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        leading: const BackButton(),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Text(
            '$title\n\nयस पेजमा वास्तविक सेवा सञ्चालनका लागि '
            'Registration र Secure Backend जोडिनेछ।',
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 19),
          ),
        ),
      ),
    );
  }
}

// ================= ACROSS AI =================

class AiPage extends StatefulWidget {
  const AiPage({super.key});

  @override
  State<AiPage> createState() => _AiPageState();
}

class _AiPageState extends State<AiPage> {
  final controller = TextEditingController();
  final messages = <String>[];

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Across AI'),
        leading: const BackButton(),
      ),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              'ACROSS AI ASSISTANT',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: messages.isEmpty
                ? const Center(
                    child: Text('Welcome to Across AI'),
                  )
                : ListView(
                    padding: const EdgeInsets.all(12),
                    children: messages.map((m) {
                      return Align(
                        alignment: Alignment.centerRight,
                        child: Card(
                          color: lightBlue,
                          child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: Text(m),
                          ),
                        ),
                      );
                    }).toList(),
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
                      hintText: 'Message Across AI...',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.send, color: blue),
                  onPressed: () {
                    if (controller.text.trim().isNotEmpty) {
                      setState(() {
                        messages.add(controller.text.trim());
                        controller.clear();
                      });
                    }
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
