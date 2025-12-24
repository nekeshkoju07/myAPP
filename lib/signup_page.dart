import 'package:app1/auth_service.dart';
import 'package:app1/login_page.dart';
import 'package:flutter/material.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final _auth = AuthService();

  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _confirmPassword = TextEditingController();

  @override
  void dispose() {
    super.dispose();
    _name.dispose();
    _email.dispose();
    _password.dispose();
    _confirmPassword.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Builder(
          builder: (context) => IconButton(
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const LoginPage()),
              );
            },
            icon: const Icon(Icons.arrow_back),
          ),
        ),
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Container(
            constraints: const BoxConstraints(maxWidth: 350),
            child: Padding(
              padding: const EdgeInsetsDirectional.only(
                start: 10,
                top: 20,
                end: 10,
                bottom: 10,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  SizedBox(
                    width: 200,
                    height: 200,
                    child: Image.asset("assets/images/HelloRed.png"),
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
                        "Create your account",
                        style: TextStyle(
                          fontFamily: 'Times',
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Color.fromARGB(255, 41, 41, 41),
                        ),
                      ),
                    ),
                  ),
                  _textField("Full Name"),
                  _textField("Email"),
                  _textField("Password"),
                  _textField("Confirm Password"),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: SizedBox(
                      height: 55,
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _signup,
                        style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          backgroundColor: const Color(0xFF1D329D),
                        ),
                        child: const Text(
                          "Sign Up",
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsetsDirectional.only(start: 0, top: 55),
                    child: Text("- Or Sign Up with -"),
                  ),
                  Padding(
                    padding: const EdgeInsetsDirectional.only(
                      top: 15.0,
                      bottom: 30,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _socialCard("assets/images/googlelogo.png", 15),
                        _socialCard("assets/images/fblogo.png", 11),
                        _socialCard("assets/images/xlogo.png", 11),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _textField(String fieldName) {
    if (fieldName.toLowerCase().contains("password")) {
      bool isConfirm = fieldName.toLowerCase().contains("confirm");
      return Padding(
        padding: const EdgeInsets.all(8.0),
        child: TextField(
          obscureText: isConfirm ? _obscureConfirmPassword : _obscurePassword,
          controller: (isConfirm) ? _confirmPassword : _password,
          decoration: InputDecoration(
            hintText: fieldName,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
            suffixIcon: IconButton(
              icon: Icon(
                (isConfirm ? _obscureConfirmPassword : _obscurePassword)
                    ? Icons.visibility_off
                    : Icons.visibility,
              ),
              onPressed: () {
                setState(() {
                  if (isConfirm) {
                    _obscureConfirmPassword = !_obscureConfirmPassword;
                  } else {
                    _obscurePassword = !_obscurePassword;
                  }
                });
              },
            ),
          ),
        ),
      );
    } else if (fieldName.toLowerCase().contains("email")) {
      return Padding(
        padding: const EdgeInsets.all(8.0),
        child: TextField(
          keyboardType: TextInputType.emailAddress,
          decoration: InputDecoration(
            hintText: fieldName,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
            suffixIcon: const Icon(Icons.email),
          ),
          controller: _email,
        ),
      );
    } else {
      return Padding(
        padding: const EdgeInsets.all(8.0),
        child: TextField(
          textCapitalization: TextCapitalization.words,
          decoration: InputDecoration(
            hintText: fieldName,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
          ),
          controller: _name,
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

  _gotoLoginPage(BuildContext context) => Navigator.push(
    context,
    MaterialPageRoute(builder: (context) => const LoginPage()),
  );
  _signup() async {
    debugPrint("Sign up button pressed");
    final user = await _auth.createUserWithEmailAndPassword(
      _email.text,
      _password.text,
    );
    if (user != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("User Created sucessfully"),
          duration: Duration(milliseconds: 300),
        ),
      );
      Future.delayed(const Duration(milliseconds: 300), () {
        _gotoLoginPage(context);
      });
    }
  }
}
