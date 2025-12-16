// lib/presentation/screens/task/task.dart

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/routes/route_path.dart';
import '../../widgets/custom_navigation/custom_navbar.dart';

class TaskScreen extends StatefulWidget {
  const TaskScreen({super.key});

  @override
  State<TaskScreen> createState() => _TaskScreenState();
}

class _TaskScreenState extends State<TaskScreen> {
  String _selectedDay = 'Wed';

  final List<Map<String, dynamic>> _tasks = [
    {
      'time': '7:30',
      'endTime': '8:20',
      'title': 'Math',
      'subtitle': 'Chapter : 12',
      'professor': 'Professor: Mj Zarif',
      'type': 'Physical Class',
      'status': 'overdue',
      'color': const Color(0xFFFFE4E9),
    },
    {
      'time': '8:30',
      'endTime': '9:20',
      'title': 'Chemistry',
      'subtitle': 'Chapter : 6',
      'professor': 'Professor Maria',
      'type': 'Class Documents',
      'status': 'active',
      'color': const Color(0xFF5BA896),
    },
    {
      'time': '9:30',
      'endTime': '10:20',
      'title': 'Physics',
      'subtitle': 'Chapter : 3',
      'professor': 'Google Meet',
      'type': 'Class Documents',
      'status': 'active',
      'color': const Color(0xFF9B8FF5),
    },
    {
      'time': '10:30',
      'endTime': '11:20',
      'title': 'Assignment',
      'subtitle': 'Human resource and techonology',
      'professor': 'Professor: Peter parker',
      'type': 'Submit Physically',
      'status': 'active',
      'color': const Color(0xFFFFF9C4),
    },
  ];

  double wp(BuildContext context, double percent) =>
      MediaQuery.of(context).size.width * percent / 100;

  double hp(BuildContext context, double percent) =>
      MediaQuery.of(context).size.height * percent / 100;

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
          'Task',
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

