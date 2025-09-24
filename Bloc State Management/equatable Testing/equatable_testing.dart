import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: EquatableTesting(),
  ));
}

class EquatableTesting extends StatefulWidget {
  const EquatableTesting({super.key});
  
  @override
  State<EquatableTesting> createState() => _EquatableTestingState();
}

class _EquatableTestingState extends State<EquatableTesting> {
  final TextEditingController name1Controller = TextEditingController();
  final TextEditingController age1Controller = TextEditingController();
  final TextEditingController name2Controller = TextEditingController();
  final TextEditingController age2Controller = TextEditingController();

  bool? isEqual;
  int? hash1;
  int? hash2;

  void comparePersons() {
    if (name1Controller.text.isEmpty ||
        age1Controller.text.isEmpty ||
        name2Controller.text.isEmpty ||
        age2Controller.text.isEmpty) {
      return;
    }

    Person person1 = Person(
      name: name1Controller.text,
      age: int.tryParse(age1Controller.text) ?? 0,
    );
    Person person2 = Person(
      name: name2Controller.text,
      age: int.tryParse(age2Controller.text) ?? 0,
    );

    setState(() {
      isEqual = person1 == person2;
      hash1 = person1.hashCode;
      hash2 = person2.hashCode;
    });
  }

  void resetFields() {
    setState(() {
      name1Controller.clear();
      age1Controller.clear();
      name2Controller.clear();
      age2Controller.clear();
      isEqual = null;
      hash1 = null;
      hash2 = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue.shade50,
      appBar: AppBar(
        title: const Text("Compare Two Persons"),
        backgroundColor: Colors.indigo,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text(
              'Person 1 Details',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: name1Controller,
              decoration: const InputDecoration(
                labelText: 'Name',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: age1Controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Age',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Person 2 Details',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: name2Controller,
              decoration: const InputDecoration(
                labelText: 'Name',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: age2Controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Age',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: comparePersons,
              icon: const Icon(Icons.compare_arrows),
              label: const Text('Compare'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.indigo,
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton.icon(
              onPressed: resetFields,
              icon: const Icon(Icons.refresh),
              label: const Text('Reset'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
              ),
            ),
            const SizedBox(height: 30),
            if (isEqual != null)
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: isEqual! ? Colors.green[100] : Colors.red[100],
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: isEqual! ? Colors.green : Colors.red,
                    width: 2,
                  ),
                ),
                child: Column(
                  children: [
                    Text(
                      'Result: ${isEqual! ? "Equal ✅" : "Not Equal ❌"}',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: isEqual! ? Colors.green : Colors.red,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text("HashCode (Person 1): $hash1"),
                    Text("HashCode (Person 2): $hash2"),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class Person extends Equatable {
  final String name;
  final int age;

  const Person({required this.name, required this.age});

  @override
  List<Object?> get props => [name, age];
}
