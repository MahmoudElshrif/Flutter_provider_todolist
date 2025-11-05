import 'package:flutter/material.dart';
import 'package:todolist/models/board.dart';

class BoardModel extends ChangeNotifier {
  Board? board;

  void setBoard(Board board) {
    this.board = board;
    notifyListeners();
  }

  
}
