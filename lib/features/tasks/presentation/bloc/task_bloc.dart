import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../domain/task_model.dart';
import '../../data/task_repository.dart';

/// ================= EVENTS =================

abstract class TaskEvent extends Equatable {
  const TaskEvent();

  @override
  List<Object?> get props => [];
}

class LoadTasks extends TaskEvent {}

class AddTask extends TaskEvent {
  final Task task;
  const AddTask(this.task);
}

class UpdateTask extends TaskEvent {
  final Task task;
  const UpdateTask(this.task);
}

class DeleteTask extends TaskEvent {
  final String taskId;
  const DeleteTask(this.taskId);
}

/// ================= STATES =================

abstract class TaskState extends Equatable {
  const TaskState();

  @override
  List<Object?> get props => [];
}

class TaskInitial extends TaskState {}

class TaskLoading extends TaskState {}

class TaskLoaded extends TaskState {
  final List<Task> tasks;
  const TaskLoaded(this.tasks);
}

class TaskError extends TaskState {
  final String message;
  const TaskError(this.message);
}

/// ================= BLOC =================

class TaskBloc extends Bloc<TaskEvent, TaskState> {
  final TaskRepository _taskRepository = TaskRepository();
  final String userId = FirebaseAuth.instance.currentUser!.uid;

  TaskBloc() : super(TaskInitial()) {
    on<LoadTasks>(_onLoadTasks);
    on<AddTask>(_onAddTask);
    on<UpdateTask>(_onUpdateTask);
    on<DeleteTask>(_onDeleteTask);
  }

  void _onLoadTasks(
    LoadTasks event,
    Emitter<TaskState> emit,
  ) {
    emit(TaskLoading());
    _taskRepository.getTasks(userId).listen(
      (tasks) {
        emit(TaskLoaded(tasks));
      },
      onError: (e) {
        emit(TaskError(e.toString()));
      },
    );
  }

  Future<void> _onAddTask(
    AddTask event,
    Emitter<TaskState> emit,
  ) async {
    await _taskRepository.addTask(event.task, userId);
  }

  Future<void> _onUpdateTask(
    UpdateTask event,
    Emitter<TaskState> emit,
  ) async {
    await _taskRepository.updateTask(event.task, userId);
  }

  Future<void> _onDeleteTask(
    DeleteTask event,
    Emitter<TaskState> emit,
  ) async {
    await _taskRepository.deleteTask(event.taskId, userId);
  }
}
