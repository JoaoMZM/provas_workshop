import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:project/services.dart';

class TicketsPage extends StatefulWidget {
  const TicketsPage({super.key});

  @override
  State<TicketsPage> createState() => _TicketsPageState();
}

class _TicketsPageState extends State<TicketsPage> {
  List tickets = [];
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    carregar();
  }

  void carregar() async {
    tickets = await Services.loadTickets();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('My Tickets')),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsetsGeometry.all(16),
          child: Column(
            children: [
              Text('List of my tickets'),
              Expanded(
                child: ListView.builder(
                  itemCount: tickets.length,
                  itemBuilder: (context, index) {
                    Map ticket = tickets[index];
                    return Container(
                      margin: EdgeInsets.all(16),
                      padding: EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        border: Border.all(),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        children: [
                          Text('Number: ${ticket["ticketId"].toString()}'),
                          Text('Stadium: ${ticket["stadium"]}'),
                          Text('Name: ${ticket["homeTeam"]} VS ${ticket["awayTeam"]}'),
                          Text('Seats: ${ticket["seats"].toString()}'),
                          Text('Date: ${ticket["date"]} $ticket["time]'),
                          Text('Quantity: ${ticket["ticketCount"]}'),
                          Text('Price: ${ticket["total"]}'),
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
