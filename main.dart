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
        scaffoldBackgroundColor: const Color(0xFFF5F8FF),
      ),
      home: const HomePage(),
    );
  }
}

// ===================== MODELS =====================

class Product {
  String name, category, description, location, seller, contact, condition, photo;
  double price;

  Product({
    required this.name,
    required this.category,
    required this.description,
    required this.location,
    required this.seller,
    required this.contact,
    required this.condition,
    required this.photo,
    required this.price,
  });
}

class AccountRecord {
  String title, type, date;
  double amount;

  AccountRecord({
    required this.title,
    required this.type,
    required this.date,
    required this.amount,
  });
}

class Lesson {
  String title, description, example, steps;

  Lesson({
    required this.title,
    required this.description,
    required this.example,
    required this.steps,
  });
}

// ===================== DATA =====================

final List<String> services = [
  'Payment System',
  'Across AI',
  'Sales & Marketplace',
  'Accountant',
  'Maps',
  'Financial Education',
  'What Is the World',
  'Income Sources - 100 Ideas',
  'Health Information',
  'Success',
  'Marketplace Knowledge',
];

final List<String> passiveIncomeIdeas = [
  '1. Rental Property',
  '2. Room Rental',
  '3. Parking Rental',
  '4. Digital E-books',
  '5. Online Courses',
  '6. Stock Dividends',
  '7. Index Funds',
  '8. Mutual Funds',
  '9. Bond Investment',
  '10. REIT Investment',
  '11. Print-on-Demand',
  '12. YouTube Videos',
  '13. Blog Website',
  '14. Affiliate Marketing',
  '15. Digital Templates',
  '16. Stock Photography',
  '17. Stock Video Clips',
  '18. Music Licensing',
  '19. Audio Books',
  '20. Podcast',
  '21. Mobile App',
  '22. Software Subscription',
  '23. Website Ads',
  '24. Newsletter',
  '25. Online Membership',
  '26. Paid Community',
  '27. Domain Investing',
  '28. Website Flipping',
  '29. App Flipping',
  '30. Selling Fonts',
  '31. Selling Icons',
  '32. Selling Graphics',
  '33. Selling Presets',
  '34. Selling Wallpapers',
  '35. Selling Notion Templates',
  '36. Selling Excel Templates',
  '37. Selling Canva Templates',
  '38. Selling WordPress Themes',
  '39. WordPress Plugins',
  '40. Shopify Themes',
  '41. Online Store',
  '42. Dropshipping',
  '43. Print Books',
  '44. Kindle Publishing',
  '45. Licensing Artwork',
  '46. Licensing Designs',
  '47. Photography Prints',
  '48. Digital Art',
  '49. Video Courses',
  '50. Mini Courses',
  '51. Educational Website',
  '52. Online Tutoring Library',
  '53. Selling Worksheets',
  '54. Selling Study Notes',
  '55. Selling Research',
  '56. Selling Guides',
  '57. Selling Recipes',
  '58. Food Blog',
  '59. Travel Blog',
  '60. Niche Website',
  '61. SEO Website',
  '62. Newsletter Sponsorship',
  '63. Referral Programs',
  '64. Cashback Programs',
  '65. Peer-to-Peer Lending',
  '66. Small Business Investment',
  '67. Franchise Investment',
  '68. Equipment Rental',
  '69. Vehicle Rental',
  '70. Bike Rental',
  '71. Camera Rental',
  '72. Tool Rental',
  '73. Furniture Rental',
  '74. Storage Rental',
  '75. Vending Machines',
  '76. Self-Service Laundry',
  '77. Automated Car Wash',
  '78. Solar Energy',
  '79. Energy Equipment Rental',
  '80. Farm Land Lease',
  '81. Agricultural Products',
  '82. Tree Farming',
  '83. Fish Farming',
  '84. Beekeeping',
  '85. Livestock Breeding',
  '86. Plant Nursery',
  '87. Seed Production',
  '88. Digital Marketplace',
  '89. SaaS Product',
  '90. AI Tools',
  '91. AI Content Services',
  '92. Online Booking System',
  '93. Online Job Board',
  '94. Online Directory',
  '95. Paid API Service',
  '96. Website Hosting',
  '97. Cloud Storage Service',
  '98. Online Gaming Assets',
  '99. Virtual Products',
  '100. Building a Digital Brand',
];

