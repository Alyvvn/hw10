import 'package:flutter/material.dart';
import 'database_helper.dart';

final dbHelper = DatabaseHelper();

Future<void> main() async {
  // Make sure Flutter bindings and async initialization happen correctly
  WidgetsFlutterBinding.ensureInitialized();
  await dbHelper.init(); // Wait for DB to finish initializing
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SQFlite Demo',
      theme: ThemeData(primarySwatch: Colors.blue),
      debugShowCheckedModeBanner: false,
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  String output = 'Press a button to perform a database operation.';

  void _insert() async {
    Map<String, dynamic> row = {
      DatabaseHelper.columnName: 'Bob',
      DatabaseHelper.columnAge: 23
    };
    final id = await dbHelper.insert(row);
    setState(() {
      output = 'Inserted row id: $id';
    });
  }

  void _query() async {
    final allRows = await dbHelper.queryAllRows();
    setState(() {
      output = 'All rows:\n${allRows.join('\n')}';
    });
  }

  void _update() async {
    Map<String, dynamic> row = {
      DatabaseHelper.columnId: 1,
      DatabaseHelper.columnName: 'Mary',
      DatabaseHelper.columnAge: 32
    };
    final rowsAffected = await dbHelper.update(row);
    setState(() {
      output = 'Updated $rowsAffected row(s)';
    });
  }

  void _delete() async {
    final id = await dbHelper.queryRowCount();
    final rowsDeleted = await dbHelper.delete(id);
    setState(() {
      output = 'Deleted $rowsDeleted row(s): row $id';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SQFlite Example'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.blueAccent, width: 2),
                borderRadius: BorderRadius.circular(10),
              ),
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  ElevatedButton(
                    onPressed: _insert,
                    child: const Text('Insert'),
                  ),
                  const SizedBox(height: 10),
                  ElevatedButton(
                    onPressed: _query,
                    child: const Text('Query'),
                  ),
                  const SizedBox(height: 10),
                  ElevatedButton(
                    onPressed: _update,
                    child: const Text('Update'),
                  ),
                  const SizedBox(height: 10),
                  ElevatedButton(
                    onPressed: _delete,
                    child: const Text('Delete'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Text(
              output,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16, color: Colors.black87),
            ),
          ],
        ),
      ),
    );
  }
}
