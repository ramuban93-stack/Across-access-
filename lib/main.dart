import 'package:flutter/material.dart';

void main() => runApp(const AcrossAccessApp());

const blue = Color(0xFF1877F2);
const darkBlue = Color(0xFF123B70);
const lightBlue = Color(0xFFEAF3FF);
const pageBg = Color(0xFFF6F9FF);

class AcrossAccessApp extends StatelessWidget {
  const AcrossAccessApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Across Access',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: blue),
        scaffoldBackgroundColor: pageBg,
        appBarTheme: const AppBarTheme(
          backgroundColor: blue,
          foregroundColor: Colors.white,
          centerTitle: false,
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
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

  final labels = const [
    'Payment',
    'Across AI',
    'Health',
    'Accountant',
  ];

  final icons = const [
    Icons.account_balance_wallet,
    Icons.smart_toy,
    Icons.health_and_safety,
    Icons.calculate,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'ACROSS ACCESS',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            letterSpacing: 1,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: () => showAboutDialog(
              context: context,
              applicationName: 'Across Access',
              applicationVersion: '1.1 Demo',
              applicationLegalese:
                  'One platform, many possibilities.\nCreated by Ramu Ban',
            ),
          ),
        ],
      ),
      body: IndexedStack(
        index: selected,
        children: pages,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selected,
        onDestinationSelected: (i) {
          setState(() => selected = i);
        },
        destinations: List.generate(
          4,
          (i) => NavigationDestination(
            icon: Icon(icons[i]),
            label: labels[i],
          ),
        ),
      ),
    );
  }
}

Widget sectionTitle(String title, {String? subtitle}) => Padding(
  padding: const EdgeInsets.only(top: 12, bottom: 10),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        title,
        style: const TextStyle(
          color: darkBlue,
          fontSize: 21,
          fontWeight: FontWeight.bold,
        ),
      ),
      if (subtitle != null) ...[
        const SizedBox(height: 4),
        Text(
          subtitle,
          style: const TextStyle(color: Colors.black54),
        ),
      ],
    ],
  ),
);

Widget whiteCard(Widget child) => Card(
  color: Colors.white,
  elevation: 1,
  margin: const EdgeInsets.only(bottom: 12),
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(16),
  ),
  child: Padding(
    padding: const EdgeInsets.all(16),
    child: child,
  ),
);

Widget menuTile(
  BuildContext context,
  String title,
  String subtitle,
  IconData icon,
  VoidCallback onTap,
) => Card(
  color: Colors.white,
  child: ListTile(
    leading: CircleAvatar(
      backgroundColor: lightBlue,
      child: Icon(icon, color: blue),
    ),
    title: Text(
      title,
      style: const TextStyle(fontWeight: FontWeight.w600),
    ),
    subtitle: Text(subtitle),
    trailing: const Icon(Icons.chevron_right),
    onTap: onTap,
  ),
);

String money(double v) => '₹${v.toStringAsFixed(2)}';

void toast(BuildContext context, String text) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text(text)),
  );
}

Widget reportLine(String label, double value) => Padding(
  padding: const EdgeInsets.symmetric(vertical: 6),
  child: Row(
    children: [
      Expanded(child: Text(label)),
      Text(
        money(value),
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
    ],
  ),
);

// =====================================================
// PAYMENT SYSTEM
// =====================================================

class PaymentPage extends StatefulWidget {
  const PaymentPage({super.key});

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  double balance = 10000;

  final transactions = <String>[
    'Demo wallet opened',
  ];

  final nameCtrl = TextEditingController();
  final amountCtrl = TextEditingController();
  final accountCtrl = TextEditingController();

  void openTransaction(String type) {
    nameCtrl.clear();
    amountCtrl.clear();
    accountCtrl.clear();

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text('$type (Demo)'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameCtrl,
                decoration: const InputDecoration(
                  labelText: 'Name / Purpose',
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: amountCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Amount (₹)',
                ),
              ),
              if (type != 'Receive') ...[
                const SizedBox(height: 8),
                TextField(
                  controller: accountCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Receiver / Bank reference',
                  ),
                ),
              ],
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              final amount = double.tryParse(
                amountCtrl.text.trim(),
              );

              if (amount == null || amount <= 0) {
                toast(context, 'Please enter a valid amount');
                return;
              }

              if (type != 'Receive' && amount > balance) {
                toast(context, 'Insufficient demo wallet balance');
                return;
              }

              setState(() {
                if (type == 'Receive') {
                  balance += amount;
                } else {
                  balance -= amount;
                }

                transactions.insert(
                  0,
                  '$type • ${money(amount)} • '
                  '${nameCtrl.text.trim().isEmpty ? 'No description' : nameCtrl.text.trim()}',
                );
              });

              Navigator.pop(dialogContext);
              toast(context, '$type demo transaction added');
            },
            child: const Text('Confirm demo'),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    nameCtrl.dispose();
    amountCtrl.dispose();
    accountCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(16),
    children: [
      sectionTitle(
        'Payment Dashboard',
        subtitle: 'Manage your demo wallet and transaction records',
      ),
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
            const Text(
              'AVAILABLE DEMO BALANCE',
              style: TextStyle(color: Colors.white70),
            ),
            const SizedBox(height: 10),
            Text(
              money(balance),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 31,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Across Access Wallet • Demo account',
              style: TextStyle(color: Colors.white),
            ),
          ],
        ),
      ),
      const SizedBox(height: 14),
      Row(
        children: [
          Expanded(
            child: FilledButton.icon(
              onPressed: () => openTransaction('Send'),
              icon: const Icon(Icons.send),
              label: const Text('Send'),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: FilledButton.icon(
              onPressed: () => openTransaction('Receive'),
              icon: const Icon(Icons.call_received),
              label: const Text('Receive'),
            ),
          ),
        ],
      ),
      const SizedBox(height: 8),
      OutlinedButton.icon(
        onPressed: () => openTransaction('Withdraw'),
        icon: const Icon(Icons.account_balance),
        label: const Text('Withdraw'),
      ),
      sectionTitle('Account Management'),
      whiteCard(
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Wallet ID: AA-DEMO-001'),
            SizedBox(height: 8),
            Text('Account holder: Demo User'),
            SizedBox(height: 8),
            Text('Account status: Demo / Not verified'),
            SizedBox(height: 8),
            Text('Bank connection: Not connected'),
            SizedBox(height: 8),
            Text('KYC status: Not submitted'),
          ],
        ),
      ),
      sectionTitle(
        'Transaction History',
        subtitle: '${transactions.length} demo record(s)',
      ),
      ...transactions.map(
        (t) => Card(
          child: ListTile(
            leading: const Icon(
              Icons.receipt_long,
              color: blue,
            ),
            title: Text(t),
            subtitle: const Text('Local demo record'),
          ),
        ),
      ),
      whiteCard(
        const Text(
          'Important: This wallet does not move real money. '
          'Send, Receive and Withdraw only change the demo balance '
          'on this screen. Real payments require a regulated payment '
          'provider, secure server, user verification, fraud controls '
          'and proper legal compliance. Never enter real banking '
          'passwords or OTPs in this demo.',
        ),
      ),
    ],
  );
}