final List<Lesson> financialLessons = [
  Lesson(
    title: '1. Saving Money',
    description: 'Saving भनेको भविष्यको आवश्यकता पूरा गर्न आजको आम्दानीको '
        'केही भाग छुट्याएर राख्नु हो।',
    example: 'रु 10,000 आम्दानीमा रु 1,000 बचत गर्नुहोस्।',
    steps: 'आम्दानी लेख्नुहोस् → खर्च घटाउनुहोस् → बचत छुट्याउनुहोस् '
        '→ नियमित बचत गर्नुहोस्।',
  ),
  Lesson(
    title: '2. Budget Planning',
    description: 'Budget ले पैसा कहाँबाट आउँछ र कहाँ खर्च हुन्छ भन्ने '
        'पहिल्यै योजना बनाउन सहयोग गर्छ।',
    example: 'आम्दानी रु 20,000: खर्च रु 14,000, बचत रु 3,000, '
        'सीप विकास रु 3,000।',
    steps: 'आम्दानी लेख्नुहोस् → खर्च वर्गीकरण गर्नुहोस् → सीमा तोक्नुहोस् '
        '→ महिनाको अन्त्यमा समीक्षा गर्नुहोस्।',
  ),
  Lesson(
    title: '3. Emergency Fund',
    description: 'अचानक आउने खर्च वा आम्दानी रोकिँदा सहयोग गर्ने '
        'आपतकालीन कोष हो।',
    example: 'औषधि, आकस्मिक यात्रा, काम गुम्दा वा आवश्यक मर्मतमा प्रयोग।',
    steps: 'सानो रकमबाट सुरु गर्नुहोस् → छुट्टै राख्नुहोस् → '
        'बिस्तारै 3-6 महिनाको आवश्यक खर्च बराबर बनाउने लक्ष्य राख्नुहोस्।',
  ),
  Lesson(
    title: '4. Debt Management',
    description: 'ऋणको ब्याज, समय र किस्ता बुझेर जिम्मेवार तरिकाले '
        'ऋण तिर्नु महत्त्वपूर्ण हुन्छ।',
    example: 'उच्च ब्याज ऋणलाई पहिले प्राथमिकता दिएर तिर्ने योजना बनाउनु।',
    steps: 'सबै ऋण लेख्नुहोस् → ब्याज हेर्नुहोस् → किस्ता योजना बनाउनुहोस् '
        '→ नयाँ अनावश्यक ऋण नलिनुहोस्।',
  ),
  Lesson(
    title: '5. Investing Basics',
    description: 'Investment भनेको भविष्यमा मूल्य वा आम्दानी बढ्ने '
        'आशामा पैसा लगाउनु हो। जोखिम पनि हुन्छ।',
    example: 'दीर्घकालीन लगानीमा विविधता र समयले भूमिका खेल्न सक्छ, '
        'तर प्रतिफल निश्चित हुँदैन।',
    steps: 'आफ्नो लक्ष्य बुझ्नुहोस् → जोखिम सिक्नुहोस् → विविधता राख्नुहोस् '
        '→ बुझेर मात्र लगानी गर्नुहोस्।',
  ),
  Lesson(
    title: '6. Compound Growth',
    description: 'मूल रकम र त्यसबाट बनेको प्रतिफलमा फेरि प्रतिफल '
        'आर्जन हुन सक्ने प्रक्रियालाई compound growth भनिन्छ।',
    example: 'बचत/लगानीको प्रतिफल पुनः लगानी गर्दा समयसँग वृद्धि हुन सक्छ।',
    steps: 'नियमितता → समय → पुनः लगानी → शुल्क र जोखिम समीक्षा।',
  ),
  Lesson(
    title: '7. Financial Goals',
    description: 'स्पष्ट वित्तीय लक्ष्यले पैसा बचत र प्रयोगमा दिशा दिन्छ।',
    example: '6 महिनामा फोन किन्न रु 12,000 चाहिन्छ भने हरेक महिना '
        'रु 2,000 बचत गर्ने लक्ष्य।',
    steps: 'लक्ष्य तोक्नुहोस् → समय तय गर्नुहोस् → मासिक रकम छुट्याउनुहोस् '
        '→ प्रगति जाँच्नुहोस्।',
  ),
  Lesson(
    title: '8. Business Finance',
    description: 'व्यवसायको बिक्री, खर्च, नाफा र नगद प्रवाह बुझ्नु '
        'व्यवसाय चलाउन आवश्यक छ।',
    example: 'बिक्री रु 50,000, खर्च रु 35,000 भने सरल नाफा रु 15,000।',
    steps: 'बिक्री र खर्च रेकर्ड → नाफा गणना → नगद जाँच → योजना सुधार।',
  ),
];

