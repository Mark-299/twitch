import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:untitled2/main.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        middle: Text(
          'Twitch',
          style: TextStyle(
            color: CupertinoColors.systemIndigo,
            fontWeight: FontWeight.bold,
          ),
        ),
        trailing: CupertinoButton(
          child: Icon(Icons.logout,color: CupertinoColors.systemIndigo,),
          onPressed: () {
            showCupertinoDialog(context: context, builder: (context) {
              return CupertinoAlertDialog(
                title: Text('Message'),
                content: Text('Are you sure now?'),
                actions: [
                  CupertinoButton(
                    child: Text(
                      'Close',
                      style: TextStyle(color: CupertinoColors.destructiveRed),
                    ),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                  ),
                  CupertinoButton(
                    child: Text('Logout'),
                    onPressed: () {

                      Navigator.pushReplacement(
                          context, CupertinoPageRoute(builder: (context) => MyApp()));
                    },
                  )
                ],
              );
            });
          },
        ),
      ),
      child: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'HomePage',
                style: TextStyle(
                  fontSize: 50,
                  fontWeight: FontWeight.bold,
                  color: CupertinoColors.systemIndigo,
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}