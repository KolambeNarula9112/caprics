import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Drag & Drop',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: DragDropExample(),
    );
  }
}

class DragDropExample extends StatefulWidget {
  @override
  _DragDropExampleState createState() => _DragDropExampleState();
}

class _DragDropExampleState extends State<DragDropExample> {
  List<String> items = ["Item 1", "Item 2", "Item 3"];
  List<String> droppedItems = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Drag & Drop Example")),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: items.length,
              itemBuilder: (context, index) {
                final item = items[index];
                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Draggable<String>(
                    data: item,
                    feedback: Material(
                      child: Container(
                        padding: EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(25),
                          border: Border.all(),
                          color: Colors.blueAccent,
                        ),
                        child: Text(item, style: TextStyle(color: Colors.white)),
                      ),
                    ),
                    childWhenDragging: Container(
                      padding: EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(25),
                        border: Border.all(),
                        color: Colors.grey,
                      ),
                      child: Text(item, style: TextStyle(color: Colors.white)),
                    ),
                    child: Container(
                      padding: EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(25),
                        border: Border.all(),
                        color: Colors.blueAccent,
                      ),
                      child: Text(item, style: TextStyle(color: Colors.white)),
                    ),
                  ),
                );
              },
            ),
          ),
          DragTarget<String>(
            builder: (context, candidateData, rejectedData) {
              return Container(
                height: 100,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.grey.withOpacity(0.2)),
                  color: Colors.grey.shade200,
                ),
                alignment: Alignment.center,
                child: Text(
                  "Drop Here",
                  style: TextStyle(color: Colors.black54),
                ),
              );
            },
            onWillAccept: (data) => true,
            onAccept: (data) {
              setState(() {
                items.remove(data);
                droppedItems.add(data);
              });
            },
          ),
          Expanded(
            child: ListView.builder(
              itemCount: droppedItems.length,
              itemBuilder: (context, index) {
                final item = droppedItems[index];
                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    padding: EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(25),
                      border: Border.all(),
                      color: Colors.greenAccent,
                    ),
                    child: Text(item, style: TextStyle(color: Colors.white)),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
