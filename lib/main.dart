import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todolist/models/board.dart';
import 'package:todolist/pages/boards_page.dart';
import 'package:todolist/pages/tasklist_page.dart';
import 'package:todolist/providers/board_provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    List<Board> boards = [];
    boards.add(Board("board1"));
    boards.add(Board("board2"));
    boards.add(Board("board3"));
    return MultiProvider(
      providers: [ListenableProvider(create: (context) => BoardModel())],
      child: MaterialApp(
        title: 'Flutter Demo',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
        routes: {
          "/home": (context) => BoardsList(boards: boards),
          "/tasklist": (context) => TaskListPage(),
        },
        initialRoute: "/home",
      ),
    );
  }
}
