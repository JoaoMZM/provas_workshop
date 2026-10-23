import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class BookPage extends StatefulWidget {
  const BookPage({super.key});

  @override
  State<BookPage> createState() => _BookPageState();
}

class _BookPageState extends State<BookPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Booking Confirm'),
      ),
      body: Column(
        children: [
          Text('You are going to book: ')
        ],
      ),
    );
  }
}