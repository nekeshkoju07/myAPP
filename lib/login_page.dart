import 'dart:math';

import 'package:flutter/material.dart';
import 'HomePage.dart';

void main() {
  runApp(const NewApp());
}

class NewApp extends StatelessWidget {
  const NewApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LoginPage',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light(),
      home: const LoginPage(),
    );
  }
}

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          child: Expanded(
            child: Container(
              constraints: BoxConstraints(maxWidth: 350),
              child: Card(
                child: Column(
                  children: [
                    Center(
                      child: Padding(
                        padding: const EdgeInsetsDirectional.only(top: 30),
                        child: SizedBox(
                          height: 200,
                          width: 250,
                          child: Image.asset("assets/images/HelloRed.png"),
                        ),
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.all(20),
                      child: Text(
                        "Login into your account",
                        style: TextStyle(
                          fontFamily: 'Times',
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: Color.fromARGB(255, 41, 41, 41),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 50,
                        vertical: 15,
                      ),
                      child: TextField(
                        decoration: const InputDecoration(
                          hintText: "Email",
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 50),
                      child: TextField(
                        decoration: const InputDecoration(
                          hintText: "Password",
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 50,
                        vertical: 15,
                      ),
                      child: SizedBox(
                        height: 55,
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            debugPrint("login button pressed");
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => HomePage(),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF1D329D),
                          ),
                          child: const Text(
                            "Sign in",
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsetsDirectional.only(
                        start: 0,
                        top: 55,
                      ),
                      child: Text("- Or Sign in with -"),
                    ),
                    Center(
                      child: Padding(
                        padding: const EdgeInsetsDirectional.only(
                          start: 0,
                          top: 25,
                          bottom: 15,
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          spacing: 25,
                          children: [
                            Card(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadiusGeometry.circular(8),
                              ),
                              color: Color.fromARGB(255, 238, 235, 235),
                              shadowColor: Color.fromARGB(255, 150, 148, 148),
                              child: SizedBox(
                                width: 55,
                                height: 55,
                                child: Padding(
                                  padding: const EdgeInsets.all(15.0),
                                  child: Image.asset(
                                    "assets/images/googlelogo.png",
                                  ),
                                ),
                              ),
                            ),
                            Card(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadiusGeometry.circular(8),
                              ),
                              color: Color.fromARGB(255, 238, 235, 235),
                              shadowColor: Color.fromARGB(255, 150, 148, 148),
                              child: SizedBox(
                                width: 55,
                                height: 55,
                                child: Padding(
                                  padding: const EdgeInsets.all(11.0),
                                  child: Image.asset(
                                    "assets/images/fblogo.png",
                                  ),
                                ),
                              ),
                            ),
                            Card(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadiusGeometry.circular(8),
                              ),
                              color: Color.fromARGB(255, 238, 235, 235),
                              shadowColor: Color.fromARGB(255, 150, 148, 148),
                              child: SizedBox(
                                width: 55,
                                height: 55,
                                child: Padding(
                                  padding: const EdgeInsets.all(11.0),
                                  child: Image.asset("assets/images/xlogo.png"),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Center(
                      child: Padding(
                        padding: const EdgeInsetsDirectional.only(bottom: 30),
                        child: Text.rich(
                          TextSpan(
                            text: "Dont have an account?",
                            style: TextStyle(
                              color: const Color.fromARGB(221, 20, 20, 20),
                            ),
                            children: [
                              TextSpan(
                                text: "Sign Up",
                                style: TextStyle(
                                  color: const Color.fromARGB(221, 49, 98, 233),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
