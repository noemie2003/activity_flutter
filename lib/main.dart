// import 'package:flutter/material.dart';
// void main(){
//   runApp(MyApp());
// }

// class MyApp extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Prelim App',
//       home: HomePage(),
//       debugShowCheckedModeBanner: false,
//     );
//   }
// }

// // Home Page with Static UI
// class HomePage extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Prelim App"),
//         backgroundColor: Colors.grey[800],
//       ),
//       backgroundColor: Colors.grey[300],
//       body: Center(
//         child: Padding(
//           padding: EdgeInsets.all(20),
//           child: Image(
//             image: AssetImage('assets/Untitled.jpeg'),
//           ),
//         ),
//       ),
//      );
//   }
// }

import 'package:flutter/material.dart';

void main() {
  runApp(MyActivityApp());
}

class MyActivityApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Activity Demo',
      theme: ThemeData(primarySwatch: Colors.amber),
      home: ActivityPage(),
    );
  }
}

class ActivityPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Activity"),
        backgroundColor: Colors.amber,
        actions: [
          Tooltip(
            message: "Search",
            child: IconButton(
              icon: Icon(Icons.search),
              onPressed: () {},
            ),
          ),
          Tooltip(
            message: "Notifications",
            child: IconButton(
              icon: Icon(Icons.notifications),
              onPressed: () {},
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              SizedBox(height: 20),
              Text(
                "Hello Flutter!",
                style: TextStyle(color: Colors.blue, fontSize: 22),
              ),
              SizedBox(height: 20),
              Image.asset(
                'assets/acti.jpg',
                height: 150,
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Tooltip(
                    message: "Edit",
                    child: ElevatedButton.icon(
                      icon: Icon(Icons.edit, color: Colors.white),
                      label: Text("Edit"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                      ),
                      onPressed: () {},
                    ),
                  ),
                  SizedBox(width: 15),
                  Tooltip(
                    message: "Delete",
                    child: ElevatedButton.icon(
                      icon: Icon(Icons.delete, color: Colors.white),
                      label: Text("Delete"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                      ),
                      onPressed: () {},
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        color: Colors.amber,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Tooltip(
              message: "App",
              child: IconButton(
                icon: Icon(Icons.apps),
                onPressed: () {},
              ),
            ),
            Tooltip(
              message: "Home",
              child: IconButton(
                icon: Icon(Icons.home),
                onPressed: () {},
              ),
            ),
            Tooltip(
              message: "Settings",
              child: IconButton(
                icon: Icon(Icons.settings),
                onPressed: () {},
              ),
            ),
          ],
        ),
      ),
    );
  }
}
