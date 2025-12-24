import 'package:cloud_firestore/cloud_firestore.dart';
import '../domain/task_model.dart';

class TaskRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// Reference to user's task collection
  CollectionReference<Map<String, dynamic>> _taskCollection(String userId) {
    return _firestore
        .collection('users')
        .doc(userId)
        .collection('tasks');
  }

  /// ➕ Add Task
  Future<void> addTask(Task task, String userId) async {
    await _taskCollection(userId).add(task.toMap());
  }

  /// 🔄 Update Task
  Future<void> updateTask(Task task, String userId) async {
    await _taskCollection(userId)
        .doc(task.id)
        .update(task.toMap());
  }

  /// ❌ Delete Task
  Future<void> deleteTask(String taskId, String userId) async {
    await _taskCollection(userId).doc(taskId).delete();
  }

  /// 📥 Get Tasks (sorted by due date)
  Stream<List<Task>> getTasks(String userId) {
    return _taskCollection(userId)
        .orderBy('dueDate')
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map(
                (doc) => Task.fromMap(
                  id: doc.id,
                  map: doc.data(),
                ),
              )
              .toList(),
        );
  }
}
