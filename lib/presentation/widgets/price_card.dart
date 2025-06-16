
import 'package:flutter/material.dart';

class ElalafePage extends StatelessWidget {
  final String title;

  ElalafePage({required this.title});

  @override
  Widget build(BuildContext context) {
   final List<Map<String, String>> feedPrices = [
  {
    'change': 'الصنف',
    'price': 'التاريخ',
    'date': 'السعر',
    'type': 'مقدار التغير',
  },
  {
    'change': 'علف بادئ ',
    'price': '02-04-2025',
    'date': '23,500.00',
    'type': '+200.00',
  },
  {
    'change': 'علف نامي ',
    'price': '02-04-2025',
    'date': '22,800.00',
    'type': '-100.00',
  },
  {
    'change': 'علف ناهي ',
    'price': '02-04-2025',
    'date': '22,200.00',
    'type': '0.00',
  },
];

    return Column(
      children: [
     
        Expanded(
          child: ListView.builder(
            itemCount: feedPrices.length,
            itemBuilder: (context, index) {
              final item = feedPrices[index];
              return Container(
                padding: EdgeInsets.symmetric(vertical: 8),
              
                child: GridView.count(
                  crossAxisCount: 4,
                  shrinkWrap: true,
                  childAspectRatio: 3,
                  physics: NeverScrollableScrollPhysics(),
                  children: [
                    _buildDataCell(item['type']!),
                    _buildDataCell(item['date']!),
                    _buildDataCell(item['price']!),
                    _buildDataCell(item['change']!),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildDataCell(String value) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 5),
        child: Container(
          height: 100,
          width: 85,
         
          decoration: BoxDecoration(
            color: Color(0xff4CAD73),
            borderRadius: BorderRadius.circular(8),
          ),
          child:
              Center(child: Text(value, style: TextStyle(color: Colors.black))),
        ),
      ),
    );
  }
}

class eldognPage extends StatelessWidget {
  final String title;

  eldognPage({required this.title});

  @override
  Widget build(BuildContext context) {
   final List<Map<String, String>> poultryPrices = [
  {
    'change': 'الصنف',
    'price': 'التاريخ',
    'date': 'السعر',
    'type': 'مقدار التغير',
  },
  {
    'change': 'دواجن بيضاء',
    'price': '02-04-2025',
    'date': '79.00',
    'type': '+1.00',
  },
  {
    'change': 'دواجن ساسو',
    'price': '02-04-2025',
    'date': '85.00',
    'type': '-2.00',
  },
  {
    'change': 'أمهات بيضاء',
    'price': '02-04-2025',
    'date': '60.00',
    'type': '0.00',
  },
];
    return Column(
      children: [
     
        Expanded(
          child: ListView.builder(
            itemCount: poultryPrices.length,
            itemBuilder: (context, index) {
              final item = poultryPrices[index];
              return Container(
                padding: EdgeInsets.symmetric(vertical: 8),
              
                child: GridView.count(
                  crossAxisCount: 4,
                  shrinkWrap: true,
                  childAspectRatio: 3,
                  physics: NeverScrollableScrollPhysics(),
                  children: [
                    _buildDataCell(item['type']!),
                    _buildDataCell(item['date']!),
                    _buildDataCell(item['price']!),
                    _buildDataCell(item['change']!),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildDataCell(String value) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 5),
        child: Container(
          height: 100,
          width: 85,
         
          decoration: BoxDecoration(
            color: Color(0xff4CAD73),
            borderRadius: BorderRadius.circular(8),
          ),
          child:
              Center(child: Text(value, style: TextStyle(color: Colors.black))),
        ),
      ),
    );
  }
}

class elghamatPage extends StatelessWidget {
  final String title;

  elghamatPage({required this.title});

  @override
  Widget build(BuildContext context) {
   final List<Map<String, String>> rawMaterialPrices = [
  {
    'change': 'الصنف',
    'price': 'التاريخ',
    'date': 'السعر',
    'type': 'مقدار التغير',
  },
  {
    'change': 'ذرة صفراء ',
    'price': '02-04-2025',
    'date': '9,400.00',
    'type': '+50.00',
  },
  {
    'change': 'فول صويا ',
    'price': '02-04-2025',
    'date': '27,600.00',
    'type': '-100.00',
  },
  {
    'change': 'نخالة محلي',
    'price': '02-04-2025',
    'date': '13,200.00',
    'type': '0.00',
  },
];

    return Column(
      children: [
     
        Expanded(
          child: ListView.builder(
            itemCount: rawMaterialPrices.length,
            itemBuilder: (context, index) {
              final item = rawMaterialPrices[index];
              return Container(
                padding: EdgeInsets.symmetric(vertical: 8),
              
                child: GridView.count(
                  crossAxisCount: 4,
                  shrinkWrap: true,
                  childAspectRatio: 3,
                  physics: NeverScrollableScrollPhysics(),
                  children: [
                    _buildDataCell(item['type']!),
                    _buildDataCell(item['date']!),
                    _buildDataCell(item['price']!),
                    _buildDataCell(item['change']!),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildDataCell(String value) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 5),
        child: Container(
          height: 100,
          width: 85,
         
          decoration: BoxDecoration(
            color: Color(0xff4CAD73),
            borderRadius: BorderRadius.circular(8),
          ),
          child:
              Center(child: Text(value, style: TextStyle(color: Colors.black))),
        ),
      ),
    );
  }
}

class elkatkotPage extends StatelessWidget {
  final String title;

  elkatkotPage({required this.title});

  @override
  Widget build(BuildContext context) {
  final List<Map<String, String>> chicksPrices = [
  {
    'change': 'الصنف',
    'price': 'التاريخ',
    'date': 'السعر',
    'type': 'مقدار التغير',
  },
  {
    'change': 'كتكوت أبيض ',
    'price': '02-04-2025',
    'date': '12.00',
    'type': '+0.50',
  },
  {
    'change': 'كتكوت ساسو',
    'price': '02-04-2025',
    'date': '8.00',
    'type': '-0.20',
  },
  {
    'change': 'كتكوت بلدي',
    'price': '02-04-2025',
    'date': '5.50',
    'type': '0.00',
  },
];
    return Column(
      children: [
     
        Expanded(
          child: ListView.builder(
            itemCount: chicksPrices.length,
            itemBuilder: (context, index) {
              final item = chicksPrices[index];
              return Container(
                padding: EdgeInsets.symmetric(vertical: 8),
              
                child: GridView.count(
                  crossAxisCount: 4,
                  shrinkWrap: true,
                  childAspectRatio: 3,
                  physics: NeverScrollableScrollPhysics(),
                  children: [
                    _buildDataCell(item['type']!),
                    _buildDataCell(item['date']!),
                    _buildDataCell(item['price']!),
                    _buildDataCell(item['change']!),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildDataCell(String value) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 5),
        child: Container(
          height: 100,
          width: 85,
         
          decoration: BoxDecoration(
            color: Color(0xff4CAD73),
            borderRadius: BorderRadius.circular(8),
          ),
          child:
              Center(child: Text(value, style: TextStyle(color: Colors.black))),
        ),
      ),
    );
  }
}
