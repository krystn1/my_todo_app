import 'package:hive/hive.dart';

class ToDoDatabase {

  List toDoList = [];

  // refernce the box
  final _mybox = Hive.box("mybox");

  // Run this method if this is the first time ever opening this app
  void createInitialData() {
    toDoList = [
      ["Make tutorial", false],
      ["Do exercise", false]
    ];
  }

  // Load the data from the database
  void loadData(){
   toDoList = _mybox.get("TODOLIST");
  }

  // Update the database
  void updateDatabase() {
   _mybox.put("TODOLIST", toDoList);
  }
}