final List<Lesson> worldLessons = [
  Lesson(
    title: 'Technology',
    description: 'Technology ले काम, शिक्षा, व्यापार र सञ्चारमा '
        'परिवर्तन ल्याउँछ।',
    example: 'मोबाइल एप, डिजिटल भुक्तानी, AI र अनलाइन शिक्षा।',
    steps: 'आधार सिक्नुहोस् → प्रयोग गर्नुहोस् → नयाँ सीप सिक्दै जानुहोस्।',
  ),
  Lesson(
    title: 'Career & Jobs',
    description: 'Career निर्माण गर्न सीप, अनुभव, व्यवहार र निरन्तर '
        'सिकाइ आवश्यक हुन्छ।',
    example: 'CV तयार गर्ने, काम खोज्ने, अन्तर्वार्ता अभ्यास गर्ने।',
    steps: 'सीप पहिचान → सिकाइ → CV → आवेदन → अन्तर्वार्ता।',
  ),
  Lesson(
    title: 'Digital Business',
    description: 'इन्टरनेट प्रयोग गरेर उत्पादन वा सेवा बिक्री र '
        'व्यवसाय व्यवस्थापन गर्ने तरिका।',
    example: 'अनलाइन पसल, डिजिटल सेवा, सामग्री निर्माण।',
    steps: 'समस्या खोज्नुहोस् → समाधान बनाउनुहोस् → ग्राहक भेट्नुहोस् '
        '→ सेवा सुधार गर्नुहोस्।',
  ),
  Lesson(
    title: 'Communication',
    description: 'स्पष्ट, आदरपूर्ण र प्रभावकारी रूपमा आफ्नो विचार '
        'अरूलाई बुझाउने सीप।',
    example: 'ग्राहकसँग बोल्दा पहिले आवश्यकता बुझेर समाधान प्रस्ताव गर्नु।',
    steps: 'सुन्नुहोस् → छोटो बोल्नुहोस् → प्रश्न सोध्नुहोस् '
        '→ प्रतिक्रिया लिनुहोस्।',
  ),
];

final List<Lesson> successLessons = [
  Lesson(
    title: 'Goal Setting',
    description: 'लक्ष्य स्पष्ट हुँदा दैनिक कामलाई सही दिशामा '
        'लैजान सकिन्छ।',
    example: '30 दिनमा Dart का आधारभूत 10 विषय सिक्ने।',
    steps: 'लक्ष्य लेख्नुहोस् → समयसीमा राख्नुहोस् → साना काममा बाँड्नुहोस् '
        '→ प्रगति जाँच्नुहोस्।',
  ),
  Lesson(
    title: 'Discipline',
    description: 'अनुशासन भनेको मन नलागेको दिनमा पनि आफ्नो '
        'लक्ष्यअनुसार काम गर्न सिक्नु हो।',
    example: 'हरेक दिन 1 घण्टा सीप अभ्यास गर्ने।',
    steps: 'समय तय गर्नुहोस् → नियमित अभ्यास → ध्यान भंग घटाउनुहोस् '
        '→ काम पूरा गर्नुहोस्।',
  ),
  Lesson(
    title: 'Time Management',
    description: 'समयलाई महत्त्वपूर्ण काममा योजनाबद्ध रूपमा '
        'प्रयोग गर्नु।',
    example: 'आजको सबैभन्दा महत्त्वपूर्ण 3 काम लेख्नु।',
    steps: 'काम सूची → प्राथमिकता → समय → पूरा भएपछि समीक्षा।',
  ),
  Lesson(
    title: 'Learning from Failure',
    description: 'गल्तीलाई सुधारको अवसर बनाउनु र त्यसबाट '
        'पाठ सिक्नु।',
    example: 'App मा error आएमा कारण पत्ता लगाएर सुधार गर्नु।',
    steps: 'गल्ती पहिचान → कारण खोज → समाधान → फेरि परीक्षण।',
  ),
];

