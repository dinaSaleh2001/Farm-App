
import 'package:farmapp/presentation/cubits/FarmState.dart';
import 'package:farmapp/presentation/cubits/farm_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:dio/dio.dart';

class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<dynamic> notifications = [];
  Map<String, double> healthData = {};
  bool isLoading = true;

  final List<String> weekDays = [
    'السبت',
    'الأحد',
    'الإثنين',
    'الثلاثاء',
    'الأربعاء',
    'الخميس'
  ];

  @override
  void initState() {
    super.initState();
    initializeDateFormatting('ar').then((_) => fetchNotifications());
  }

  Future<void> fetchNotifications() async {
    try {
      final response = await Dio().get(
          'http://farmsmanagement.runasp.net/api/Notifiactions/GetNotification');
      setState(() {
        notifications = response.data['data'] ?? [];

        Map<String, double> lastDayData = {};
        for (var notification in notifications) {
          final barn = notification['barn'];
          if (barn == null) continue;

          final startDateStr = barn['startDate'];
          if (startDateStr == null) continue;

          final date = DateTime.tryParse(startDateStr);
          if (date == null) continue;

          final day = DateFormat.E('ar').format(date);
          final health = barn['healthCondition'];

          double healthValue = switch (health) {
            'Excellent' || 'ممتاز' => 100,
            'Good' || 'جيد' => 75,
            'Average' || 'متوسط' => 50,
            'Poor' || 'ضعيف' => 25,
            _ => 0,
          };

          lastDayData[day] = healthValue;
        }

        healthData = lastDayData;

        isLoading = false;
      });
    } catch (e) {
      print('Error: $e');
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final today = DateFormat.E('ar').format(DateTime.now());
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Color(0xffF6FDF6),
      body: BlocProvider(
        create: (context) => FarmCubit()..fetchFarmData(),
        child: BlocBuilder<FarmCubit, FarmState>(
          builder: (context, state) {
            if (state is FarmLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is FarmLoaded) {
              final temperature = state.temperature;
              return RefreshIndicator(
                onRefresh: () async {
                  context.read<FarmCubit>().fetchFarmData();
                },
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: EdgeInsets.all(screenWidth * 0.04),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsets.only(top: 20.h),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(
                              "assets/image/logo.jfif",
                              width: screenWidth * 0.24,
                              height: screenWidth * 0.24,
                            ),

                            Text(
                              "تابع حالة مزرعتك",
                              style: TextStyle(
                                color: Color(0xFF4CAD73),
                                fontFamily: "Inter",
                                fontSize: screenWidth * 0.06,
                              ),
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            IconButton(
                              onPressed: () {},
                              icon: Icon(
                                Icons.notifications_none_outlined,
                                size: 20.sp,
                                color: Color(0xFF4CAD73),
                              ),
                            ),
                            IconButton(
                              onPressed: () {},
                              icon: Icon(
                                Icons.settings,
                                size: 20.sp,
                                color: Color(0xFF4CAD73),
                              ),
                            )
                          
                          ],
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              BlocBuilder<FarmCubit, FarmState>(
                                builder: (context, state) {
                                  if (state is FarmLoaded) {
                                    return Image.network(
                                      "https://openweathermap.org/img/wn/${state.weatherIcon}@2x.png",
                                      width: screenWidth * 0.1,
                                      height: screenWidth * 0.1,
                                    );
                                  } else if (state is FarmLoading) {
                                    return CircularProgressIndicator();
                                  } else {
                                    return Icon(
                                      Icons.cloud_queue_outlined,
                                      color: Color(0xff4092FF),
                                      size: screenWidth * 0.06,
                                    );
                                  }
                                },
                              ),
                           
                              SizedBox(width: screenWidth * 0.01),
                              Container(
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Color(0xffFF0000),
                                ),
                                width: screenWidth * 0.01,
                                height: screenWidth * 0.01,
                              ),
                              SizedBox(width: screenWidth * 0.01),
                              Text(
                                "درجة الحرارة",
                                style: TextStyle(
                                  fontFamily: "Roboto",
                                  fontSize: screenWidth * 0.04,
                                  color: Color(0xffF7CE45),
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                          Text(
                            "${temperature.toStringAsFixed(1)} ºC",
                            style: TextStyle(
                              fontFamily: "Roboto",
                              fontSize: screenWidth * 0.05,
                              color: Color(0xff4092FF),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                     
                      isLoading
                          ? const Center(child: CircularProgressIndicator())
                          : Padding(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  const Text('صحة الدجاج',
                                      style: TextStyle(
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold)),
                                  const SizedBox(height: 4),
                                  const Text('لـ اخر 6 أيام'),
                                  const SizedBox(height: 12),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 12, vertical: 6),
                                    decoration: BoxDecoration(
                                      color: Colors.green.shade50,
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: const Text('اليوم',
                                        style: TextStyle(color: Colors.green)),
                                  ),
                                  const SizedBox(height: 16),
                                  AspectRatio(
                                    aspectRatio: 1.5,
                                    child: LineChart(
                                      LineChartData(
                                        minY: 0,
                                        maxY: 100,
                                        gridData: FlGridData(show: false),
                                        borderData: FlBorderData(show: false),
                                        titlesData: FlTitlesData(
                                          leftTitles: AxisTitles(
                                              sideTitles: SideTitles(
                                                  showTitles: false)),
                                          topTitles: AxisTitles(
                                              sideTitles: SideTitles(
                                                  showTitles: false)),
                                          rightTitles: AxisTitles(
                                              sideTitles: SideTitles(
                                                  showTitles: false)),
                                          bottomTitles: AxisTitles(
                                            sideTitles: SideTitles(
                                              showTitles: true,
                                              interval: 1,
                                              getTitlesWidget: (value, meta) {
                                                final index = value.toInt();
                                                if (index >= 0 &&
                                                    index < weekDays.length) {
                                                  return Text(weekDays[index],
                                                      style: const TextStyle(
                                                          fontSize: 10));
                                                }
                                                return const SizedBox.shrink();
                                              },
                                            ),
                                          ),
                                        ),
                                        lineBarsData: [
                                          LineChartBarData(
                                            spots: List.generate(
                                                weekDays.length, (i) {
                                              final day = weekDays[i];
                                              final value =
                                                  healthData[day] ?? 0;
                                              return FlSpot(
                                                  i.toDouble(), value);
                                            }),
                                            isCurved: true,
                                            color: Colors.green,
                                            barWidth: 2,
                                            belowBarData: BarAreaData(
                                              show: true,
                                              gradient: LinearGradient(
                                                colors: [
                                                  Colors.green.withOpacity(0.3),
                                                  Colors.green.withOpacity(0),
                                                ],
                                                begin: Alignment.topCenter,
                                                end: Alignment.bottomCenter,
                                              ),
                                            ),
                                            dotData: FlDotData(show: false),
                                          ),
                                        ],
                                        extraLinesData: ExtraLinesData(
                                          verticalLines: [
                                            if (weekDays.contains(today))
                                              VerticalLine(
                                                x: weekDays
                                                    .indexOf(today)
                                                    .toDouble(),
                                                color: Colors.green,
                                                strokeWidth: 1,
                                                dashArray: [6, 4],
                                                label: VerticalLineLabel(
                                                  show: false,
                                                ),
                                              ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          minimumSize: const Size(double.infinity, 40),
                        ),
                        child: Text(
                          'تفاصيل',
                          style:
                              TextStyle(color: Colors.white, fontSize: 18.sp),
                        ),
                      ),
                    
                    ],
                  ),
                ),
              );
            } else if (state is FarmError) {
              return Center(child: Text(state.message));
            }
            return const SizedBox();
          },
        ),
      ),
    );
  }
}

class StatusChart extends StatelessWidget {
  const StatusChart({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            "بيان حالة",
            style: TextStyle(
              fontFamily: "Roboto",
              fontWeight: FontWeight.w300,
              color: Color(0xffFFFFFF),
              fontSize: 14.sp,
            ),
          ),
          SizedBox(height: 12.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Flexible(
                child: ProgressBar(
                  label: 'درجة حرارة المزرعة',
                  value: 26,
                  unit: '°C',
                  color: Color(0xffFFCA08),
                ),
              ),
              SizedBox(width: 12.w),
              Flexible(
                child: ProgressBar(
                  label: 'مستوي المياه',
                  value: 20,
                  unit: '%',
                  color: Color(0xff025D9D),
                ),
              ),
              SizedBox(width: 12.w),
              Flexible(
                child: ProgressBar(
                  label: 'مستوي الاعلاف ',
                  value: 70,
                  unit: '%',
                  color: Color(0xffAACC00),
                ),
              ),
              SizedBox(width: 12.w),
              Flexible(
                child: ProgressBar(
                  label: 'الإصابة بمرض الرشح',
                  value: 30,
                  unit: '%',
                  color: Color(0xffCC4900),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class ProgressBar extends StatelessWidget {
  final String label;
  final int value;
  final String unit;
  final Color color;

  const ProgressBar({
    super.key,
    required this.label,
    required this.value,
    required this.unit,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    double heightFactor = value / 100;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          height: 149.h,
          width: 70.w,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.6),
            borderRadius: BorderRadius.circular(20.r),
          ),
          child: Stack(
            alignment: Alignment.bottomCenter,
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 500),
                height: 149.h * heightFactor,
                width: 58.w,
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: const BorderRadius.only(
                    bottomRight: Radius.circular(20),
                    bottomLeft: Radius.circular(20),
                  ),
                ),
                child: Center(
                  child: FittedBox(
                    child: Text(
                      '$value$unit',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 12.sp,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 8.h),
        FittedBox(
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontSize: 20.sp,
            ),
          ),
        ),
      ],
    );
  }
}
