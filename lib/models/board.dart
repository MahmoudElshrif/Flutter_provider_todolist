import 'package:todolist/models/todolist.dart';

class Board {
  String name;
  List<Todolist> lists = [];

  Board(this.name) {
    lists.add(Todolist("list1"));
    lists.add(Todolist("list2"));
    lists.add(Todolist("list3"));
  }
}
