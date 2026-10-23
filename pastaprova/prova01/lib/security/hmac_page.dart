import 'dart:math';

import 'package:flutter/material.dart';

class HmacPage extends StatefulWidget {
  const HmacPage({super.key});

  @override
  State<HmacPage> createState() => _HmacPageState();
}

class _HmacPageState extends State<HmacPage> {
  List opcoes = ['HMAC-MD5', 'HMAC-SHA-1', 'HMAC-SHA-256', 'HMAC-SHA-512'];
  String opcaoSelecionada = 'HMAC-MD5';
  TextEditingController result = TextEditingController();
  TextEditingController inputText = TextEditingController();
  TextEditingController keyText = TextEditingController();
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
          Text('HMAC Generator'),
          TextField(
            controller: inputText,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              hint: Text('Enter text...'),
            ),
          ),
          SizedBox(height: 24),
          TextField(
            controller: keyText,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              hint: Text('Enter secret Key...'),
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
          FilledButton(
            onPressed: () {
              if (inputText.text.isEmpty || keyText.text.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      'Erro! Campos vazios',
                      style: TextStyle(color: Colors.red),
                    ),
                    backgroundColor: const Color.fromARGB(255, 255, 153, 153),
                  ),
                );
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      'Sucesso',
                      style: TextStyle(color: Colors.green),
                    ),
                    backgroundColor: const Color.fromARGB(255, 153, 255, 158),
                  ),
                );
                result.text = Random().nextDouble().toString();
              }
            },
            child: Text('Generate Hash'),
          ),
          TextField(
            readOnly: true,
            canRequestFocus: false,
            controller: result,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              label: Text('Result:'),
              suffixIcon: IconButton(onPressed: () {}, icon: Icon(Icons.copy)),
            ),
          ),
        ],
      ),
    );
  }
}
