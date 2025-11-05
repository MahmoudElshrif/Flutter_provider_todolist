import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todolist/providers/board_provider.dart';
import '../models/board.dart'; // Assuming you have a Board model

class BoardsList extends StatelessWidget {
  final List<Board> boards;

  const BoardsList({Key? key, required this.boards}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var boardprov = Provider.of<BoardModel>(context);
    return ListView.builder(
      padding: const EdgeInsets.all(8),
      itemCount: boards.length,
      itemBuilder: (context, index) {
        final board = boards[index];
        return Card(
          color: Colors.blue,
          elevation: 4,
          margin: const EdgeInsets.symmetric(vertical: 8),
          child: ListTile(
            title: Text(
              board.name,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            subtitle: Text(
              '${board.lists.length} task lists',
              style: const TextStyle(color: Colors.white70),
            ),
            onTap: () {
              boardprov.setBoard(board);
              Navigator.of(context).pushNamed("/tasklist");
            },
          ),
        );
      },
    );
  }
}
