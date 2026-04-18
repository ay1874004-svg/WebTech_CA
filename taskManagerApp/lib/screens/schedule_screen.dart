import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../models/app_state.dart';
import '../models/task_model.dart';

class ScheduleScreen extends StatelessWidget {
  const ScheduleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: const Color(0xFFF8F9FF),
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          title: const Text(
            'Schedule',
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1A1A2E),
            ),
          ),
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(52),
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              height: 46,
              decoration: BoxDecoration(
                color: const Color(0xFFEEEEF8),
                borderRadius: BorderRadius.circular(14),
              ),
              child: TabBar(
                indicator: BoxDecoration(
                  color: const Color(0xFF6C63FF),
                  borderRadius: BorderRadius.circular(12),
                ),
                indicatorSize: TabBarIndicatorSize.tab,
                labelStyle: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
                unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.w500, fontSize: 14),
                labelColor: Colors.white,
                unselectedLabelColor: const Color(0xFF777799),
                dividerColor: Colors.transparent,
                tabs: const [
                  Tab(text: 'Today'),
                  Tab(text: 'Upcoming'),
                ],
              ),
            ),
          ),
        ),
        body: const TabBarView(
          children: [_TodayTab(), _UpcomingTab()],
        ),
      ),
    );
  }
}

class _TodayTab extends StatelessWidget {
  const _TodayTab();

  @override
  Widget build(BuildContext context) {
    return Consumer<AppState>(
      builder: (_, state, __) {
        final tasks = state.todayTasks;
        final dateStr = DateFormat('EEEE, MMMM d').format(DateTime.now());
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
              child: Row(
                children: [
                  const Icon(Icons.wb_sunny_rounded, color: Color(0xFFFFC107), size: 18),
                  const SizedBox(width: 8),
                  Text(dateStr, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.grey[600])),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xFF6C63FF).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      '${tasks.length} task${tasks.length != 1 ? 's' : ''}',
                      style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Color(0xFF6C63FF)),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: tasks.isEmpty
                  ? _emptySchedule('No tasks scheduled for today', Icons.check_circle_outline_rounded)
                  : ListView.builder(
                      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                      itemCount: tasks.length,
                      itemBuilder: (_, i) => _ScheduleCard(task: tasks[i]),
                    ),
            ),
          ],
        );
      },
    );
  }
}

class _UpcomingTab extends StatelessWidget {
  const _UpcomingTab();

  bool _isTomorrow(DateTime date) {
    final tomorrow = DateTime.now().add(const Duration(days: 1));
    return date.year == tomorrow.year && date.month == tomorrow.month && date.day == tomorrow.day;
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AppState>(
      builder: (_, state, __) {
        final tasks = state.upcomingTasks;
        final Map<String, List<Task>> grouped = {};
        for (final task in tasks) {
          final key = DateFormat('yyyy-MM-dd').format(task.dateTime);
          grouped.putIfAbsent(key, () => []).add(task);
        }
        if (grouped.isEmpty) {
          return _emptySchedule('No upcoming tasks', Icons.calendar_month_outlined);
        }
        return ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          children: grouped.entries.map((entry) {
            final date = DateTime.parse(entry.key);
            final isTomorrow = _isTomorrow(date);
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                    decoration: BoxDecoration(
                      color: isTomorrow
                          ? const Color(0xFFFF9800).withOpacity(0.12)
                          : const Color(0xFF6C63FF).withOpacity(0.08),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      isTomorrow ? 'Tomorrow' : DateFormat('EEE, MMM d').format(date),
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: isTomorrow ? const Color(0xFFFF9800) : const Color(0xFF6C63FF),
                      ),
                    ),
                  ),
                ),
                ...entry.value.map((t) => _ScheduleCard(task: t)),
              ],
            );
          }).toList(),
        );
      },
    );
  }
}

class _ScheduleCard extends StatelessWidget {
  final Task task;
  const _ScheduleCard({required this.task});

  @override
  Widget build(BuildContext context) {
    final state = context.read<AppState>();
    final timeStr = DateFormat('hh:mm a').format(task.dateTime);
    final parts = timeStr.split(' ');

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: const Color(0xFF6C63FF).withOpacity(0.06), blurRadius: 10, offset: const Offset(0, 3))],
      ),
      child: Row(
        children: [
          Container(
            width: 72,
            padding: const EdgeInsets.symmetric(vertical: 16),
            decoration: BoxDecoration(
              color: task.isCompleted ? Colors.grey[100] : const Color(0xFF6C63FF).withOpacity(0.08),
              borderRadius: const BorderRadius.horizontal(left: Radius.circular(16)),
            ),
            child: Column(
              children: [
                Text(parts[0], style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: task.isCompleted ? Colors.grey[400] : const Color(0xFF6C63FF))),
                Text(parts.length > 1 ? parts[1] : '', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: task.isCompleted ? Colors.grey[400] : const Color(0xFF6C63FF))),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    task.title,
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 15,
                      color: task.isCompleted ? Colors.grey[400] : const Color(0xFF1A1A2E),
                      decoration: task.isCompleted ? TextDecoration.lineThrough : null,
                    ),
                  ),
                  if (task.description.isNotEmpty) ...[
                    const SizedBox(height: 3),
                    Text(task.description, style: TextStyle(fontSize: 13, color: Colors.grey[500]), maxLines: 1, overflow: TextOverflow.ellipsis),
                  ],
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 14),
            child: GestureDetector(
              onTap: () => state.toggleTask(task.id),
              child: Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: task.isCompleted ? const Color(0xFF6C63FF) : Colors.transparent,
                  border: Border.all(color: task.isCompleted ? const Color(0xFF6C63FF) : const Color(0xFFCCCCDD), width: 2),
                ),
                child: task.isCompleted ? const Icon(Icons.check_rounded, color: Colors.white, size: 16) : null,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

Widget _emptySchedule(String message, IconData icon) {
  return Center(
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, size: 56, color: const Color(0xFF6C63FF).withOpacity(0.4)),
        const SizedBox(height: 16),
        Text(message, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Color(0xFF1A1A2E))),
        const SizedBox(height: 6),
        Text('Tasks added from the Tasks tab will appear here.', style: TextStyle(fontSize: 13, color: Colors.grey[500]), textAlign: TextAlign.center),
      ],
    ),
  );
}
