import 'package:flutter/material.dart';
import 'database_helper.dart';

// Here we are using a global variable. You can use something like get_it in a production app.
final dbHelper = DatabaseHelper();

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dbHelper.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SQFlite Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('sqflite'),
      ),
      body: Center(
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.blueGrey.shade200),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              SizedBox(
                width: 220,
                child: ElevatedButton(
                  onPressed: _insert,
                  child: const Text('insert'),
                ),
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: 220,
                child: ElevatedButton(
                  onPressed: _query,
                  child: const Text('query'),
                ),
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: 220,
                child: ElevatedButton(
                  onPressed: _update,
                  child: const Text('update'),
                ),
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: 220,
                child: ElevatedButton(
                  onPressed: _delete,
                  child: const Text('delete'),
                ),
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: 220,
                child: ElevatedButton(
                  onPressed: _queryById,
                  child: const Text('query by id (1)'),
                ),
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: 220,
                child: ElevatedButton(
                  onPressed: _deleteAll,
                  child: const Text('delete all'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Button onPressed methods
  void _insert() async {
    final row = {
      DatabaseHelper.columnName: 'Bob',
      DatabaseHelper.columnAge: 23,
    };
    final id = await dbHelper.insert(row);
    debugPrint('inserted row id: $id');
  }

  void _query() async {
    final allRows = await dbHelper.queryAllRows();
    debugPrint('query all rows:');
    for (final row in allRows) {
      debugPrint(row.toString());
    }
  }

  void _update() async {
    final row = {
      DatabaseHelper.columnId: 1,
      DatabaseHelper.columnName: 'Mary',
      DatabaseHelper.columnAge: 32,
    };
    final rowsAffected = await dbHelper.update(row);
    debugPrint('updated $rowsAffected row(s)');
  }

  void _delete() async {
    // Assuming that the number of rows is the id for the last row.
    final id = await dbHelper.queryRowCount();
    final rowsDeleted = await dbHelper.delete(id);
    debugPrint('deleted $rowsDeleted row(s): row $id');
  }

  void _queryById() async {
    final row = await dbHelper.queryById(1);
    debugPrint('query by id(1): ${row?.toString()}');
  }

  void _deleteAll() async {
    final rows = await dbHelper.deleteAll();
    debugPrint('deleted all rows: $rows');
  }
}
