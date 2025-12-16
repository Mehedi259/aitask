// lib/presentation/screens/home/home.dart

import 'package:flutter/material.dart';
import 'package:appinio_swiper/appinio_swiper.dart';
import '../../widgets/custom_navigation/custom_navbar.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final AppinioSwiperController _swiperController = AppinioSwiperController();
  String _selectedDay = '18';
  String _selectedMonth = 'November';

  final List<Map<String, dynamic>> _taskCards = [
    {
      'title': 'Assignment',
      'subtitle': 'World regional platform',
      'date': '19th November, 2025',
      'time': '9:00 am',
      'priority': 'High Priority',
      'color': const Color(0xFFB8A7E5),
    },
    {
      'title': 'Physics Exam',
      'subtitle': 'Chapter 1-5 Final Exam',
      'date': '20th November, 2025',
      'time': '10:00 am',
      'priority': 'High Priority',
      'color': const Color(0xFFFAD4C0),
    },
    {
      'title': 'Math Quiz',
      'subtitle': 'Calculus and Algebra',
      'date': '21st November, 2025',
      'time': '2:00 pm',
      'priority': 'Medium Priority',
      'color': const Color(0xFFFFF9C4),
    },
  ];

  @override
  void dispose() {
    _swiperController.dispose();
    super.dispose();
  }

  double wp(BuildContext context, double percent) =>
      MediaQuery.of(context).size.width * percent / 100;

  double hp(BuildContext context, double percent) =>
      MediaQuery.of(context).size.height * percent / 100;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: wp(context, 5)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: hp(context, 2)),

                    // Header
                    _buildHeader(context),

                    SizedBox(height: hp(context, 2.5)),

                    // Calendar Card
                    _buildCalendarCard(context),

                    SizedBox(height: hp(context, 2.5)),

                    // Your task for Today
                    Text(
                      'Your task for Today',
                      style: TextStyle(
                        fontSize: wp(context, 4.5),
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),

                    SizedBox(height: hp(context, 2)),

                    // Task Swiper
                    _buildTaskSwiper(context),

                    SizedBox(height: hp(context, 6)),

                    // Tasks Progress
                    Text(
                      'Tasks Progress',
                      style: TextStyle(
                        fontSize: wp(context, 4.5),
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),

                    SizedBox(height: hp(context, 2)),

                    _buildTasksProgress(context),

                    SizedBox(height: hp(context, 2.5)),

                    // Upcoming Events
                    Text(
                      'Upcoming Events',
                      style: TextStyle(
                        fontSize: wp(context, 4.5),
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),

                    SizedBox(height: hp(context, 2)),

                    _buildUpcomingEvent(context),

                    SizedBox(height: hp(context, 12)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const CustomNavBar(currentIndex: 0),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            CircleAvatar(
              radius: wp(context, 6),
              backgroundColor: Colors.grey[300],
              child: Icon(Icons.person, size: wp(context, 7), color: Colors.grey[600]),
            ),
            SizedBox(width: wp(context, 3)),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Hello James!',
                  style: TextStyle(
                    fontSize: wp(context, 4.5),
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                Text(
                  "Let's get this done today!",
                  style: TextStyle(
                    fontSize: wp(context, 3.5),
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ],
        ),
        Container(
          padding: EdgeInsets.all(wp(context, 2.5)),
          decoration: BoxDecoration(
            color: Colors.grey[100],
            shape: BoxShape.circle,
          ),
          child: Icon(Icons.notifications_outlined, size: wp(context, 6)),
        ),
      ],
    );
  }

  Widget _buildCalendarCard(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(wp(context, 4)),
      decoration: BoxDecoration(
        color: const Color(0xFF5BA896),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                _selectedMonth,
                style: TextStyle(
                  fontSize: wp(context, 5),
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              Icon(Icons.keyboard_arrow_down, color: Colors.white, size: wp(context, 6)),
            ],
          ),
          Divider(color: Colors.white.withOpacity(0.5), height: hp(context, 3)),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildCalendarDay(context, 'Sun', '15'),
              _buildCalendarDay(context, 'Mon', '16'),
              _buildCalendarDay(context, 'Tue', '17'),
              _buildCalendarDay(context, 'Wed', '18', isSelected: true),
              _buildCalendarDay(context, 'Thu', '19'),
              _buildCalendarDay(context, 'Fri', '20'),
              _buildCalendarDay(context, 'Sat', '21'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCalendarDay(BuildContext context, String day, String date, {bool isSelected = false}) {
    return Column(
      children: [
        Text(
          day,
          style: TextStyle(
            fontSize: wp(context, 3),
            color: Colors.white.withOpacity(0.8),
          ),
        ),
        SizedBox(height: hp(context, 1)),
        Container(
          width: wp(context, 9),
          height: wp(context, 9),
          decoration: BoxDecoration(
            color: isSelected ? Colors.white : Colors.transparent,
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: Text(
            date,
            style: TextStyle(
              fontSize: wp(context, 3.5),
              fontWeight: FontWeight.w600,
              color: isSelected ? const Color(0xFF5BA896) : Colors.white,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTaskSwiper(BuildContext context) {
    return SizedBox(
      height: hp(context, 25),
      child: AppinioSwiper(
        controller: _swiperController,
        cardCount: _taskCards.length,
        loop: true,
        cardBuilder: (BuildContext context, int index) {
          return _buildTaskCard(context, _taskCards[index]);
        },
      ),
    );
  }

  Widget _buildTaskCard(BuildContext context, Map<String, dynamic> task) {
    return Stack(
      children: [
        Positioned(
          top: 30,
          left: wp(context, 10),
          right: wp(context, 10),
          child: Container(
            height: hp(context, 2.5),
            decoration: BoxDecoration(
              color: const Color(0xFFFFB6D9),
              borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
            ),
          ),
        ),
        Positioned(
          top: 30,
          left: wp(context, 2.5),
          right: wp(context, 2.5),
          child: Container(
            height: hp(context, 2.5),
            decoration: BoxDecoration(
              color: const Color(0xFFFFF9C4),
              borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
            ),
          ),
        ),
        Container(
          margin: EdgeInsets.only(top: hp(context, 2.5)),
          padding: EdgeInsets.all(wp(context, 5)),
          decoration: BoxDecoration(
            color: task['color'],
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: wp(context, 3), vertical: hp(context, 0.7)),
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.error_outline, color: Colors.white, size: wp(context, 4)),
                    SizedBox(width: wp(context, 1)),
                    Text(
                      task['priority'],
                      style: TextStyle(
                        fontSize: wp(context, 3),
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: hp(context, 2)),
              Text(
                task['title'],
                style: TextStyle(
                  fontSize: wp(context, 5),
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              SizedBox(height: hp(context, 0.5)),
              Text(
                task['subtitle'],
                style: TextStyle(
                  fontSize: wp(context, 3.5),
                  color: Colors.black54,
                ),
              ),
              SizedBox(height: hp(context, 2)),
              Row(
                children: [
                  Icon(Icons.calendar_today_outlined, size: wp(context, 4), color: Colors.black54),
                  SizedBox(width: wp(context, 1.5)),
                  Text(
                    task['date'],
                    style: TextStyle(fontSize: wp(context, 3.2), color: Colors.black54),
                  ),
                  SizedBox(width: wp(context, 4)),
                  Icon(Icons.access_time, size: wp(context, 4), color: Colors.black54),
                  SizedBox(width: wp(context, 1.5)),
                  Text(
                    task['time'],
                    style: TextStyle(fontSize: wp(context, 3.2), color: Colors.black54),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTasksProgress(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: hp(context, 2),
      crossAxisSpacing: wp(context, 3),
      childAspectRatio: 1.5,
      children: [
        _buildProgressCard(context, 'Completed', '3', const Color(0xFFD4F4DD), Icons.check_circle_outline),
        _buildProgressCard(context, 'In Progress', '1', const Color(0xFFD4E4F4), Icons.hourglass_empty),
        _buildProgressCard(context, 'Overdue', '2', const Color(0xFFFFF9C4), Icons.error_outline),
        _buildProgressCard(context, 'Paused', '1', const Color(0xFFFFE4E9), Icons.pause_circle_outline),
      ],
    );
  }

  Widget _buildProgressCard(BuildContext context, String title, String count, Color color, IconData icon) {
    return Container(
      padding: EdgeInsets.all(wp(context, 4)),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            children: [
              Icon(icon, size: wp(context, 5), color: Colors.black87),
              SizedBox(width: wp(context, 2)),
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: wp(context, 3.5),
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: hp(context, 1)),
          Text(
            count,
            style: TextStyle(
              fontSize: wp(context, 7),
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUpcomingEvent(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(wp(context, 4)),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: wp(context, 3), vertical: hp(context, 1)),
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.error_outline, color: Colors.white, size: wp(context, 4)),
                    SizedBox(width: wp(context, 1)),
                    Text(
                      'High Priority',
                      style: TextStyle(
                        fontSize: wp(context, 3),
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.all(wp(context, 2)),
                decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                child: Icon(Icons.notifications_outlined, size: wp(context, 4.5)),
              ),
            ],
          ),
          SizedBox(height: hp(context, 2)),
          Text(
            'Physics Exam',
            style: TextStyle(
              fontSize: wp(context, 4.5),
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          SizedBox(height: hp(context, 1)),
          Text(
            'Lorem ipsum dolor sit amet consectetur. Faucibus semper dui leo velit. Locus diam viverra id et at imperdiet et egestas. Massa.',
            style: TextStyle(
              fontSize: wp(context, 3),
              color: Colors.grey[600],
              height: 1.4,
            ),
          ),
          SizedBox(height: hp(context, 2)),
          Row(
            children: [
              Icon(Icons.calendar_today_outlined, size: wp(context, 3.5), color: Colors.black54),
              SizedBox(width: wp(context, 1.5)),
              Text('Tomorrow', style: TextStyle(fontSize: wp(context, 3.5), color: Colors.black54)),
              SizedBox(width: wp(context, 4)),
              Icon(Icons.access_time, size: wp(context, 3.5), color: Colors.black54),
              SizedBox(width: wp(context, 1.5)),
              Text('10:00 am', style: TextStyle(fontSize: wp(context, 3.5), color: Colors.black54)),
            ],
          ),
        ],
      ),
    );
  }
}