final List<Lesson> marketLessons = [
  Lesson(
    title: 'Share Market Basics',
    description: 'शेयर बजारमा कम्पनीको स्वामित्वको सानो हिस्सा '
        'किनबेच गरिन्छ। मूल्य घटबढ हुन सक्छ।',
    example: 'कम्पनीको शेयर किन्दा त्यस कम्पनीको व्यवसाय र जोखिम '
        'समझ्न आवश्यक हुन्छ।',
    steps: 'बजार बुझ्नुहोस् → कम्पनी पढ्नुहोस् → जोखिम बुझ्नुहोस् '
        '→ नियम पालना गर्नुहोस्।',
  ),
  Lesson(
    title: 'IPO',
    description: 'IPO भनेको कम्पनीले पहिलो पटक सार्वजनिक रूपमा '
        'शेयर निष्कासन गर्ने प्रक्रिया हो।',
    example: 'IPO आवेदन दिनुअघि विवरणपत्र, कम्पनी र जोखिम अध्ययन गर्नुहोस्।',
    steps: 'कम्पनी अध्ययन → विवरणपत्र पढाइ → आवेदन नियम बुझाइ '
        '→ नतिजा जाँच।',
  ),
  Lesson(
    title: 'Trading vs Investing',
    description: 'Trading छोटो अवधिको मूल्य परिवर्तनमा केन्द्रित हुन्छ; '
        'investing प्रायः लामो अवधिको लक्ष्यमा आधारित हुन्छ।',
    example: 'Trading मा जोखिम र समय बढी आवश्यक हुन सक्छ।',
    steps: 'आफ्नो लक्ष्य बुझ्नुहोस् → जोखिम क्षमता → रणनीति सिक्नुहोस् '
        '→ अभ्यास/अध्ययन गर्नुहोस्।',
  ),
  Lesson(
    title: 'Risk Management',
    description: 'जोखिम व्यवस्थापनले सम्भावित घाटालाई सीमित गर्न '
        'सहयोग गर्ने योजना बनाउँछ।',
    example: 'एकै ठाउँमा सबै पैसा नराख्ने, ऋण लिएर लगानी नगर्ने।',
    steps: 'जोखिम पहिचान → सीमा तोक्नुहोस् → विविधता → समीक्षा।',
  ),
  Lesson(
    title: 'Long-term Investing',
    description: 'दीर्घकालीन लगानीमा लक्ष्य, समय, विविधता र '
        'नियमित समीक्षा महत्त्वपूर्ण हुन्छ।',
    example: 'लामो समयका लागि उपयुक्त, विविध लगानीको अध्ययन।',
    steps: 'लक्ष्य → अवधि → विकल्प अध्ययन → लागत/जोखिम → समीक्षा।',
  ),
];

