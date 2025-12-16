import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routes/route_path.dart';

class AddTaskScreen extends StatefulWidget {
  const AddTaskScreen({Key? key}) : super(key: key);

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  final TextEditingController titleController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController hostController = TextEditingController();

  String? selectedDate;
  TimeOfDay? startTime;
  TimeOfDay? endTime;
  String? selectedPriority;
  String? selectedNotifyTime;
  bool showNotifyOptions = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Add Task',
          style: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title
            _buildLabel('Title'),
            const SizedBox(height: 8),
            _buildTextField(
              controller: titleController,
              hint: 'Give a task title',
            ),
            const SizedBox(height: 24),

            // Description
            _buildLabel('Description'),
            const SizedBox(height: 8),
            _buildTextField(
              controller: descriptionController,
              hint: 'Give a description of the project',
              maxLines: 5,
            ),
            const SizedBox(height: 24),

            // Date
            _buildLabel('Date'),
            const SizedBox(height: 8),
            _buildDateField(),
            const SizedBox(height: 24),

            // Start Time & End Time
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildLabel('Start Time'),
                      const SizedBox(height: 8),
                      _buildTimeField(true),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildLabel('End Time'),
                      const SizedBox(height: 8),
                      _buildTimeField(false),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Host
            _buildLabel('Host'),
            const SizedBox(height: 8),
            _buildTextField(
              controller: hostController,
              hint: 'Name of the host',
            ),
            const SizedBox(height: 24),

            // Priority Preference
            _buildLabel('Priority Preference'),
            const SizedBox(height: 8),
            _buildPriorityDropdown(),
            const SizedBox(height: 24),

            // Documents
            _buildLabel('Documents'),
            const SizedBox(height: 8),
            _buildDocumentsField(),
            const SizedBox(height: 24),

            // Notify Before
            _buildLabel('Notify Before'),
            const SizedBox(height: 8),
            _buildNotifyDropdown(),

            if (showNotifyOptions) ...[
              const SizedBox(height: 16),
              _buildNotifyOptions(),
            ],

            const SizedBox(height: 40),

            // Save Button
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: () {
                  context.pushNamed(
                      RoutePath.task);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2D3142),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 0,
                ),
                child: const Text(
                  'Save',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: Colors.black,
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    int maxLines = 1,
  }) {
    return TextField(
      controller: controller,
      maxLines: maxLines,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(
          color: Color(0xFFB0B0B0),
          fontSize: 14,
        ),
        filled: true,
        fillColor: const Color(0xFFF5F5F5),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFF6366F1), width: 2),
        ),
        contentPadding: const EdgeInsets.all(16),
      ),
    );
  }

  Widget _buildDateField() {
    return GestureDetector(
      onTap: () async {
        final DateTime? picked = await showDatePicker(
          context: context,
          initialDate: DateTime.now(),
          firstDate: DateTime(2020),
          lastDate: DateTime(2030),
          builder: (context, child) {
            return Theme(
              data: Theme.of(context).copyWith(
                colorScheme: const ColorScheme.light(
                  primary: Color(0xFF6366F1),
                ),
              ),
              child: child!,
            );
          },
        );
        if (picked != null) {
          setState(() {
            selectedDate = '${picked.day}/${picked.month}/${picked.year}';
          });
        }
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFFF5F5F5),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              selectedDate ?? 'Select a date',
              style: TextStyle(
                color: selectedDate != null ? Colors.black : const Color(0xFFB0B0B0),
                fontSize: 14,
              ),
            ),
            const Icon(Icons.calendar_today, size: 20, color: Color(0xFFB0B0B0)),
          ],
        ),
      ),
    );
  }

  Widget _buildTimeField(bool isStartTime) {
    final time = isStartTime ? startTime : endTime;

    return GestureDetector(
      onTap: () async {
        final TimeOfDay? picked = await showTimePicker(
          context: context,
          initialTime: TimeOfDay.now(),
          builder: (context, child) {
            return Theme(
              data: Theme.of(context).copyWith(
                colorScheme: const ColorScheme.light(
                  primary: Color(0xFF6366F1),
                ),
              ),
              child: child!,
            );
          },
        );
        if (picked != null) {
          setState(() {
            if (isStartTime) {
              startTime = picked;
            } else {
              endTime = picked;
            }
          });
        }
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFFF5F5F5),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          time != null ? time.format(context) : '',
          style: const TextStyle(
            color: Colors.black,
            fontSize: 14,
          ),
        ),
      ),
    );
  }

  Widget _buildPriorityDropdown() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(12),
        border: selectedPriority != null
            ? Border.all(color: const Color(0xFF6366F1), width: 2)
            : null,
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: selectedPriority,
          isExpanded: true,
          hint: const Text(
            'Select priority preference',
            style: TextStyle(color: Color(0xFFB0B0B0), fontSize: 14),
          ),
          icon: const Icon(Icons.keyboard_arrow_down, color: Color(0xFF6366F1)),
          items: ['High Priority', 'Medium Priority', 'Low Priority']
              .map((String value) {
            return DropdownMenuItem<String>(
              value: value,
              child: Text(
                value,
                style: const TextStyle(color: Color(0xFF6366F1), fontSize: 14),
              ),
            );
          }).toList(),
          onChanged: (String? newValue) {
            setState(() {
              selectedPriority = newValue;
            });
          },
        ),
      ),
    );
  }

  Widget _buildDocumentsField() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Add documents',
            style: TextStyle(color: Color(0xFFB0B0B0), fontSize: 14),
          ),
          Icon(Icons.attach_file, size: 20, color: Color(0xFFB0B0B0)),
        ],
      ),
    );
  }

  Widget _buildNotifyDropdown() {
    return GestureDetector(
      onTap: () {
        setState(() {
          showNotifyOptions = !showNotifyOptions;
        });
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFFF5F5F5),
          borderRadius: BorderRadius.circular(12),
          border: showNotifyOptions
              ? Border.all(color: const Color(0xFF6366F1), width: 2)
              : null,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              selectedNotifyTime ?? 'Select when to notify',
              style: TextStyle(
                color: selectedNotifyTime != null
                    ? const Color(0xFF6366F1)
                    : const Color(0xFFB0B0B0),
                fontSize: 14,
              ),
            ),
            Icon(
              showNotifyOptions ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
              color: const Color(0xFF6366F1),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNotifyOptions() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFF6366F1), width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Before',
            style: TextStyle(
              color: Color(0xFF6366F1),
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _buildNotifyChip('1 hour'),
              _buildNotifyChip('2 hour'),
              _buildNotifyChip('3 hour'),
              _buildNotifyChip('4 hour'),
              _buildNotifyChip('8 hour'),
              _buildNotifyChip('1 day'),
              _buildNotifyChip('2 day'),
              _buildNotifyChip('3 day'),
              _buildNotifyChip('4 day'),
              _buildNotifyChip('7 day'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildNotifyChip(String label) {
    final isSelected = selectedNotifyTime == label;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedNotifyTime = label;
          showNotifyOptions = false;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF6366F1) : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: const Color(0xFF6366F1)),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : const Color(0xFF6366F1),
            fontSize: 13,
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    hostController.dispose();
    super.dispose();
  }
}