import 'package:flutter/material.dart';
import 'package:prova/services.dart';
import 'package:prova/tp_screen.dart';

class EdittpScreen extends StatefulWidget {
  final bool edit;
  final int? id;
  EdittpScreen({super.key, required this.edit, this.id});

  @override
  State<EdittpScreen> createState() => _EdittpScreenState();
}

class _EdittpScreenState extends State<EdittpScreen> {
  List tps = [];
  TextEditingController nomeController = TextEditingController();
  List opcoes = ['Module A', 'Module B', 'Module C', 'Module D'];
  String selected = 'Module A';
  List marks = [];
  bool adicionando = false;
  TextEditingController pageNameController = TextEditingController();
  TextEditingController numeroController = TextEditingController();
  TextEditingController descricaontroller = TextEditingController();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    carregarTps();
  }

  void carregarTps() async {
    tps = await Services.loadTps();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Text(''),
        title: Text('Edit TP'),
        actions: [
          FilledButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: Text('Cancel'),
          ),
          SizedBox(width: 4),
          FilledButton(
            onPressed: () async {
              Map tp = {
                "id": tps.length + 1,
                "nome": nomeController.text,
                "module": selected,
                "maxScore": marks.length,
                "marks": marks,
              };
              tps.add(tp);
              print(tps);
              await Services.saveTps(tps);
              Navigator.pop(context);
            },
            child: Text('Save'),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsetsGeometry.all(16.0),
          child: Column(
            spacing: 16,
            children: [
              TextField(
                controller: nomeController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  label: Text('TP Name'),
                ),
              ),
              DropdownButton(
                value: selected,
                items: List.generate(opcoes.length, (index) {
                  return DropdownMenuItem(
                    value: opcoes[index],
                    child: Text(opcoes[index]),
                  );
                }),
                onChanged: (value) {
                  setState(() {
                    selected = value.toString();
                  });
                },
              ),
              Text('Scoring Items'),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(child: Text('Page')),
                  Expanded(child: Text('Number')),
                  Expanded(child: Text('Description')),
                ],
              ),
              Container(
                width: double.maxFinite,
                height: 1,
                color: Colors.black,
              ),
              ...List.generate(marks.length, (index) {
                Map mark = marks[index];
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(child: Text(mark['name'])),
                    Expanded(child: Text(mark['number'])),
                    Expanded(child: Text(mark['description'])),
                    IconButton(onPressed: () {}, icon: Icon(Icons.edit)),
                  ],
                );
              }),
              adicionando
                  ? Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(
                          width: 200,
                          child: TextField(
                            controller: pageNameController,
                            decoration: InputDecoration(
                              border: OutlineInputBorder(),
                              hint: Text('Nome da página'),
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 200,
                          child: TextField(
                            controller: numeroController,
                            decoration: InputDecoration(
                              border: OutlineInputBorder(),
                              hint: Text('Número do item'),
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 200,
                          child: TextField(
                            controller: descricaontroller,
                            decoration: InputDecoration(
                              border: OutlineInputBorder(),
                              hint: Text('Conteúdo da pontuação'),
                            ),
                          ),
                        ),
                        IconButton(
                          onPressed: () {
                            Map mark = {
                              "id": marks.length + 1,
                              "name": pageNameController.text,
                              "number": numeroController.text,
                              "description": descricaontroller.text,
                            };
                            pageNameController.clear();
                            numeroController.clear();
                            descricaontroller.clear();

                            setState(() {
                              adicionando = false;
                              marks.add(mark);
                            });
                          },
                          icon: Icon(Icons.check),
                        ),
                      ],
                    )
                  : SizedBox.shrink(),
              IconButton(
                onPressed: () {
                  setState(() {
                    adicionando = true;
                  });
                },
                icon: Icon(Icons.add),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