// Health entries are educational examples only.
final List<Map<String, String>> healthItems = [
  {'name':'Common Cold','symptoms':'नाक बन्द, खोकी, घाँटी दुख्ने','cause':'भाइरस','medicine':'लक्षणअनुसार आराम, पानी; औषधि प्रयोगअघि फार्मासिस्ट/डाक्टरसँग सल्लाह','prevention':'हात धुने, खोक्दा मुख छोप्ने'},
  {'name':'Flu','symptoms':'ज्वरो, शरीर दुख्ने, खोकी','cause':'Influenza virus','medicine':'चिकित्सकको सल्लाहअनुसार उपचार','prevention':'खोप, हात सफा, आराम'},
  {'name':'Dengue','symptoms':'उच्च ज्वरो, टाउको/शरीर दुखाइ','cause':'Mosquito-borne virus','medicine':'तुरुन्त स्वास्थ्यकर्मीको जाँच; aspirin/ibuprofen नलिनु जबसम्म चिकित्सकले भनेको छैन','prevention':'लामखुट्टे नियन्त्रण'},
  {'name':'Malaria','symptoms':'ज्वरो, कम्पन, पसिना','cause':'Parasite transmitted by mosquitoes','medicine':'जाँचपछि prescribed antimalarial','prevention':'Mosquito net, repellent'},
  {'name':'Diabetes','symptoms':'तिर्खा, बारम्बार पिसाब, थकान','cause':'Blood glucose regulation समस्या','medicine':'चिकित्सकले निर्धारण गर्ने उपचार','prevention':'स्वस्थ जीवनशैली, screening'},
  {'name':'Hypertension','symptoms':'धेरैमा लक्षण हुँदैन','cause':'धेरै कारण/जोखिम','medicine':'BP मापन र चिकित्सकले दिएको औषधि','prevention':'कम नुन, गतिविधि, नियमित जाँच'},
  {'name':'Asthma','symptoms':'सास फेर्न गाह्रो, घरघर आवाज','cause':'Airway inflammation','medicine':'Doctor-prescribed inhaler plan','prevention':'Trigger पहिचान, उपचार योजना'},
  {'name':'Pneumonia','symptoms':'ज्वरो, खोकी, छाती दुख्ने, सास गाह्रो','cause':'Lung infection','medicine':'चिकित्सकीय जाँच; कारणअनुसार उपचार','prevention':'खोप, स्वच्छता'},
  {'name':'Tuberculosis','symptoms':'लामो खोकी, तौल घट्ने, राति पसिना','cause':'TB bacteria','medicine':'स्वास्थ्य संस्थाको पूरा उपचार कोर्स','prevention':'समयमै जाँच, उपचार'},
  {'name':'Gastritis','symptoms':'पेट पोल्ने, दुख्ने, वाकवाकी','cause':'धेरै कारण, औषधि/संक्रमणसमेत','medicine':'कारणअनुसार चिकित्सकको सल्लाह','prevention':'खानपान र जोखिम कारक व्यवस्थापन'},
  {'name':'Diarrhea','symptoms':'पातलो दिसा, कमजोरी','cause':'Infection/food-related','medicine':'ORS; गम्भीर अवस्थामा स्वास्थ्यकर्मी','prevention':'Safe water, hand washing'},
  {'name':'Constipation','symptoms':'कडा दिसा, दिसा गर्न गाह्रो','cause':'Diet, hydration, medicines, etc.','medicine':'कारणअनुसार सल्लाह','prevention':'Fiber, पानी, activity'},
  {'name':'Migraine','symptoms':'धड्किने टाउको दुखाइ, वाकवाकी','cause':'Neurological factors','medicine':'व्यक्तिअनुसार चिकित्सकको योजना','prevention':'Trigger diary, नियमित sleep'},
  {'name':'Anemia','symptoms':'थकान, चक्कर, कमजोरी','cause':'Iron deficiency वा अन्य कारण','medicine':'जाँचपछि उपचार','prevention':'Balanced diet, कारणको जाँच'},
  {'name':'Allergy','symptoms':'छाला चिलाउने, हाच्छिउँ, आँखा रसाउने','cause':'Immune response','medicine':'लक्षणअनुसार clinician/pharmacist सल्लाह','prevention':'Trigger avoid'},
  {'name':'Arthritis','symptoms':'जोर्नी दुखाइ, stiffness','cause':'विभिन्न प्रकारका joint conditions','medicine':'Diagnosis अनुसार treatment','prevention':'Activity, weight management'},
  {'name':'Skin Infection','symptoms':'रातोपन, दुखाइ, पस/चिलाइ','cause':'Bacteria, fungi वा अन्य','medicine':'जाँचअनुसार उपचार','prevention':'सफाइ, घाउको हेरचाह'},
  {'name':'UTI','symptoms':'पिसाब पोल्ने, बारम्बार लाग्ने','cause':'Urinary infection','medicine':'Urine test र prescribed treatment','prevention':'Hydration, hygiene'},
  {'name':'Conjunctivitis','symptoms':'आँखा रातो, रसाउने','cause':'Virus, bacteria वा allergy','medicine':'कारणअनुसार उपचार','prevention':'हात सफा, तौलिया साझा नगर्ने'},
  {'name':'Heart Disease','symptoms':'छाती दुख्ने, सास गाह्रो, कहिलेकाहीँ लक्षण नहुने','cause':'धेरै cardiovascular जोखिम','medicine':'तुरुन्त चिकित्सकीय मूल्यांकन','prevention':'BP/cholesterol, स्वस्थ बानी'},
];

