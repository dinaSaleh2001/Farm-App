import 'package:dio/dio.dart';
import 'package:farmapp/presentation/cubits/farm_cubit.dart';
import 'package:farmapp/presentation/screens/NotificationsScreen.dart';
import 'package:farmapp/presentation/screens/home/home_screen.dart';
import 'package:farmapp/presentation/screens/prices/prices_screen.dart';
import 'package:farmapp/presentation/screens/verification/enter_email_screen.dart';
import 'package:farmapp/presentation/screens/verification/verify_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

// void main() {
//   runApp(
//     ScreenUtilInit(
//       designSize: const Size(360, 800),
//       minTextAdapt: true,
//       splitScreenMode: true,
//       builder: (_, child) {
//         return MaterialApp(
//           debugShowCheckedModeBanner: false,

//           home: MainScreen(),
//         );
//       },
      
//     ), 
//   );
// }
void main() {
  final dio = Dio();
  
  runApp(MultiBlocProvider(
    providers: [
      BlocProvider(create: (_) => FarmCubit()..fetchFarmData()),
    ],
    child:  ScreenUtilInit(
      designSize: const Size(360, 800),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,

          home: MainScreen(),
        );
      },
      
    ), 
  ));
}
class MainScreen extends StatefulWidget {
  @override
  _MainScreenState createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;
  final List<Widget> _screens = [
    EnterEmailScreen(),
    //VerifyScreen(),
    DailyPricesPage(),
    NotificationsScreen(),
    HomeScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 500),
        transitionBuilder: (Widget child, Animation<double> animation) {
          return SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(1.0, 0.0),
              end: Offset.zero,
            ).animate(animation),
            child: child,
          );
        },
        child: _screens[_currentIndex],
      ),
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Color(0xFF4CAD73),
        unselectedItemColor: Colors.grey,
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.trending_up),
            label: 'الاسعار',
          ),
          BottomNavigationBarItem(
            icon: Image.asset("assets/image/doctor.png"),
            label: 'الطبيب',
          ),
          BottomNavigationBarItem(
            icon: Image.asset(
              "assets/image/farmer.png",
            ),
            label: 'المزارع',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'الر~يسية',
          ),
        ],
      ),
    );
  }
}
