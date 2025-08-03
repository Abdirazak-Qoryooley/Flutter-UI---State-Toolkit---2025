import 'package:come_back_2025/view/data/notifiere.dart';
import 'package:come_back_2025/view/pages/login_widget.dart';
import 'package:flutter/material.dart';

class welcomeWidget extends StatelessWidget {
  const welcomeWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                //         Lottie.network(
                //   'https://assets2.lottiefiles.com/packages/lf20_jbrw3hcz.json', // Animation link
                //   // height: 200,
                //   // repeat: true,
                //   // animate: true,
                // ),
            

                const SizedBox(height: 20),

                const SizedBox(height: 50),
                FittedBox(
                  child: Text(
                    'Flutter Road Mapp',
                    style: TextStyle(fontSize: 200),
                  ),
                ),
                FilledButton(
                  onPressed: () {Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) {
                        return const LoginWidget();
                      }));},
                  child: Text('Get Started'),
                  style: FilledButton.styleFrom(
                    minimumSize:
                        Size(double.infinity, 40), // Qasab buuxinayo width-ka
                  ),
                ),
                ElevatedButton(
                  onPressed: () {
                    selectPageNotifier.value = 0;
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) {
                        return const LoginWidget();
                      }),
                    );
                  },
                  child: const Text('Log In'),
                  style: ElevatedButton.styleFrom(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
