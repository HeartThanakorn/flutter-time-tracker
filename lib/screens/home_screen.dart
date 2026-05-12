import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../providers/time_entry_provider.dart';
import '../providers/project_task_provider.dart';
import 'time_entry_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Time Entries'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Consumer2<TimeEntryProvider, ProjectTaskProvider>(
        builder: (context, timeProvider, projectProvider, child) {
          if (timeProvider.entries.isEmpty) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.timer_off, size: 64, color: Colors.grey),
                  SizedBox(height: 16),
                  Text(
                    'No time entries yet',
                    style: TextStyle(fontSize: 18, color: Colors.grey),
                  ),
                  Text(
                    'Tap the + button to add your first entry',
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            );
          }

          // Group entries by project
          final groupedEntries = timeProvider.entriesGroupedByProject;

          return ListView.builder(
            padding: const EdgeInsets.all(8),
            itemCount: groupedEntries.length,
            itemBuilder: (context, index) {
              final projectId = groupedEntries.keys.elementAt(index);
              final projectEntries = groupedEntries[projectId]!;
              final projectName = projectProvider.getProjectName(projectId);
              final totalTime = timeProvider.getTotalTimeForProject(projectId);

              return Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: ExpansionTile(
                  title: Text(
                    projectName,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    'Total: ${totalTime.toStringAsFixed(1)} hours (${projectEntries.length} entries)',
                    style: const TextStyle(color: Colors.grey),
                  ),
                  children: projectEntries.map((entry) {
                    final taskName = projectProvider.getTaskName(entry.taskId);
                    return ListTile(
                      title: Text(taskName),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('${entry.totalTime} hours'),
                          Text(DateFormat('MMM dd, yyyy').format(entry.date)),
                          if (entry.notes.isNotEmpty)
                            Text(
                              'Notes: ${entry.notes}',
                              style: const TextStyle(
                                fontStyle: FontStyle.italic,
                              ),
                            ),
                        ],
                      ),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () {
                          _showDeleteDialog(context, timeProvider, entry.id);
                        },
                      ),
                    );
                  }).toList(),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddTimeEntryScreen()),
          );
        },
        tooltip: 'Add Time Entry',
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showDeleteDialog(
    BuildContext context,
    TimeEntryProvider provider,
    String entryId,
  ) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Delete Entry'),
          content: const Text(
            'Are you sure you want to delete this time entry?',
          ),
          actions: [
            TextButton(
              child: const Text('Cancel'),
              onPressed: () => Navigator.of(context).pop(),
            ),
            TextButton(
              child: const Text('Delete', style: TextStyle(color: Colors.red)),
              onPressed: () {
                provider.deleteTimeEntry(entryId);
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Time entry deleted')),
                );
              },
            ),
          ],
        );
      },
    );
  }
}
