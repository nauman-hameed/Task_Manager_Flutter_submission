import 'package:flutter/material.dart';
import '../services/firebase_service.dart';
import '../models/task_model.dart';
import 'add_task_screen.dart';
import 'update_task_screen.dart';

class HomeScreen extends StatelessWidget {
  final FirebaseService firebaseService = FirebaseService();

  HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Task Manager")),
      body: StreamBuilder<List<Task>>(
        stream: firebaseService.getTasks(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final tasks = snapshot.data!;

          return ListView.builder(
            itemCount: tasks.length,
            itemBuilder: (context, index) {
              final task = tasks[index];
              return ListTile(
                title: Text(task.title),
                subtitle: Text(task.description),
                trailing: Icon(
                  task.isCompleted
                      ? Icons.check_circle
                      : Icons.pending,
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          UpdateTaskScreen(task: task),
                    ),
                  );
                },
                onLongPress: () =>
                    firebaseService.deleteTask(task.id),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const AddTaskScreen(),
            ),
          );
        },
      ),
    );
  }
}