import 'dart:io';

import 'package:flutter/material.dart';

class FilehashPage extends StatefulWidget {
  const FilehashPage({super.key});

  @override
  State<FilehashPage> createState() => FilehashPageState();
}

class FilehashPageState extends State<FilehashPage> {
  List results = ['MD5', 'SHA-1', 'SHA-256', 'SHA-512'];
  String result1 = '';
  String result2 = '';
  String result3 = '';
  String result4 = '';
  String result5 = '';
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
          Text('File Hash Calculator'),
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(),
            ),
            width: double.maxFinite,
            height: 200,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Icon(Icons.file_copy, size: 64),
                SizedBox(width: double.maxFinite),
                FilledButton(onPressed: () {}, child: Text('Select File')),
                Text('No file selected'),
              ],
            ),
          ),
          SizedBox(height: 16),
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [Text('File Name'), Text('Sample.txt')],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [Text('File Size'), Text('0.05 KB')],
                ),
              ],
            ),
          ),
          FilledButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    'Erro! Nenhum arquivo selecionado',
                    style: TextStyle(color: Colors.red),
                  ),
                  backgroundColor: const Color.fromARGB(255, 255, 153, 153),
                ),
              );
            },
            child: Text('Calculate'),
          ),
          Text('Hash Results'),
          ...List.generate(results.length, (index) {
            return Container(
              width: double.maxFinite,
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(),
              ),
              margin: EdgeInsets.only(bottom: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(results[index]),
                  IconButton(onPressed: () {}, icon: Icon(Icons.copy)),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}
