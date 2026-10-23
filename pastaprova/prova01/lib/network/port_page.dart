import 'dart:math';

import 'package:flutter/material.dart';

class PortPage extends StatefulWidget {
  const PortPage({super.key});

  @override
  State<PortPage> createState() => _PortPageState();
}

class _PortPageState extends State<PortPage> {
  TextEditingController inputText = TextEditingController();
  TextEditingController saltController = TextEditingController();
  TextEditingController hashResult = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(),
      ),
      child: Column(
        children: [
          Text('Port Checker'),
          TextField(
            controller: inputText,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              hint: Text('google.com ou 8.8.8.8'),
            ),
          ),
          TextField(
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              hint: Text('443'),
            ),
          ),
          Row(
            children: [
              FilledButton(
                onPressed: () {
                  if (inputText.text.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'Erro! Campo vazio',
                          style: TextStyle(color: Colors.red),
                        ),
                        backgroundColor: const Color.fromARGB(
                          255,
                          255,
                          153,
                          153,
                        ),
                      ),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'Sucesso',
                          style: TextStyle(color: Colors.green),
                        ),
                        backgroundColor: const Color.fromARGB(
                          255,
                          153,
                          255,
                          158,
                        ),
                      ),
                    );
                    hashResult.text = Random().nextDouble().toString();
                  }
                },
                child: Text('Check port'),
              ),
            ],
          ),
          IconButton(
            onPressed: () {
              hashResult.text = '';
              saltController.text = '';
              inputText.text = '';
            },
            icon: Icon(Icons.delete),
          ),
          TextField(
            readOnly: true,
            controller: hashResult,
            canRequestFocus: false,
            decoration: InputDecoration(
              label: Text('Base64 Result'),
              border: OutlineInputBorder(),
              suffixIcon: IconButton(onPressed: () {}, icon: Icon(Icons.copy)),
            ),
          ),
        ],
      ),
    );
  }
}
