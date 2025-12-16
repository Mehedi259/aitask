// lib/presentation/screens/calender/calender.dart

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../widgets/custom_navigation/custom_navbar.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  String _selectedView = 'Week';
  String _selectedMonth = 'November';
  String _selectedDay = '18';
  String? _expandedDate;

  final Map<String, List<Map<String, dynamic>>> _events = {
    'Wed, 18th': [
      {
        'title': 'Main task',
        'description': 'Complete the course work and show the teacher. Time for submission 11:00 am.',
        'color': const Color(0xFF9B8FF5),
      },
    ],
  };

  final Map<String, TextEditingController> _titleControllers = {};
  final Map<String, TextEditingController> _descriptionControllers = {};

  double wp(BuildContext context, double percent) =>
      MediaQuery.of(context).size.width * percent / 100;

  double hp(BuildContext context, double percent) =>
      MediaQuery.of(context).size.height * percent / 100;

  TextEditingController _getTitleController(String date) {
    if (!_titleControllers.containsKey(date)) {
      _titleControllers[date] = TextEditingController();
    }
    return _titleControllers[date]!;
  }

  TextEditingController _getDescriptionController(String date) {
    if (!_descriptionControllers.containsKey(date)) {
      _descriptionControllers[date] = TextEditingController();
    }
    return _descriptionControllers[date]!;
  }

  void _toggleDropdown(String date) {
    setState(() {
      if (_expandedDate == date) {
        _expandedDate = null;
      } else {
        _expandedDate = date;
      }
    });
  }

  void _saveTask(String date) {
    final title = _getTitleController(date).text;
    final description = _getDescriptionController(date).text;

    if (title.isNotEmpty && description.isNotEmpty) {
      setState(() {
        if (!_events.containsKey(date)) {
          _events[date] = [];
        }
        _events[date]!.add({
          'title': title,
          'description': description,
          'color': const Color(0xFF9B8FF5),
        });
        _expandedDate = null;
        _getTitleController(date).clear();
        _getDescriptionController(date).clear();
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Task saved successfully!'),
          backgroundColor: const Color(0xFF5BA896),
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  @override
  void dispose() {
    for (var controller in _titleControllers.values) {
      controller.dispose();
    }
    for (var controller in _descriptionControllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => context.pop(),
        ),
        title: Text(
          'Calendar',
          style: TextStyle(
            fontSize: wp(context, 5),
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
      ),
      body: Column(
        children: [
          SizedBox(height: hp(context, 2)),

          // View Selector
          _buildViewSelector(context),

          SizedBox(height: hp(context, 2.5)),

          // Calendar Card
          _buildCalendarCard(context),

          SizedBox(height: hp(context, 2.5)),

          // Events List
          Expanded(
            child: ListView(
              padding: EdgeInsets.symmetric(horizontal: wp(context, 5)),
              children: [
                _buildDateItem(context, 'Sun, 15th'),
                _buildDateItem(context, 'Mon, 16th'),
                _buildDateItem(context, 'Tue, 17th'),
                _buildDateItem(context, 'Wed, 18th'),
                _buildDateItem(context, 'Thu, 19th'),
                _buildDateItem(context, 'Fri, 20th'),
                _buildDateItem(context, 'Sat, 21th'),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: const CustomNavBar(currentIndex: 3),
    );
  }

  Widget _buildViewSelector(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: wp(context, 5)),
      child: Row(
        children: [
          _buildViewButton(context, 'Day'),
          SizedBox(width: wp(context, 3)),
          _buildViewButton(context, 'Week'),
          SizedBox(width: wp(context, 3)),
          _buildViewButton(context, 'Month'),
        ],
      ),
    );
  }

  Widget _buildViewButton(BuildContext context, String view) {
    bool isSelected = _selectedView == view;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            _selectedView = view;
          });
        },
        child: Container(
          padding: EdgeInsets.symmetric(vertical: hp(context, 1.5)),
          decoration: BoxDecoration(
            color: isSelected ? Colors.black87 : Colors.transparent,
            borderRadius: BorderRadius.circular(wp(context, 6)),
          ),
          alignment: Alignment.center,
          child: Text(
            view,
            style: TextStyle(
              fontSize: wp(context, 4),
              fontWeight: FontWeight.w600,
              color: isSelected ? Colors.white : Colors.black87,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCalendarCard(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: wp(context, 5)),
      padding: EdgeInsets.all(wp(context, 4)),
      decoration: BoxDecoration(
        color: const Color(0xFF5BA896),
        borderRadius: BorderRadius.circular(wp(context, 5)),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                _selectedMonth,
                style: TextStyle(
                  fontSize: wp(context, 4.5),
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              Icon(Icons.keyboard_arrow_down, color: Colors.white, size: wp(context, 6)),
            ],
          ),

          Divider(color: Colors.white.withOpacity(0.5), height: hp(context, 2)),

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
            fontSize: wp(context, 3.5),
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

  Widget _buildDateItem(BuildContext context, String date) {
    bool hasEvent = _events.containsKey(date) && _events[date]!.isNotEmpty;
    bool isExpanded = _expandedDate == date;

    return Padding(
      padding: EdgeInsets.only(bottom: hp(context, 2.5)),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                date,
                style: TextStyle(
                  fontSize: wp(context, 4.5),
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              GestureDetector(
                onTap: () => _toggleDropdown(date),
                child: Container(
                  width: wp(context, 10),
                  height: wp(context, 10),
                  decoration: const BoxDecoration(
                    color: Color(0xFF5BA896),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    isExpanded ? Icons.close : Icons.add,
                    color: Colors.white,
                    size: wp(context, 5),
                  ),
                ),
              ),
            ],
          ),

          // Dropdown Form
          AnimatedSize(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            child: isExpanded
                ? Container(
              margin: EdgeInsets.only(top: hp(context, 2)),
              padding: EdgeInsets.all(wp(context, 4)),
              decoration: BoxDecoration(
                color: const Color(0xFF8B7FE8),
                borderRadius: BorderRadius.circular(wp(context, 4)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Title',
                    style: TextStyle(
                      fontSize: wp(context, 4),
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: hp(context, 1)),
                  TextField(
                    controller: _getTitleController(date),
                    style: const TextStyle(color: Colors.black87),
                    decoration: InputDecoration(
                      hintText: 'Give a task title',
                      hintStyle: TextStyle(color: Colors.grey[600]),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(wp(context, 3)),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding: EdgeInsets.all(wp(context, 3)),
                    ),
                  ),
                  SizedBox(height: hp(context, 2)),
                  Text(
                    'Description',
                    style: TextStyle(
                      fontSize: wp(context, 4),
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: hp(context, 1)),
                  TextField(
                    controller: _getDescriptionController(date),
                    maxLines: 4,
                    style: const TextStyle(color: Colors.black87),
                    decoration: InputDecoration(
                      hintText: 'Give a description of the project',
                      hintStyle: TextStyle(color: Colors.grey[600]),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(wp(context, 3)),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding: EdgeInsets.all(wp(context, 3)),
                    ),
                  ),
                  SizedBox(height: hp(context, 2)),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => _saveTask(date),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF5BA896),
                        padding: EdgeInsets.symmetric(vertical: hp(context, 1.5)),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(wp(context, 3)),
                        ),
                      ),
                      child: Text(
                        'Save',
                        style: TextStyle(
                          fontSize: wp(context, 4),
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            )
                : const SizedBox.shrink(),
          ),

          // Existing Events
          if (hasEvent) ...[
            SizedBox(height: hp(context, 2)),
            ...(_events[date]!.map((event) => Container(
              margin: EdgeInsets.only(bottom: hp(context, 1.5)),
              padding: EdgeInsets.all(wp(context, 4)),
              decoration: BoxDecoration(
                color: event['color'],
                borderRadius: BorderRadius.circular(wp(context, 5)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        event['title'],
                        style: TextStyle(
                          fontSize: wp(context, 4),
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      Container(
                        width: wp(context, 9),
                        height: wp(context, 9),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.more_horiz,
                          color: Colors.white,
                          size: wp(context, 4),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: hp(context, 1.5)),
                  Text(
                    event['description'],
                    style: TextStyle(
                      fontSize: wp(context, 3.5),
                      color: Colors.white.withOpacity(0.9),
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ))),
          ],

          if (!hasEvent && !isExpanded)
            Divider(color: Colors.grey[300], height: hp(context, 4)),
        ],
      ),
    );
  }
}