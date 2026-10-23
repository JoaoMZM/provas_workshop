import 'package:flutter/material.dart';
import 'package:prova/result_screen.dart';
import 'package:prova/services.dart';

class ResultsScreen extends StatefulWidget {
  const ResultsScreen({super.key});

  @override
  State<ResultsScreen> createState() => _ResultsScreenState();
}

class _ResultsScreenState extends State<ResultsScreen> {
  List results = [];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    carregarTps();
  }

  void carregarTps() async {
    results = await Services.loadResults();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Result',
          style: TextStyle(decoration: TextDecoration.underline),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsetsGeometry.all(16),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(child: Text('Date')),
                  Expanded(child: Text('TP Name')),
                  Expanded(child: Text('Score')),
                ],
              ),
              Container(
                width: double.maxFinite,
                height: 1,
                color: Colors.black,
              ),
              ...List.generate(results.length, (index) {
                Map mark = results[index];
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            ResultScreen(id: results[index]["id"]),
                      ),
                    );
                  },
                  child: Container(
                    margin: EdgeInsets.all(16),
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      border: Border.all(),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(child: Text(mark['data'])),
                        Expanded(child: Text(mark['name'])),
                        Expanded(child: Text(mark['score'])),
                      ],
                    ),
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
