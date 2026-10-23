import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

import 'package:flutter/material.dart';

class AesPage extends StatefulWidget {
  const AesPage({super.key});

  @override
  State<AesPage> createState() => _AesPageState();
}

class _AesPageState extends State<AesPage> {
  TextEditingController inputText = TextEditingController();
  TextEditingController vitext = TextEditingController(
    text: '0001020304056010283NJA919SCM91NXZ',
  );
  TextEditingController encryptKeyController = TextEditingController();
  List opcoes = ['AES-128', 'AES-192', 'AES-256'];
  List opcoes2 = ['CBC', 'ECB'];
  String opcaoSelecionada = 'AES-128';
  String opcaoSelecionada2 = 'CBC';
  bool igonre = false;
  TextEditingController result = TextEditingController();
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
          Text('Symmetric Encryption (AES)'),
          TextField(
            controller: inputText,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              hint: Text('Enter text to encrypt/decrypt'),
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
          DropdownButton(
            value: opcaoSelecionada2,
            items: List.generate(opcoes2.length, (index) {
              return DropdownMenuItem(
                value: opcoes2[index],
                child: Text(opcoes2[index]),
              );
            }),
            onChanged: (value) {
              setState(() {
                opcaoSelecionada = value.toString();
              });
            },
          ),
          TextField(
            controller: vitext,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              label: Text('IV (Initialization Vector)'),
            ),
          ),
          Text('CBC mode: 16 bytes = 32 hexadecimal characters'),
          TextField(
            controller: encryptKeyController,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              label: Text('Encryption Key'),
            ),
          ),
          Text('AES-128 = 16 bytes | AES-192 = 24 bytes | AES-256 = 32 bytes'),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Checkbox(
                value: igonre,
                onChanged: (value) {
                  setState(() {
                    igonre = value!;
                  });
                },
              ),
              Text('Ignore Key Length (auto-pad/truncate)'),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              FilledButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        'Sucesso',
                        style: TextStyle(color: Colors.green),
                      ),
                      backgroundColor: const Color.fromARGB(255, 153, 255, 158),
                    ),
                  );
                  setState(() {
                    result.text = Random().nextDouble().toString();
                  });
                },
                child: Text('Encrypt'),
              ),
              FilledButton(
                onPressed: () {},
                style: FilledButton.styleFrom(backgroundColor: Colors.white),
                child: Text('Decrypt', style: TextStyle(color: Colors.black)),
              ),
            ],
          ),
          TextField(
            readOnly: true,
            canRequestFocus: false,
            controller: result,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              label: Text('Result:'),
              suffixIcon: result.text.isNotEmpty
                  ? IconButton(onPressed: () {}, icon: Icon(Icons.copy))
                  : null,
            ),
          ),
        ],
      ),
    );
  }
}