// =====================================================
// ACROSS AI
// =====================================================

class AIPage extends StatefulWidget {
  const AIPage({super.key});

  @override
  State<AIPage> createState() => _AIPageState();
}

class _AIPageState extends State<AIPage> {
  final input = TextEditingController();
  final scroll = ScrollController();

  final messages = <Map<String, String>>[
    {
      'role': 'Across AI',
      'text':
          'नमस्कार! म Across AI Demo हुँ। तपाईं आफ्नो प्रश्न लेख्न सक्नुहुन्छ। '
          'वास्तविक AI उत्तरका लागि सुरक्षित backend र AI API जोड्नुपर्छ।',
    },
  ];

  void send() {
    final q = input.text.trim();

    if (q.isEmpty) return;

    setState(() {
      messages.add({
        'role': 'You',
        'text': q,
      });

      messages.add({
        'role': 'Across AI Demo',
        'text':
            'तपाईंको प्रश्न प्राप्त भयो: "$q"\n\n'
            'यो अहिले Demo Chat हो। वास्तविक AI उत्तर, नेपाली/हिन्दी/अंग्रेजी '
            'भाषा र chat history सक्रिय गर्न Phase 2 मा सुरक्षित AI backend जोडिनेछ।',
      });
    });

    input.clear();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (scroll.hasClients) {
        scroll.animateTo(
          scroll.position.maxScrollExtent,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  void dispose() {
    input.dispose();
    scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Column(
    children: [
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            sectionTitle(
              'Across AI',
              subtitle: 'One intelligent assistant for many possibilities',
            ),
            whiteCard(
              const Row(
                children: [
                  CircleAvatar(
                    radius: 25,
                    backgroundColor: lightBlue,
                    child: Icon(
                      Icons.smart_toy,
                      color: blue,
                      size: 28,
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Across AI Assistant',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text(
                          'Demo mode • API not connected',
                          style: TextStyle(color: Colors.black54),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      Expanded(
        child: ListView.builder(
          controller: scroll,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          itemCount: messages.length,
          itemBuilder: (context, i) {
            final item = messages[i];
            final user = item['role'] == 'You';

            return Align(
              alignment: user
                  ? Alignment.centerRight
                  : Alignment.centerLeft,
              child: Container(
                constraints: const BoxConstraints(
                  maxWidth: 310,
                ),
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.all(13),
                decoration: BoxDecoration(
                  color: user ? lightBlue : Colors.white,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item['role']!,
                      style: const TextStyle(
                        color: darkBlue,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(item['text']!),
                  ],
                ),
              ),
            );
          },
        ),
      ),
      SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: input,
                  minLines: 1,
                  maxLines: 4,
                  decoration: const InputDecoration(
                    hintText: 'Ask Across AI...',
                    border: OutlineInputBorder(),
                  ),
                  onSubmitted: (_) => send(),
                ),
              ),
              IconButton(
                onPressed: send,
                icon: const Icon(
                  Icons.send,
                  color: blue,
                  size: 28,
                ),
              ),
            ],
          ),
        ),
      ),
    ],
  );
}

// =====================================================
// HEALTH SYSTEM
// =====================================================

class HealthInfo {
  final String name;
  final String about;
  final String symptoms;
  final String tests;
  final String care;
  final String medicines;

  const HealthInfo(
    this.name,
    this.about,
    this.symptoms,
    this.tests,
    this.care,
    this.medicines,
  );
}

const diseaseNames = <String>[
  'Common Cold',
  'Influenza (Flu)',
  'COVID-19',
  'Pneumonia',
  'Tuberculosis',
  'Asthma',
  'Bronchitis',
  'COPD',
  'Sinusitis',
  'Allergic Rhinitis',
  'Hypertension',
  'Low Blood Pressure',
  'Heart Disease',
  'Heart Attack',
  'Stroke',
  'Diabetes Type 1',
  'Diabetes Type 2',
  'Hypoglycemia',
  'Obesity',
  'High Cholesterol',
  'Anemia',
  'Iron Deficiency',
  'Thalassemia',
  'Dengue',
  'Malaria',
  'Typhoid',
  'Cholera',
  'Diarrhea',
  'Constipation',
  'Food Poisoning',
  'Gastritis',
  'Acid Reflux',
  'Peptic Ulcer',
  'Appendicitis',
  'Hepatitis A',
  'Hepatitis B',
  'Hepatitis C',
  'Jaundice',
  'Fatty Liver',
  'Kidney Stones',
  'Chronic Kidney Disease',
  'Urinary Tract Infection',
  'Urinary Incontinence',
  'Migraine',
  'Tension Headache',
  'Epilepsy',
  'Meningitis',
  'Parkinson Disease',
  'Alzheimer Disease',
  'Depression',
  'Anxiety Disorder',
  'Insomnia',
  'Bipolar Disorder',
  'Schizophrenia',
  'Arthritis',
  'Osteoarthritis',
  'Rheumatoid Arthritis',
  'Osteoporosis',
  'Back Pain',
  'Sciatica',
  'Gout',
  'Skin Allergy',
  'Eczema',
  'Psoriasis',
  'Acne',
  'Ringworm',
  'Scabies',
  'Chickenpox',
  'Measles',
  'Mumps',
  'Rubella',
  'Conjunctivitis',
  'Cataract',
  'Glaucoma',
  'Dental Caries',
  'Gum Disease',
  'Ear Infection',
  'Tonsillitis',
  'Thyroid Disease',
  'Hypothyroidism',
  'Hyperthyroidism',
  'PCOS',
  'Endometriosis',
  'Menstrual Disorders',
  'Urinary Stones',
  'Prostate Enlargement',
  'Pregnancy Complications',
  'Piles',
  'Anal Fissure',
  'Hernia',
  'Varicose Veins',
  'Cancer',
  'Breast Cancer',
  'Lung Cancer',
  'Colorectal Cancer',
  'Leukemia',
  'Sepsis',
  'Snake Bite',
  'Heat Stroke',
];

HealthInfo healthInfo(String name) {
  final n = name.toLowerCase();

  if (name == 'Snake Bite') {
    return const HealthInfo(
      'Snake Bite',
      'सर्पदंश जीवन जोखिमपूर्ण आपतकालीन अवस्था हुन सक्छ।',
      'दंशको चिनो, दुखाइ वा सुन्निनु हुन सक्छ; कहिलेकाहीँ सुरुमा लक्षण कम देखिन सक्छ।',
      'अस्पतालमा शारीरिक परीक्षण, रगत जम्ने परीक्षण तथा आवश्यक निगरानी।',
      'तुरुन्त अस्पताल/आपतकालीन सेवा जानुहोस्। बिरामीलाई शान्त र स्थिर राख्नुहोस्। '
          'घाउ काट्ने, विष चुस्ने, बरफ वा कसिलो tourniquet नलगाउनुहोस्।',
      'Antivenom आवश्यक पर्न सक्छ र अस्पतालमा चिकित्सकले मात्र दिन्छन्।',
    );
  }

  if (name == 'Heat Stroke') {
    return const HealthInfo(
      'Heat Stroke',
      'शरीरको तापक्रम अत्यधिक बढेर हुने गम्भीर आपतकाल।',
      'अत्यधिक तातो शरीर, अलमल, बेहोसी, दौरा वा कमजोरी।',
      'तापक्रम, चेतनास्तर र अंगको कार्यसम्बन्धी अस्पताल परीक्षण।',
      'तुरुन्त emergency सेवा बोलाउनुहोस्; छायाँ/चिसो ठाउँमा लैजानुहोस् र '
          'चिस्याउन सुरु गर्नुहोस्। बेहोस व्यक्तिलाई मुखबाट केही नदिनुहोस्।',
      'औषधि होइन, तत्काल शरीर चिस्याउने उपचार र अस्पतालको निगरानी मुख्य हुन्छ।',
    );
  }

  if (n.contains('heart attack') ||
      n == 'stroke' ||
      n == 'sepsis' ||
      n == 'meningitis') {
    return HealthInfo(
      name,
      '$name गम्भीर हुन सक्ने अवस्था हो र छिटो चिकित्सकीय मूल्याङ्कन आवश्यक हुन्छ।',
      'अचानक वा तीव्र छाती दुखाइ, सास फेर्न गाह्रो, बेहोसी, एकातिर कमजोरी, '
          'उच्च ज्वरो वा तीव्र बिग्रँदो अवस्था हुन सक्छ।',
      'Emergency assessment, vital signs र चिकित्सकले छानेका ECG, imaging वा blood tests।',
      'लक्षण देखिए तुरुन्त emergency सेवा लिनुहोस्। घरमै उपचार गरेर समय नखेर फाल्नुहोस्।',
      'उपचार कारणअनुसार अस्पतालमा हुन्छ; औषधि चिकित्सकले मात्र छान्छन्।',
    );
  }

  if (n.contains('diabetes') || n.contains('hypoglycemia')) {
    return HealthInfo(
      name,
      'रगतमा glucose नियमनसँग सम्बन्धित अवस्था।',
      'धेरै तिर्खा, बारम्बार पिसाब, थकान वा धमिलो दृष्टि हुन सक्छ। '
          'Low glucose मा पसिना, कम्पन, भोक वा अलमल हुन सक्छ।',
      'Blood glucose र HbA1c; आवश्यकताअनुसार थप परीक्षण।',
      'नियमित स्वास्थ्य जाँच, व्यक्तिगत भोजन/गतिविधि योजना र चिकित्सकको follow-up। '
          'बेहोसी वा दौरा भए emergency सेवा लिनुहोस्।',
      'Insulin वा अन्य glucose-control औषधि केही अवस्थामा प्रयोग हुन्छन्; '
          'औषधि र मात्रा चिकित्सकले निर्धारण गर्नुपर्छ।',
    );
  }

  if (n.contains('hypertension') ||
      n.contains('pressure') ||
      n.contains('cholesterol')) {
    return HealthInfo(
      name,
      '$name रक्तनली तथा मुटुको जोखिमसँग सम्बन्धित हुन सक्छ।',
      'कहिलेकाहीँ कुनै लक्षण हुँदैन; टाउको दुखाइ वा चक्कर अन्य कारणले पनि हुन सक्छ।',
      'सही तरिकाले दोहोर्‍याइएको blood pressure वा lipid profile जस्ता परीक्षण।',
      'नियमित जाँच, नुन/आहार व्यवस्थापन, शारीरिक गतिविधि र चिकित्सकको सल्लाह।',
      'आवश्यक भए चिकित्सकले antihypertensive वा lipid-lowering औषधि छान्छन्।',
    );
  }

  if (n.contains('cancer') || n == 'leukemia') {
    return HealthInfo(
      name,
      '$name शरीरका कोषहरूको असामान्य वृद्धि सम्बन्धी रोगहरूको समूह हो।',
      'गाँठो, अस्पष्ट तौल घट्नु, असामान्य रक्तस्राव वा लामो समयको लक्षण हुन सक्छ; '
          'लक्षणले मात्र क्यान्सर पुष्टि हुँदैन।',
      'Clinical assessment, imaging, laboratory tests र आवश्यक भए biopsy।',
      'विशेषज्ञबाट छिटो मूल्याङ्कन र निदानअनुसार उपचार योजना।',
      'उपचारमा surgery, chemotherapy, radiotherapy वा targeted treatment पर्न सक्छ; '
          'कुन उपचार चाहिन्छ विशेषज्ञले निर्धारण गर्छन्।',
    );
  }

  if (n.contains('asthma') ||
      n.contains('copd') ||
      n.contains('pneumonia') ||
      n.contains('bronch') ||
      n.contains('tuberculosis') ||
      n.contains('cold') ||
      n.contains('flu') ||
      n.contains('covid') ||
      n.contains('sinus') ||
      n.contains('rhinitis')) {
    return HealthInfo(
      name,
      '$name श्वासप्रश्वास प्रणालीसँग सम्बन्धित अवस्था हो।',
      'खोकी, ज्वरो, नाक बन्द, घरघराहट वा सास फेर्न गाह्रो हुन सक्छ; '
          'सबै लक्षण सबैमा हुँदैनन्।',
      'Clinical examination, oxygen level र आवश्यकताअनुसार chest imaging वा infection tests।',
      'आराम, तरल पदार्थ र संक्रमण नियन्त्रणसम्बन्धी सल्लाह; सास गाह्रो भए तुरुन्त जाँच।',
      'कारणअनुसार inhaler, antimicrobial वा अन्य उपचार आवश्यक हुन सक्छ; '
          'औषधि चिकित्सकले मात्र निर्धारण गर्छन्।',
    );
  }

  if (n.contains('kidney') ||
      n.contains('urinary') ||
      n.contains('stone')) {
    return HealthInfo(
      name,
      'मिर्गौला वा पिसाब प्रणालीसँग सम्बन्धित अवस्था।',
      'पिसाब पोल्ने, ढाड/कम्मर दुख्ने, रगत देखिने, सुन्निने वा पिसाबको मात्रा बदलिन सक्छ।',
      'Urine test, kidney function blood tests र आवश्यकताअनुसार ultrasound/imaging।',
      'कारण पत्ता लगाउन स्वास्थ्यकर्मीबाट जाँच गराउनुहोस्; ज्वरोसहित कम्मर दुखेमा छिटो जाँच।',
      'Antibiotic वा pain-control लगायत उपचार कारण र परीक्षणअनुसार चिकित्सकले छान्छन्।',
    );
  }

  if (n.contains('depression') ||
      n.contains('anxiety') ||
      n.contains('bipolar') ||
      n.contains('schizophrenia') ||
      n.contains('insomnia') ||
      n.contains('alzheimer') ||
      n.contains('parkinson') ||
      n.contains('epilepsy') ||
      n.contains('migraine') ||
      n.contains('headache')) {
    return HealthInfo(
      name,
      'यो स्नायु प्रणाली वा मानसिक स्वास्थ्यसँग सम्बन्धित अवस्था हुन सक्छ।',
      'निद्रा, मनोदशा, स्मरणशक्ति, टाउको दुखाइ वा दैनिक काममा असर पर्न सक्छ। '
          'लक्षणको प्रकार र गम्भीरता व्यक्तिअनुसार फरक हुन्छ।',
      'विस्तृत इतिहास, शारीरिक/मानसिक मूल्याङ्कन र आवश्यकताअनुसार थप परीक्षण।',
      'डाक्टर वा मानसिक स्वास्थ्य विशेषज्ञसँग कुरा गर्नुहोस्। आफूलाई वा अरूलाई '
          'हानि हुने तत्काल जोखिम भए emergency सहायता लिनुहोस्।',
      'Counselling, therapy वा औषधि आवश्यक हुन सक्छ; विशेषज्ञले व्यक्तिगत योजना बनाउँछन्।',
    );
  }

  if (n.contains('pregnancy') ||
      n.contains('pcos') ||
      n.contains('menstrual') ||
      n.contains('endometriosis')) {
    return HealthInfo(
      name,
      'प्रजनन तथा महिला स्वास्थ्यसँग सम्बन्धित अवस्था।',
      'पेट/कम्मर दुखाइ, महिनावारी परिवर्तन, असामान्य रक्तस्राव वा गर्भावस्थासम्बन्धी समस्या हुन सक्छ।',
      'Medical history, pregnancy test, ultrasound वा hormone tests आवश्यक हुन सक्छ।',
      'स्त्रीरोग विशेषज्ञ वा योग्य स्वास्थ्यकर्मीसँग जाँच गराउनुहोस्। '
          'गर्भावस्थामा धेरै रक्तस्राव वा तीव्र दुखाइ emergency हो।',
      'उपचार उमेर, गर्भावस्था, कारण र परीक्षणअनुसार फरक हुन्छ; आफैं औषधि नलिनुहोस्।',
    );
  }

  if (n.contains('skin') ||
      n.contains('eczema') ||
      n.contains('psoriasis') ||
      n.contains('acne') ||
      n.contains('ringworm') ||
      n.contains('scabies')) {
    return HealthInfo(
      name,
      'छालासँग सम्बन्धित अवस्था; संक्रमण, एलर्जी वा दीर्घ सूजन कारण हुन सक्छ।',
      'रातोपन, चिलाउने, दाना, खप्की वा छालामा परिवर्तन देखिन सक्छ।',
      'छालाको परीक्षण; आवश्यकताअनुसार skin scraping वा अन्य परीक्षण।',
      'छाला सफा राख्नुहोस्, साझा तौलिया/कपडा प्रयोग नगर्नुहोस् र फैलिँदै गएमा जाँच गराउनुहोस्।',
      'Antifungal, anti-inflammatory वा अन्य औषधि कारणअनुसार चिकित्सकले सिफारिस गर्छन्।',
    );
  }

  return HealthInfo(
    name,
    '$name का कारण र गम्भीरता व्यक्तिअनुसार फरक हुन सक्छन्। '
        'सही निदानका लागि स्वास्थ्यकर्मीको मूल्याङ्कन आवश्यक हुन्छ।',
    'सम्भावित लक्षणमा दुखाइ, थकान, ज्वरो, सुन्निनु वा दैनिक गतिविधिमा असर पर्न सक्छ; '
        'यी लक्षण यस रोगका लागि मात्र विशिष्ट होइनन्।',
    'इतिहास र शारीरिक परीक्षणपछि चिकित्सकले आवश्यक blood, urine, imaging वा अन्य परीक्षण छान्न सक्छन्।',
    'लक्षण नयाँ, लगातार वा बढ्दो भए योग्य चिकित्सकसँग भेट्नुहोस्। '
        'गम्भीर लक्षणमा emergency सेवा लिनुहोस्।',
    'उपचार रोगको पुष्टि, उमेर, एलर्जी, गर्भावस्था र अन्य औषधिअनुसार फरक हुन्छ। '
        'औषधि सुरु वा बन्द गर्नुअघि चिकित्सक/फार्मासिस्टसँग सल्लाह लिनुहोस्।',
  );
}

class HealthPage extends StatefulWidget {
  const HealthPage({super.key});

  @override
  State<HealthPage> createState() => _HealthPageState();
}

class _HealthPageState extends State<HealthPage> {
  final search = TextEditingController();
  final patient = TextEditingController();
  final phone = TextEditingController();
  final reason = TextEditingController();

  final requests = <String>[];

  List<String> get filtered => diseaseNames
      .where(
        (d) => d.toLowerCase().contains(
          search.text.trim().toLowerCase(),
        ),
      )
      .toList();

  void showDisease(String name) {
    final info = healthInfo(name);

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(info.name),
        content: SizedBox(
          width: double.maxFinite,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                _healthPart('ABOUT', info.about),
                _healthPart('POSSIBLE SYMPTOMS', info.symptoms),
                _healthPart('TESTS / DIAGNOSIS', info.tests),
                _healthPart('CARE / TREATMENT', info.care),
                _healthPart('MEDICINE INFORMATION', info.medicines),
                const Text(
                  'Safety: यो सामान्य शैक्षिक जानकारी हो, निदान वा prescription होइन। '
                  'लक्षणले मात्र रोग पुष्टि हुँदैन। व्यक्तिगत उपचारका लागि चिकित्सकसँग भेट्नुहोस्।',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
              ],
            ),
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

  Widget _healthPart(String title, String body) => Padding(
    padding: const EdgeInsets.only(bottom: 13),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: darkBlue,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(body),
      ],
    ),
  );

  void appointment() {
    patient.clear();
    phone.clear();
    reason.clear();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Doctor Appointment Request'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: patient,
                decoration: const InputDecoration(
                  labelText: 'Patient name',
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: phone,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(
                  labelText: 'Phone number',
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: reason,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Reason / symptoms',
                ),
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
              if (patient.text.trim().isEmpty ||
                  phone.text.trim().isEmpty) {
                toast(context, 'Name and phone are required');
                return;
              }

              setState(() {
                requests.insert(
                  0,
                  '${patient.text.trim()} • '
                  '${phone.text.trim()} • ${reason.text.trim()}',
                );
              });

              Navigator.pop(ctx);
              toast(
                context,
                'Demo request saved on this screen; no doctor booked.',
              );
            },
            child: const Text('Save Demo Request'),
          ),
        ],
      ),
    );
  }

  void emergency() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Emergency Information'),
        content: const Text(
          'छाती दुख्ने, सास फेर्न अत्यधिक गाह्रो, अनुहार/हात/खुट्टाको '
          'अचानक एकातिर कमजोरी, बेहोसी, दौरा, धेरै रक्तस्राव, विष सेवन, '
          'सर्पदंश वा heat stroke भए तुरुन्त स्थानीय emergency सेवा '
          'वा नजिकको अस्पताल जानुहोस्। यो एप emergency सेवा होइन।',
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

  @override
  void dispose() {
    search.dispose();
    patient.dispose();
    phone.dispose();
    reason.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(16),
    children: [
      sectionTitle(
        'Health Dashboard',
        subtitle: 'Health information, doctor request and emergency guidance',
      ),
      Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: blue,
          borderRadius: BorderRadius.circular(18),
        ),
        child: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              Icons.health_and_safety,
              color: Colors.white,
              size: 36,
            ),
            SizedBox(height: 8),
            Text(
              'YOUR HEALTH MATTERS',
              style: TextStyle(
                color: Colors.white,
                fontSize: 21,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              'Learn • Understand • Seek professional care',
              style: TextStyle(color: Colors.white),
            ),
          ],
        ),
      ),
      const SizedBox(height: 12),
      menuTile(
        context,
        'Doctor Dashboard',
        'Create a local demo appointment request',
        Icons.medical_services,
        appointment,
      ),
      menuTile(
        context,
        'Emergency Information',
        'Recognise situations needing urgent care',
        Icons.emergency,
        emergency,
      ),
      if (requests.isNotEmpty) ...[
        sectionTitle('Appointment Requests (Demo)'),
        ...requests.map(
          (r) => Card(
            child: ListTile(
              leading: const Icon(
                Icons.event_note,
                color: blue,
              ),
              title: Text(r),
            ),
          ),
        ),
      ],
      sectionTitle(
        'Health Information',
        subtitle:
            '${diseaseNames.length} topics • Search and open each topic',
      ),
      TextField(
        controller: search,
        decoration: const InputDecoration(
          hintText: 'Search disease / health topic',
          prefixIcon: Icon(Icons.search),
        ),
        onChanged: (_) => setState(() {}),
      ),
      const SizedBox(height: 8),
      ...filtered.map(
        (d) => Card(
          child: ListTile(
            leading: const CircleAvatar(
              backgroundColor: lightBlue,
              child: Icon(
                Icons.health_and_safety,
                color: blue,
              ),
            ),
            title: Text(d),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => showDisease(d),
          ),
        ),
      ),
      whiteCard(
        const Text(
          'Medical safety notice: यस एपका विवरण सामान्य शिक्षा हुन्। '
          'रोगको निदान, औषधि छनोट वा मात्रा निर्धारण गर्दैनन्। यहाँ देखिएका '
          'औषधि वर्ग/उदाहरण पनि व्यक्तिगत prescription होइनन्। बच्चा, गर्भवती, '
          'वृद्ध वा दीर्घरोगीमा विशेषज्ञको सल्लाह अनिवार्य हुन्छ।',
        ),
      ),
    ],
  );
}

