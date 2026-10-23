import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  Map perfil = {};
  bool pass = false;
  bool method = false;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    readJson();
  }

  void readJson() async {
    final response = await rootBundle.loadString('assets/goalpass.json');
    Map data = await jsonDecode(response)["profile"];
    setState(() {
      perfil = data;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Profile')),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsetsGeometry.all(16),
          child: Column(
            children: [
              Row(
                spacing: 16,
                children: [
                  Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      border: Border.all(),
                      shape: BoxShape.circle,
                    ),
                    child: Text('M'),
                  ),
                  Text(perfil["email"]),
                ],
              ),
              Row(
                children: [
                  Text('Fan Zone pass Default'),
                  Switch(
                    value: pass,
                    onChanged: (value) {
                      setState(() {
                        pass = value;
                      });
                    },
                  ),
                ],
              ),
              Row(
                children: [
                  Text('Favourite Teams Alert'),
                  DropdownButton(items: [], onChanged: (value) {})
                ],
              ),
              Row(
                children: [
                  Text('Remember Payment Method'),
                  Switch(
                    value: method,
                    onChanged: (value) {
                      setState(() {
                        method = value;
                      });
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
