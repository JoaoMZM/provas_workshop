import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:prova/notifiers.dart';
import 'package:prova/services.dart';
import 'package:prova/tp_screen.dart';
import 'package:intl/intl.dart';

class MarkScreen extends StatefulWidget {
  final int id;
  MarkScreen({super.key, required this.id});

  @override
  State<MarkScreen> createState() => _MarkScreenState();
}

class _MarkScreenState extends State<MarkScreen> {
  List tps = [];
  List results = [];
  TextEditingController nomeController = TextEditingController();
  List opcoes = ['Module A', 'Module B', 'Module C', 'Module D'];
  String selected = 'Module A';
  List marks = [];
  DateTime? dataSelected;
  String dataSelectedReal = "";
  Map tp = {};
  bool adicionando = false;
  TextEditingController dataController = TextEditingController();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    carregarTps();
  }

  void carregarTps() async {
    tps = await Services.loadTps();
    results = await Services.loadResults();
    tp = tps.firstWhere((tp) => tp["id"] == widget.id);
    marks = tp["marks"];
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Text(''),
        title: Text(
          'Mark',
          style: TextStyle(decoration: TextDecoration.underline),
        ),
        actions: [
          SizedBox(width: 4),
          FilledButton(
            onPressed: () async {
              Map result = {
                "id": results.length + 1,
                "data": dataSelectedReal,
                "name": tp["nome"],
                "score":
                    '${marks.length}/${marks.length} (${marks.length / marks.length * 100}%)',
              };
              results.add(result);
              await Services.saveResults(results);
              selectedPageNotifier.value = 3;
              Navigator.pop(context);
            },
            child: Text('Submit'),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsetsGeometry.all(16.0),
          child: Column(
            spacing: 16,
            children: [
              TextField(
                controller: dataController,
                readOnly: true,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  suffixIcon: IconButton(
                    onPressed: () async {
                      dataSelected = await showDatePicker(
                        context: context,
                        firstDate: DateTime(2000),
                        lastDate: DateTime(2100),
                      );
                      if (dataSelected != null) {
                        dataSelectedReal =
                            '${dataSelected!.year}-${dataSelected!.month}-${dataSelected!.day}';
                        setState(() {
                          dataController.text = dataSelectedReal;
                        });
                      }
                    },
                    icon: Icon(Icons.calendar_month),
                  ),
                ),
              ),
              Text('Total Score: ${marks.length}/${marks.length}'),
              Text('Checked: ${marks.length}/${marks.length}'),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(child: Text('Page')),
                  Expanded(child: Text('Number')),
                  Expanded(child: Text('Description')),
                ],
              ),
              Container(
                width: double.maxFinite,
                height: 1,
                color: Colors.black,
              ),
              ...List.generate(marks.length, (index) {
                Map mark = marks[index];
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(child: Text(mark['name'])),
                    Expanded(child: Text(mark['number'])),
                    Expanded(child: Text(mark['description'])),
                    IconButton(onPressed: () {}, icon: Icon(Icons.check)),
                  ],
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
