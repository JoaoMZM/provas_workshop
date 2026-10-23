import 'dart:math';

import 'package:flutter/material.dart';

class BasePage extends StatefulWidget {
  const BasePage({super.key});

  @override
  State<BasePage> createState() => _BasePageState();
}

class _BasePageState extends State<BasePage> {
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
          Text('Base64 Enconder/Decoder'),
          TextField(
            controller: inputText,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              hint: Text('Enter text to encode/decode'),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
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
                    child: Text('Encode'),
                  ),
                  FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: Colors.white,
                      textStyle: TextStyle(color: Colors.black),
                    ),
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
                    child: Text(
                      'Decode',
                      style: TextStyle(color: Colors.black),
                    ),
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
            ],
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