// =====================================================
// ACCOUNTANT MANAGEMENT
// =====================================================

class JournalEntry {
  final DateTime date;
  final String description;
  final String debit;
  final String credit;
  final double amount;

  const JournalEntry({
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
  final entries = <JournalEntry>[];

  final desc = TextEditingController();
  final amount = TextEditingController();

  final accounts = const [
    'Cash',
    'Bank',
    'Accounts Receivable',
    'Equipment',
    'Inventory',
    'Accounts Payable',
    'Loan Payable',
    'Capital',
    'Sales',
    'Service Income',
    'Other Income',
    'Purchase',
    'Rent Expense',
    'Salary Expense',
    'Electricity Expense',
    'Transport Expense',
    'Other Expense',
  ];

  String kind = 'Income';
  String method = 'Cash';
  String category = 'Service Income';

  double debit(String account) => entries
      .where((e) => e.debit == account)
      .fold(0.0, (s, e) => s + e.amount);

  double credit(String account) => entries
      .where((e) => e.credit == account)
      .fold(0.0, (s, e) => s + e.amount);

  double balance(String account) => debit(account) - credit(account);

  double get debitTotal =>
      entries.fold(0.0, (s, e) => s + e.amount);

  double get creditTotal =>
      entries.fold(0.0, (s, e) => s + e.amount);

  double get income => [
    'Sales',
    'Service Income',
    'Other Income',
  ].fold(
    0.0,
    (s, a) => s + credit(a) - debit(a),
  );

  double get expenses => [
    'Purchase',
    'Rent Expense',
    'Salary Expense',
    'Electricity Expense',
    'Transport Expense',
    'Other Expense',
  ].fold(
    0.0,
    (s, a) => s + debit(a) - credit(a),
  );

  double get profit => income - expenses;

  double get cash => balance('Cash');

  double get bank => balance('Bank');

  void addEntry() {
    desc.clear();
    amount.clear();

    kind = 'Income';
    method = 'Cash';
    category = 'Service Income';

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialog) => AlertDialog(
          title: const Text('Add Income / Expense'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                DropdownButtonFormField<String>(
                  value: kind,
                  decoration: const InputDecoration(
                    labelText: 'Entry type',
                  ),
                  items: const [
                    DropdownMenuItem(
                      value: 'Income',
                      child: Text('Income'),
                    ),
                    DropdownMenuItem(
                      value: 'Expense',
                      child: Text('Expense'),
                    ),
                  ],
                  onChanged: (v) {
                    setDialog(() {
                      kind = v ?? 'Income';
                      category = kind == 'Income'
                          ? 'Service Income'
                          : 'Rent Expense';
                    });
                  },
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: desc,
                  decoration: const InputDecoration(
                    labelText: 'Description',
                  ),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: amount,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Amount (₹)',
                  ),
                ),
                const SizedBox(height: 8),
                DropdownButtonFormField<String>(
                  value: category,
                  decoration: const InputDecoration(
                    labelText: 'Category',
                  ),
                  items: (kind == 'Income'
                          ? const [
                              'Sales',
                              'Service Income',
                              'Other Income',
                            ]
                          : const [
                              'Purchase',
                              'Rent Expense',
                              'Salary Expense',
                              'Electricity Expense',
                              'Transport Expense',
                              'Other Expense',
                            ])
                      .map(
                        (a) => DropdownMenuItem(
                          value: a,
                          child: Text(a),
                        ),
                      )
                      .toList(),
                  onChanged: (v) {
                    setDialog(() {
                      category = v ?? category;
                    });
                  },
                ),
                const SizedBox(height: 8),
                DropdownButtonFormField<String>(
                  value: method,
                  decoration: const InputDecoration(
                    labelText: 'Paid / received through',
                  ),
                  items: const [
                    DropdownMenuItem(
                      value: 'Cash',
                      child: Text('Cash'),
                    ),
                    DropdownMenuItem(
                      value: 'Bank',
                      child: Text('Bank'),
                    ),
                  ],
                  onChanged: (v) {
                    setDialog(() {
                      method = v ?? 'Cash';
                    });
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
                final v = double.tryParse(amount.text.trim());

                if (v == null || v <= 0) {
                  toast(context, 'Enter a valid positive amount');
                  return;
                }

                final description = desc.text.trim().isEmpty
                    ? category
                    : desc.text.trim();

                setState(() {
                  if (kind == 'Income') {
                    entries.add(
                      JournalEntry(
                        date: DateTime.now(),
                        description: description,
                        debit: method,
                        credit: category,
                        amount: v,
                      ),
                    );
                  } else {
                    entries.add(
                      JournalEntry(
                        date: DateTime.now(),
                        description: description,
                        debit: category,
                        credit: method,
                        amount: v,
                      ),
                    );
                  }
                });

                Navigator.pop(ctx);
                toast(context, 'Accounting entry saved');
              },
              child: const Text('Save Entry'),
            ),
          ],
        ),
      ),
    );
  }

  void report(String title, Widget child) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ReportPage(
          title: title,
          child: child,
        ),
      ),
    );
  }

  Widget ledger() => Column(
    children: accounts.map((a) {
      final dr = debit(a);
      final cr = credit(a);
      final bal = dr - cr;

      return whiteCard(
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              a,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            reportLine('Debit total', dr),
            reportLine('Credit total', cr),
            reportLine(
              bal >= 0
                  ? 'Closing debit balance'
                  : 'Closing credit balance',
              bal.abs(),
            ),
          ],
        ),
      );
    }).toList(),
  );

  Widget journal() => entries.isEmpty
      ? const Padding(
          padding: EdgeInsets.all(18),
          child: Text(
            'No entries yet. Add your first income or expense.',
          ),
        )
      : Column(
          children: entries.reversed.map((e) {
            return whiteCard(
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    e.description,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    '${e.date.year}-'
                    '${e.date.month.toString().padLeft(2, '0')}-'
                    '${e.date.day.toString().padLeft(2, '0')}',
                  ),
                  const SizedBox(height: 5),
                  Text('Debit: ${e.debit}'),
                  Text('Credit: ${e.credit}'),
                  Text('Amount: ${money(e.amount)}'),
                ],
              ),
            );
          }).toList(),
        );

  Widget trialBalance() => Column(
    children: [
      ...accounts.map((a) {
        final b = balance(a);

        return ListTile(
          title: Text(a),
          trailing: Text(
            b >= 0
                ? 'Dr ${money(b)}'
                : 'Cr ${money(b.abs())}',
          ),
        );
      }),
      const Divider(),
      reportLine('Total debits (journal)', debitTotal),
      reportLine('Total credits (journal)', creditTotal),
      reportLine(
        'Trial balance difference',
        (debitTotal - creditTotal).abs(),
      ),
    ],
  );

  Widget cashBook() => Column(
    children: [
      reportLine('Cash received', debit('Cash')),
      reportLine('Cash paid', credit('Cash')),
      reportLine('Cash balance', cash),
      const Divider(),
      reportLine('Bank received', debit('Bank')),
      reportLine('Bank paid', credit('Bank')),
      reportLine('Bank balance', bank),
    ],
  );

  Widget profitLoss() => Column(
    children: [
      ...[
        'Sales',
        'Service Income',
        'Other Income',
      ].map(
        (a) => reportLine(
          a,
          credit(a) - debit(a),
        ),
      ),
      reportLine('Total income', income),
      const Divider(),
      ...[
        'Purchase',
        'Rent Expense',
        'Salary Expense',
        'Electricity Expense',
        'Transport Expense',
        'Other Expense',
      ].map(
        (a) => reportLine(
          a,
          debit(a) - credit(a),
        ),
      ),
      reportLine('Total expenses', expenses),
      const Divider(),
      reportLine('Net profit / (loss)', profit),
    ],
  );

  Widget balanceSheet() {
    final assets = [
      'Cash',
      'Bank',
      'Accounts Receivable',
      'Equipment',
      'Inventory',
    ].fold(
      0.0,
      (s, a) => s + balance(a),
    );

    final liabilities = [
      'Accounts Payable',
      'Loan Payable',
    ].fold(
      0.0,
      (s, a) => s - balance(a),
    );

    final capital = credit('Capital') - debit('Capital');

    return Column(
      children: [
        sectionTitle('Assets'),
        ...[
          'Cash',
          'Bank',
          'Accounts Receivable',
          'Equipment',
          'Inventory',
        ].map(
          (a) => reportLine(a, balance(a)),
        ),
        reportLine('Total assets', assets),
        const Divider(),
        sectionTitle('Liabilities'),
        ...[
          'Accounts Payable',
          'Loan Payable',
        ].map(
          (a) => reportLine(a, -balance(a)),
        ),
        reportLine('Total liabilities', liabilities),
        const Divider(),
        sectionTitle('Owner Equity'),
        reportLine('Capital', capital),
        reportLine('Current period profit / loss', profit),
        reportLine('Total equity', capital + profit),
        const Divider(),
        reportLine(
          'Liabilities + equity',
          liabilities + capital + profit,
        ),
        reportLine(
          'Balance check (assets - L&E)',
          assets - liabilities - capital - profit,
        ),
      ],
    );
  }

  @override
  void dispose() {
    desc.dispose();
    amount.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(16),
    children: [
      sectionTitle(
        'Accountant Management',
        subtitle: 'Business accounts and financial reports',
      ),
      Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: darkBlue,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'NET PROFIT / (LOSS)',
              style: TextStyle(color: Colors.white70),
            ),
            const SizedBox(height: 8),
            Text(
              money(profit),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 29,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Cash ${money(cash)}  •  Bank ${money(bank)}',
              style: const TextStyle(color: Colors.white),
            ),
          ],
        ),
      ),
      const SizedBox(height: 12),
      FilledButton.icon(
        onPressed: addEntry,
        icon: const Icon(Icons.add),
        label: const Text('Add Income / Expense'),
      ),
      sectionTitle('Accounting Reports'),
      menuTile(
        context,
        'Journal',
        'Date-wise debit and credit entries',
        Icons.menu_book,
        () => report('Journal', journal()),
      ),
      menuTile(
        context,
        'Ledger',
        'Account-wise debit and credit balances',
        Icons.book,
        () => report('Ledger', ledger()),
      ),
      menuTile(
        context,
        'Trial Balance',
        'Check debit and credit totals',
        Icons.balance,
        () => report('Trial Balance', trialBalance()),
      ),
      menuTile(
        context,
        'Cash Book',
        'Cash and bank movement',
        Icons.payments,
        () => report('Cash Book', cashBook()),
      ),
      menuTile(
        context,
        'Profit & Loss',
        'Income, expenses and net result',
        Icons.trending_up,
        () => report('Profit & Loss', profitLoss()),
      ),
      menuTile(
        context,
        'Balance Sheet',
        'Assets, liabilities and equity',
        Icons.account_balance,
        () => report('Balance Sheet', balanceSheet()),
      ),
      sectionTitle('Recent Journal Entries'),
      journal(),
      whiteCard(
        const Text(
          'Accounting note: Income entries debit Cash/Bank and credit the selected '
          'income account. Expense entries debit the selected expense account and '
          'credit Cash/Bank. This is a basic cash/bank bookkeeping demo, not a full '
          'ERP or tax system. Opening balances, tax, depreciation, inventory costing, '
          'adjustments, closing entries and audit controls are not yet included. '
          'Verify records with a qualified accountant before business or tax use.',
        ),
      ),
    ],
  );
}

class ReportPage extends StatelessWidget {
  final String title;
  final Widget child;

  const ReportPage({
    super.key,
    required this.title,
    required this.child,
  });

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: Text(title),
    ),
    body: ListView(
      padding: const EdgeInsets.all(16),
      children: [
        child,
      ],
    ),
  );
}