// ===================== HOME =====================

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Product> products = [
    Product(
      name: 'Sample Mobile Phone',
      category: 'Electronics',
      description: 'Demo product listing. Seller ले वास्तविक विवरण भर्नुहोस्।',
      location: 'Kathmandu',
      seller: 'Demo Seller',
      contact: '9800000000',
      condition: 'Used',
      photo: '',
      price: 15000,
    ),
  ];

  final List<AccountRecord> records = [];
  double openingBalance = 0;

  void openSystem(String name) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => SystemPage(
          name: name,
          products: products,
          records: records,
          openingBalance: openingBalance,
          onAddProduct: (p) => setState(() => products.insert(0, p)),
          onAddRecord: (r) => setState(() => records.insert(0, r)),
          onOpeningBalance: (v) => setState(() => openingBalance = v),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: blue,
        foregroundColor: Colors.white,
        title: const Text('Across Access'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [blue, darkBlue]),
              borderRadius: BorderRadius.circular(24),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('YOUR WORLD. ONE PLATFORM.',
                    style: TextStyle(color: Colors.white, fontSize: 22,
                        fontWeight: FontWeight.bold)),
                SizedBox(height: 10),
                Text('One platform, many possibilities',
                    style: TextStyle(color: Colors.white70)),
                SizedBox(height: 20),
                Text('Learn • Build • Grow • Connect',
                    style: TextStyle(color: Colors.white)),
                SizedBox(height: 8),
                Text('Created by Ramu Ban',
                    style: TextStyle(color: Colors.white70)),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const Text('Explore All Systems',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          ...List.generate(services.length, (i) {
            final icons = [
              Icons.account_balance_wallet,
              Icons.smart_toy,
              Icons.shopping_bag,
              Icons.calculate,
              Icons.map,
              Icons.school,
              Icons.public,
              Icons.trending_up,
              Icons.health_and_safety,
              Icons.flag,
              Icons.bar_chart,
            ];
            return Card(
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: lightBlue,
                  child: Icon(icons[i], color: blue),
                ),
                title: Text(services[i],
                    style: const TextStyle(fontWeight: FontWeight.w600)),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () => openSystem(services[i]),
              ),
            );
          }),
        ],
      ),
    );
  }
}

// ===================== SYSTEM PAGE =====================

class SystemPage extends StatefulWidget {
  final String name;
  final List<Product> products;
  final List<AccountRecord> records;
  final double openingBalance;
  final Function(Product) onAddProduct;
  final Function(AccountRecord) onAddRecord;
  final Function(double) onOpeningBalance;

  const SystemPage({
    super.key,
    required this.name,
    required this.products,
    required this.records,
    required this.openingBalance,
    required this.onAddProduct,
    required this.onAddRecord,
    required this.onOpeningBalance,
  });

  @override
  State<SystemPage> createState() => _SystemPageState();
}

class _SystemPageState extends State<SystemPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.name),
        backgroundColor: blue,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (widget.name == 'Sales & Marketplace') marketplace(),
          if (widget.name == 'Accountant') accountant(),
          if (widget.name == 'Income Sources - 100 Ideas') incomePage(),
          if (widget.name == 'Financial Education') lessonList(financialLessons),
          if (widget.name == 'What Is 