          // Today and Add Task Button
          Padding(
            padding: EdgeInsets.symmetric(horizontal: wp(context, 5)),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Today',
                  style: TextStyle(
                    fontSize: wp(context, 6),
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                ElevatedButton.icon(
                  onPressed: () {
                    context.pushNamed(RoutePath.addTask);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF5BA896),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(wp(context, 3)),
                    ),
                    padding: EdgeInsets.symmetric(horizontal: wp(context, 4), vertical: hp(context, 1.5)),
                  ),
                  icon: Icon(Icons.add, size: wp(context, 4.5)),
                  label: Text(
                    'Add Task',
                    style: TextStyle(
                      fontSize: wp(context, 3.5),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: hp(context, 2)),

          // Week Days
          _buildWeekDays(context),

          SizedBox(height: hp(context, 3)),

          // Tasks Timeline
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.symmetric(horizontal: wp(context, 5)),
              itemCount: _tasks.length,
              itemBuilder: (context, index) {
                return _buildTaskItem(context, _tasks[index], index);
              },
            ),
          ),
        ],
      ),
      bottomNavigationBar: const CustomNavBar(currentIndex: 1),
    );
  }

  Widget _buildWeekDays(BuildContext context) {
    final days = ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'];
    final dates = ['15', '16', '17', '18', '19', '20', '21'];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: EdgeInsets.symmetric(horizontal: wp(context, 5)),
      child: Row(
        children: List.generate(7, (index) {
          bool isSelected = days[index] == _selectedDay;
          return GestureDetector(
            onTap: () {
              setState(() {
                _selectedDay = days[index];
              });
            },
            child: Container(
              margin: EdgeInsets.only(right: wp(context, 4)),
              child: Column(
                children: [
                  Text(
                    days[index],
                    style: TextStyle(
                      fontSize: wp(context, 3.5),
                      color: isSelected ? const Color(0xFF5BA896) : Colors.grey[600],
                      fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                    ),
                  ),
                  SizedBox(height: hp(context, 1)),
                  Text(
                    dates[index],
                    style: TextStyle(
                      fontSize: wp(context, 4),
                      fontWeight: FontWeight.bold,
                      color: isSelected ? const Color(0xFF5BA896) : Colors.black87,
                    ),
                  ),
                  if (isSelected)
                    Container(
                      margin: EdgeInsets.only(top: hp(context, 0.5)),
                      width: wp(context, 1.5),
                      height: wp(context, 1.5),
                      decoration: const BoxDecoration(
                        color: Color(0xFF5BA896),
                        shape: BoxShape.circle,
                      ),
                    ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildTaskItem(BuildContext context, Map<String, dynamic> task, int index) {
    bool isOverdue = task['status'] == 'overdue';

    return Padding(
      padding: EdgeInsets.only(bottom: hp(context, 2)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Time
          SizedBox(
            width: wp(context, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  task['time'],
                  style: TextStyle(
                    fontSize: wp(context, 4),
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                Text(
                  task['endTime'],
                  style: TextStyle(
                    fontSize: wp(context, 3),
                    color: Colors.grey[500],
                  ),
                ),
              ],
            ),
          ),

          SizedBox(width: wp(context, 3)),

          // Timeline Line
          Column(
            children: [
              Container(
                width: wp(context, 3),
                height: wp(context, 3),
                decoration: BoxDecoration(
                  color: isOverdue ? Colors.red : task['color'],
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Colors.white,
                    width: 2,
                  ),
                ),
              ),
              if (index < _tasks.length - 1)
                Container(
                  width: 2,
                  height: hp(context, 15),
                  color: Colors.grey[300],
                ),
            ],
          ),

          SizedBox(width: wp(context, 3)),

          // Task Card
          Expanded(
            child: Container(
              padding: EdgeInsets.all(wp(context, 4)),
              decoration: BoxDecoration(
                color: task['color'],
                borderRadius: BorderRadius.circular(wp(context, 4)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          task['title'],
                          style: TextStyle(
                            fontSize: wp(context, 4.5),
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                      if (isOverdue)
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: wp(context, 2.5), vertical: hp(context, 0.7)),
                          decoration: BoxDecoration(
                            color: Colors.red,
                            borderRadius: BorderRadius.circular(wp(context, 2)),
                          ),
                          child: Text(
                            'OverDue',
                            style: TextStyle(
                              fontSize: wp(context, 3.2),
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        )
                      else
                        Icon(Icons.more_vert, size: wp(context, 4), color: Colors.black54),
                    ],
                  ),

                  SizedBox(height: hp(context, 0.5)),

                  Text(
                    task['subtitle'],
                    style: TextStyle(
                      fontSize: wp(context, 3.5),
                      color: Colors.black54,
                    ),
                  ),

                  SizedBox(height: hp(context, 1.5)),

                  Row(
                    children: [
                      Icon(
                        task['type'] == 'Physical Class'
                            ? Icons.location_on_outlined
                            : task['type'] == 'Class Documents'
                            ? Icons.description_outlined
                            : Icons.link_outlined,
                        size: wp(context, 3.5),
                        color: Colors.black54,
                      ),
                      SizedBox(width: wp(context, 1.5)),
                      Expanded(
                        child: Text(
                          task['professor'],
                          style: TextStyle(
                            fontSize: wp(context, 3.2),
                            color: Colors.black54,
                          ),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: hp(context, 1)),

                  Row(
                    children: [
                      Icon(
                        task['type'] == 'Physical Class'
                            ? Icons.not_interested
                            : task['type'] == 'Class Documents'
                            ? Icons.description_outlined
                            : Icons.link,
                        size: wp(context, 3.5),
                        color: Colors.black54,
                      ),
                      SizedBox(width: wp(context, 1.5)),
                      Text(
                        task['type'],
                        style: TextStyle(
                          fontSize: wp(context, 3.2),
                          color: Colors.black54,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
