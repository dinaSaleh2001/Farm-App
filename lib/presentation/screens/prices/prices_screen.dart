import 'package:farmapp/presentation/widgets/price_card.dart';
import 'package:flutter/material.dart';

class DailyPricesPage extends StatefulWidget {
  @override
  _DailyPricesPageState createState() => _DailyPricesPageState();
}

class _DailyPricesPageState extends State<DailyPricesPage> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  void _onNavBarTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
    _pageController.animateToPage(
      index,
      duration: Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFFFFFF),
      appBar: AppBar(
        title: Center(
          child: Text('الأسعار اليومية',
              style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black)),
        ),
        backgroundColor: Color(0xFFFFFFFF),
        actions: [
          IconButton(
            icon: Icon(Icons.notifications_none),
            onPressed: () {},
          ),
          IconButton(
            icon: Icon(Icons.settings),
            onPressed: () {},
          ),
        ],
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(80.0),
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextField(
              textAlign: TextAlign.right,
              decoration: InputDecoration(
                enabledBorder: OutlineInputBorder(),
                prefix: Padding(
                  padding: const EdgeInsets.only(left: 8),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xff4CAD73)),
                    child: Text(
                      "بحث",
                      style: TextStyle(color: Colors.white),
                    ),
                    onPressed: () {},
                  ),
                ),
                hintText: 'ابحث بالاسم',
                hintStyle: TextStyle(),
                suffixIcon: Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
                contentPadding: EdgeInsets.symmetric(vertical: 10),
              ),
            ),
          ),
        ),
      ),
      body: Column(
        children: [
          Container(
            color: Colors.white,
            child: BottomNavigationBar(
              elevation: 2,
              currentIndex: _currentIndex,
              onTap: _onNavBarTapped,
              selectedItemColor: Colors.black,
              unselectedItemColor: Colors.black,
              backgroundColor: Colors.white,
              selectedFontSize: 15,
              selectedLabelStyle: TextStyle(
                  backgroundColor: Color(0xff66CC92),
                  decoration: TextDecoration.overline,
                  fontWeight: FontWeight.bold),
              type: BottomNavigationBarType.fixed,
              items: [
                BottomNavigationBarItem(
                    icon: Text(""), label: 'أسعار الكتاكيت'),
                BottomNavigationBarItem(
                  icon: Text(""),
                  label: 'أسعار الدواجن',
                ),
                BottomNavigationBarItem(icon: Text(""), label: 'أسعار الخامات'),
                BottomNavigationBarItem(icon: Text(""), label: 'أسعار الأعلاف'),
              ],
            ),
          ),
         
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: PageView(
                controller: _pageController,
                onPageChanged: (index) {
                  setState(() => _currentIndex = index);
                },
                children: [
                elkatkotPage(title: 'أسعار التكاتك'),
                  eldognPage(title: 'أسعار الخامات'),
                  elghamatPage(title: 'أسعار الدواجن'),
                 
                     ElalafePage(title: 'أسعار الأعلاف'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
