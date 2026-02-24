import 'package:flutter/material.dart';

import 'event_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title:  const Text("jsp")
      ),
      body: Center(
        child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [const Text("bonjour",
              style: TextStyle(
                fontSize: 24,
              ),
              textAlign: TextAlign.center,
            ),
              Padding(padding: EdgeInsets.only(top: 20)),
              ElevatedButton.icon (
                style: ButtonStyle(
                    padding: WidgetStatePropertyAll(EdgeInsets.all(20)),
                    backgroundColor: WidgetStatePropertyAll(Colors.pink)
                ),
                onPressed: () {
                  Navigator.push(
                      context,
                      PageRouteBuilder(
                          pageBuilder: (_,_,_) => EventPage()
                      )
                  );
                },
                label: const Text("afficher le planing",
                  style: TextStyle(
                      fontSize: 20
                  ),
                ),
              ),
            ]
        ),
      ),
    );
  }
}