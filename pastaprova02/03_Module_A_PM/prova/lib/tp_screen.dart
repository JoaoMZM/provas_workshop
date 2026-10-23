import 'package:flutter/material.dart';
import 'package:prova/edittp_screen.dart';
import 'package:prova/services.dart';

class TpScreen extends StatefulWidget {
  const TpScreen({super.key});

  @override
  State<TpScreen> createState() => _TpScreenState();
}

class _TpScreenState extends State<TpScreen> {
  List tps = [];
  List tpsFiltrados = [];
  TextEditingController searchController = TextEditingController();
  List selecionados = [];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    carregarTps();
  }

  void pesquisar(String value) {
    setState(() {
      tpsFiltrados = tps.where((tp) => tp["nome"].contains(value)).toList();
    });
  }

  void carregarTps() async {
    tps = await Services.loadTps();
    tpsFiltrados = tps;
    setState(() {});
  }

  void filtar() async {
    setState(() {
      tpsFiltrados = tps
          .where((tp) => selecionados.contains(tp["module"]))
          .toList();
    });
    if (selecionados.isEmpty) tpsFiltrados = tps;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'TP',
          style: TextStyle(decoration: TextDecoration.underline),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => EdittpScreen(edit: false)),
          );
        },
        child: Icon(Icons.add),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsetsGeometry.all(16),
          child: Column(
            children: [
              TextField(
                controller: searchController,
                onChanged: (value) {
                  pesquisar(value);
                },
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  hint: Text('Pesquisa'),
                  suffixIcon: Icon(Icons.search),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  FilledButton(
                    onPressed: () {
                      if (selecionados.contains('Module A')) {
                        setState(() {
                          selecionados.remove('Module A');
                        });
                      } else {
                        setState(() {
                          selecionados.add('Module A');
                        });
                      }
                      filtar();
                    },

                    style: FilledButton.styleFrom(
                      backgroundColor: selecionados.contains('Module A')
                          ? Colors.blue
                          : Colors.white,
                      textStyle: TextStyle(
                        color: selecionados.contains('Module A')
                            ? Colors.white
                            : Colors.black,
                      ),
                    ),
                    child: Text(
                      'Module A',
                      style: TextStyle(
                        color: selecionados.contains('Module A')
                            ? Colors.white
                            : Colors.black,
                      ),
                    ),
                  ),
                  FilledButton(
                    onPressed: () {
                      if (selecionados.contains('Module B')) {
                        setState(() {
                          selecionados.remove('Module B');
                        });
                      } else {
                        setState(() {
                          selecionados.add('Module B');
                        });
                      }
                      filtar();
                    },

                    style: FilledButton.styleFrom(
                      backgroundColor: selecionados.contains('Module B')
                          ? Colors.blue
                          : Colors.white,
                      textStyle: TextStyle(
                        color: selecionados.contains('Module B')
                            ? Colors.white
                            : Colors.black,
                      ),
                    ),
                    child: Text(
                      'Module B',
                      style: TextStyle(
                        color: selecionados.contains('Module B')
                            ? Colors.white
                            : Colors.black,
                      ),
                    ),
                  ),
                  FilledButton(
                    onPressed: () {
                      if (selecionados.contains('Module C')) {
                        setState(() {
                          selecionados.remove('Module C');
                        });
                      } else {
                        setState(() {
                          selecionados.add('Module C');
                        });
                      }
                      filtar();
                    },

                    style: FilledButton.styleFrom(
                      backgroundColor: selecionados.contains('Module C')
                          ? Colors.blue
                          : Colors.white,
                      textStyle: TextStyle(
                        color: selecionados.contains('Module C')
                            ? Colors.white
                            : Colors.black,
                      ),
                    ),
                    child: Text(
                      'Module C',
                      style: TextStyle(
                        color: selecionados.contains('Module C')
                            ? Colors.white
                            : Colors.black,
                      ),
                    ),
                  ),
                  FilledButton(
                    onPressed: () {
                      if (selecionados.contains('Module D')) {
                        setState(() {
                          selecionados.remove('Module D');
                        });
                      } else {
                        setState(() {
                          selecionados.add('Module D');
                        });
                      }
                      filtar();
                    },

                    style: FilledButton.styleFrom(
                      backgroundColor: selecionados.contains('Module D')
                          ? Colors.blue
                          : Colors.white,
                      textStyle: TextStyle(
                        color: selecionados.contains('Module D')
                            ? Colors.white
                            : Colors.black,
                      ),
                    ),
                    child: Text(
                      'Module D',
                      style: TextStyle(
                        color: selecionados.contains('Module D')
                            ? Colors.white
                            : Colors.black,
                      ),
                    ),
                  ),
                ],
              ),
              Expanded(
                child: GridView.builder(
                  itemCount: tpsFiltrados.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                  ),
                  itemBuilder: (context, index) {
                    Map tp = tpsFiltrados[index];
                    return Container(
                      padding: EdgeInsets.all(16),
                      margin: EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        color: tp["module"] == 'Module A'
                            ? Colors.blue
                            : (tp["module"] == 'Module B'
                                  ? Colors.amber
                                  : tp["module"] == 'Module C'
                                  ? Colors.red
                                  : Colors.blueGrey),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        spacing: 8,
                        children: [
                          Text('Nome: ${tp["nome"]}'),
                          Text('Módulo: ${tp["module"]}'),
                          Text('Pontuação máxima: ${tp["maxScore"]}'),
                          IconButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      EdittpScreen(edit: true, id: tp["id"]),
                                ),
                              );
                            },
                            icon: Icon(Icons.edit),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
