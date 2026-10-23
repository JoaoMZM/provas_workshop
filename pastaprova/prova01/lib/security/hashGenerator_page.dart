import 'dart:math';

import 'package:flutter/material.dart';

class HashgeneratorPage extends StatefulWidget {
  const HashgeneratorPage({super.key});

  @override
  State<HashgeneratorPage> createState() => _HashgeneratorPageState();
}

class _HashgeneratorPageState extends State<HashgeneratorPage> {
  TextEditingController inputText = TextEditingController();
  List opcoes = ['MD5', 'SHA-1', 'SHA-224', 'SHA-256', 'SHA-384', 'SHA-512'];
  String opcaoSelecionada = 'MD5';
  bool useSalt = false;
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
          Text('Hash Generator'),
          TextField(
            controller: inputText,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              hint: Text('Enter text to hash...'),
            ),
          ),
          DropdownButton(
            value: opcaoSelecionada,
            items: List.generate(opcoes.length, (index) {
              return DropdownMenuItem(
                value: opcoes[index],
                child: Text(opcoes[index]),
              );
            }),
            onChanged: (value) {
              setState(() {
                opcaoSelecionada = value.toString();
              });
            },
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Checkbox(
                value: useSalt,
                onChanged: (value) {
                  setState(() {
                    useSalt = value!;
                  });
                },
              ),
              Text('Use salt'),
            ],
          ),
          TextField(
            controller: saltController,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              hint: Text('Salt value...'),
            ),
          ),
          TextButton(
            onPressed: () {
              saltController.text = Random().nextDouble().toString();
            },
            child: Text(
              'Generate Random Salt',
              style: TextStyle(color: Colors.black),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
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
                child: Text('Generate Hash'),
              ),
              IconButton(onPressed: () {
                hashResult.text = '';
                saltController.text = '';
                inputText.text = '';
              }, icon: Icon(Icons.delete)),
            ],
          ),
          TextField(
            readOnly: true,
            controller: hashResult,
            canRequestFocus: false,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              suffixIcon: IconButton(onPressed: () {}, icon: Icon(Icons.copy)),
            ),
          ),
        ],
      ),
    );
  }
}
