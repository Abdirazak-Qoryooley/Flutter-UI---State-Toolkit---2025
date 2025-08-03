import 'package:come_back_2025/view/pages/hero_widget.dart';
import 'package:come_back_2025/view/pages/welcome.dart';
import 'package:come_back_2025/view/pages/widget_tree.dart';
import 'package:flutter/material.dart';

class LoginWidget extends StatefulWidget {
  const LoginWidget({super.key});

  @override
  State<LoginWidget> createState() => _LoginWidgetState();
}

class _LoginWidgetState extends State<LoginWidget> {
  TextEditingController controllerEmail = TextEditingController();
  TextEditingController controllerPwd = TextEditingController();

  String confirmedEmail = '123';
  String confirmedpwd = '456';
  void initState() {
    // TODO: implement initState
    super.initState();
    print('initState');
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    controllerEmail.dispose();
    controllerPwd.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(
          onPressed: () {
            Navigator.push(context, MaterialPageRoute(builder: (context) {
              return welcomeWidget();
            }));
          },
        ),
        actions: [],
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                  padding: const EdgeInsets.only(
                    top: 55,
                    left: 25,
                    right: 25,
                  ),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Column(
                          children: [],
                        ),
                      ),
                      HeroWidget(title: 'Login'),
                    ],
                  )),
              Padding(
                padding: const EdgeInsets.all(25.0),
                child: TextField(
                  controller: controllerEmail,
                  decoration: InputDecoration(
                      hint: Text('Email'),
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15))),
                  onEditingComplete: () {
                    setState(() {});
                  },
                ),
              ),
              SizedBox(
                height: 0,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25),
                child: TextField(
                  controller: controllerPwd,
                  decoration: InputDecoration(
                      hint: Text('Password'),
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15))),
                  onEditingComplete: () {
                    setState(() {});
                  },
                ),
              ),
              SizedBox(
                height: 20,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: ElevatedButton(
                  onPressed: () {
                    onLogInPressed();
                  },
                  child: Text('Login'),
                  style: ElevatedButton.styleFrom(
                    minimumSize: Size(double.infinity, 40),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  void onLogInPressed() {
    if (confirmedEmail == controllerEmail.text &&
        confirmedpwd == controllerPwd.text) {
      Navigator.pushAndRemoveUntil(context, MaterialPageRoute(
        builder: (context)=> WidgetTree(),
      ),(route)=>false);
      
      
    }
  }
}
