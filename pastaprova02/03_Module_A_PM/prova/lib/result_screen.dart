import 'package:flutter/material.dart';
import 'package:prova/services.dart';
import 'package:prova/tp_screen.dart';

class ResultScreen extends StatefulWidget {
  final int id;
  ResultScreen({super.key, required this.id});

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {
  List results = [];
  Map result = {};
  TextEditingController nomeController = TextEditingController();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    carregarTps();
  }

  void carregarTps() async {
    results = await Services.loadResults();
    result = results.firstWhere((r) => r["id"] == widget.id);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Text(''),
        title: Text(
          'Result Detail',
          style: TextStyle(decoration: TextDecoration.underline),
        ),
        actions: [
          FilledButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: Text('Back'),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsetsGeometry.all(16.0),
          child: Column(
            spacing: 16,
            children: [
              Text('Nome do TP: ${result["name"]}'),
              Text('Data de pontuação: ${result["data"]}'),
              Text('Pontuação: ${result["score"]}'),
            ],
          ),
        ),
      ),
    );
  }
}
