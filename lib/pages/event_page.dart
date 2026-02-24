import 'package:flutter/material.dart';


class EventPage extends StatefulWidget {
  const EventPage ({super.key});

  @override
  State<EventPage> createState() => _State();
}

class _State extends State<EventPage> {
  final events = [
    {
      "speaker":"lior chamla",
      'date':"14/05/2026",
      "sujet":"stage",
      "avatar":"lior"
    },
    {
      "speaker":"lior chamla",
      'date':"14/05/2026",
      "sujet":"stage",
      "avatar":"lior"
    },
    {
      "speaker":"lior chamla",
      'date':"14/05/2026",
      "sujet":"stage",
      "avatar":"lore"
    }
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Blabla"),
      ),
      body: Center(
        child: ListView.builder(
          itemCount: events.length,
          itemBuilder: (context, index){
            final event = events [index];
            final avatar = event ['avatar'];
            final speaker = event ['speaker'];
            final date = event ['date'];
            return Card(
              child: ListTile(
                leading: Image.asset("assets/images/lior.jpg"),
                title:Text('lior chamla(13h à 13h30)'),
                subtitle: Text('data'),
                trailing: Icon(Icons.more_vert),
              ),
            );
          }
      ),
    ),
    );
  }
}




