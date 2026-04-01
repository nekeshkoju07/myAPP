import 'package:app1/pages/auth_service.dart';
import 'package:app1/pages/signup_page.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'home_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _auth = AuthService();
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _obscureText = true;

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          child: Container(
            constraints: const BoxConstraints(maxWidth: 350),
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
                  padding: EdgeInsetsDirectional.only(
                    start: 8,
                    top: 20,
                    bottom: 20,
                  ),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Login to your Account",
                      style: TextStyle(
                        fontFamily: 'Times',
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Color.fromARGB(255, 41, 41, 41),
                      ),
                    ),
                  ),
                ),
                _textField("Email"),
                _textField("Password"),
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: SizedBox(
                    height: 55,
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _login,
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        backgroundColor: const Color(0xFF1D329D),
                      ),
                      child: const Text(
                        "Sign in",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ),
                const Padding(
                  padding: EdgeInsetsDirectional.only(start: 0, top: 55),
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
                      children: [
                        _socialCard("assets/images/googlelogo.png", 15),
                        const SizedBox(width: 25),
                        _socialCard("assets/images/fblogo.png", 11),
                        const SizedBox(width: 25),
                        _socialCard("assets/images/xlogo.png", 11),
                      ],
                    ),
                  ),
                ),
                Center(
                  child: Padding(
                    padding: const EdgeInsetsDirectional.only(bottom: 30),
                    child: RichText(
                      text: TextSpan(
                        text: "Dont have an account?",
                        style: const TextStyle(
                          color: Color.fromARGB(221, 20, 20, 20),
                        ),
                        children: [
                          TextSpan(
                            text: " Sign Up",
                            recognizer: TapGestureRecognizer()
                              ..onTap = () {
                                debugPrint("SignUp Pressed");
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const SignUpPage(),
                                  ),
                                );
                              },
                            style: const TextStyle(
                              color: Color.fromARGB(221, 4, 62, 222),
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
    );
  }

  Widget _textField(String fieldName) {
    if (fieldName.toLowerCase().contains('password')) {
      return Padding(
        padding: const EdgeInsets.all(8.0),
        child: TextField(
          obscureText: _obscureText,
          decoration: InputDecoration(
            suffixIcon: IconButton(
              icon: Icon(
                (_obscureText) ? Icons.visibility_off : Icons.visibility,
              ),
              onPressed: () {
                setState(() {
                  _obscureText = !_obscureText;
                });
              },
            ),
            hintText: fieldName,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
          ),
          controller: _password,
        ),
      );
    } else {
      return Padding(
        padding: const EdgeInsets.all(8.0),
        child: TextField(
          decoration: InputDecoration(
            hintText: fieldName,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
          ),
          controller: _email,
        ),
      );
    }
  }

  Widget _socialCard(String assetPath, double padding) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      color: const Color.fromARGB(255, 238, 235, 235),
      shadowColor: const Color.fromARGB(255, 150, 148, 148),
      child: SizedBox(
        width: 55,
        height: 55,
        child: Padding(
          padding: EdgeInsets.all(padding),
          child: Image.asset(assetPath),
        ),
      ),
    );
  }

  _gotoHome(BuildContext context) => Navigator.push(
    context,
    MaterialPageRoute(builder: (context) => const HomePage()),
  );

  _login() async {
    debugPrint("login button pressed");
    final user = await _auth.loginUserWithEmailAndPassword(
      _email.text,
      _password.text,
    );
    if (user != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Login sucessfull"),
          duration: Duration(milliseconds: 300),
        ),
      );
      Future.delayed(const Duration(milliseconds: 300), () {
        _gotoHome(context);
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Please enter valid credentials"),
          duration: Duration(milliseconds: 300),
        ),
      );
    }
  }
}
