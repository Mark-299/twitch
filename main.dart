import 'package:flutter/cupertino.dart';
import 'package:untitled2/hompage.dart';

void main() {
  runApp(CupertinoApp(
    debugShowCheckedModeBanner: false,
    home: MyApp(),
  ));
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // Logic to check credentials
  bool isLogin(String username, String password) {
    if (_username.text.trim() == "admin" && _password.text.trim() == "123") {
      return true;
    } else {
      return false;
    }
  }

  String msg = "";

  void loginProcess() {
    setState(() {
      msg = "";
    });
    // Navigate to the next page on successful login
    Navigator.pushReplacement(
        context, CupertinoPageRoute(builder: (context) => Homepage()));
  }

  bool hidePassword = false;
  TextEditingController _username = TextEditingController();
  TextEditingController _password = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(height: 201),

              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Login to Twitch',
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: CupertinoColors.systemIndigo,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),

              CupertinoTextField(
                prefix: Icon(
                  CupertinoIcons.person,
                  color: CupertinoColors.systemIndigo,
                ),
                placeholder: 'Username',
                controller: _username,
                padding: EdgeInsets.all(12),
              ),
              SizedBox(height: 10),
              CupertinoTextField(
                prefix: Icon(
                  CupertinoIcons.lock,
                  color: CupertinoColors.systemIndigo,
                ),
                obscureText: hidePassword,
                suffix: CupertinoButton(
                  child: hidePassword
                      ? Icon(
                    CupertinoIcons.eye,
                    color: CupertinoColors.systemIndigo,
                  )
                      : Icon(
                    CupertinoIcons.eye_slash,
                    color: CupertinoColors.systemIndigo,
                  ),
                  onPressed: () {
                    setState(() {
                      hidePassword = !hidePassword;
                    });
                  },
                ),
                placeholder: 'Password',
                controller: _password,
              ),

              SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: CupertinoButton(
                  padding: EdgeInsets.symmetric(vertical: 15),
                  borderRadius: BorderRadius.circular(15.0),
                  child: Text(
                    'Login',
                    style: TextStyle(
                      color: CupertinoColors.white,
                    ),
                  ),
                  color: CupertinoColors.systemIndigo,
                  onPressed: () {
                    isLogin(_username.text.trim(), _password.text.trim())
                        ? loginProcess()
                        : setState(() {
                      _password.text = "";
                      msg = "Invalid Username or Password";
                    });
                  },
                ),
              ),

              Text(
                msg,
                style: TextStyle(color: CupertinoColors.destructiveRed),
              )
            ],
          ),
        ),
      ),
    );
  }
}