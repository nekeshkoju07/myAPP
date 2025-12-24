import 'package:app1/auth_service.dart';
import 'package:flutter/material.dart';
import 'login_page.dart';
import 'package:firebase_auth/firebase_auth.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _auth = AuthService();
  @override
  Widget build(BuildContext context) {
    final User? user = _auth.getCurrentUser();
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Home",
          textDirection: TextDirection.ltr,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color.fromARGB(255, 10, 32, 105),
            fontSize: 24,
          ),
        ),
        centerTitle: true,
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu),
            onPressed: () {
              Scaffold.of(context).openDrawer(); // opens the drawer
            },
          ),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.all(8.0),
            child: Icon(Icons.search_outlined),
          ),
          Padding(
            padding: EdgeInsets.all(8.0),
            child: Icon(Icons.notifications),
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            UserAccountsDrawerHeader(
              accountName: Text(user?.email ?? "Guest"),
              accountEmail: const Text("nekeshkoju@gmail.com"),
              currentAccountPicture: const CircleAvatar(
                backgroundImage: AssetImage("assets/images/770321.jpg"),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text("Log Out"),
              onTap: () {
                debugPrint("Log out tile tapped");
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => LoginPage()),
                );
              },
            ),
            const ListTile(
              leading: Icon(Icons.settings),
              title: Text("Settings"),
            ),
          ],
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: EdgeInsets.all(20),
            child: Text.rich(
              textAlign: TextAlign.left,
              TextSpan(
                text: "Hello",
                style: TextStyle(
                  fontFamily: 'Times',
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  color: Color.fromARGB(255, 41, 41, 41),
                ),
                children: [
                  TextSpan(
                    text: " Nekesh Koju",
                    style: TextStyle(
                      fontSize: 20,
                      color: Color.fromARGB(255, 14, 69, 219),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Card(
              child: SizedBox(
                width: 250,
                height: 300,
                child: ListView(
                  children: const [
                    ListTile(
                      title: Text("List1"),
                      trailing: Icon(Icons.check_box_outline_blank),
                    ),
                    ListTile(
                      title: Text("List2"),
                      trailing: Icon(Icons.check_box_outline_blank),
                    ),
                    ListTile(
                      title: Text("List3"),
                      trailing: Icon(Icons.check_box_outline_blank),
                    ),
                    ListTile(
                      title: Text("List4"),
                      trailing: Icon(Icons.check_box_outline_blank),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          debugPrint("Add Button Pressed");
        },
        child: Icon(Icons.add),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(20),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }
}
