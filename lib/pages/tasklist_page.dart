import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todolist/providers/board_provider.dart';
import 'package:todolist/models/board.dart';

class TaskListPage extends StatelessWidget {
  const TaskListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Task Lists')),
      body: Consumer<BoardModel>(
        builder: (context, boardModel, child) {
          final Board? currentBoard = boardModel.board;

          if (currentBoard == null) {
            return const Center(child: Text('No board selected'));
          }

          return ListView.builder(
            itemCount: currentBoard.lists.length,
            itemBuilder: (context, index) {
              final todoList = currentBoard.lists[index];
              return Card(
                margin: const EdgeInsets.all(8.0),
                child: ListTile(
                  title: Text(todoList.name),
                  trailing: Chip(label: Text('${todoList.tasks.length} tasks')),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
