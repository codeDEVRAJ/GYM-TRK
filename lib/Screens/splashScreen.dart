import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gym_tracker/Screens/Home.dart';
import 'package:gym_tracker/Screens/LoginPage.dart';
import 'package:gym_tracker/Screens/mainLayout.dart';
import 'package:gym_tracker/services/LocalData.dart';
class Splashscreen extends StatefulWidget {
  const Splashscreen({super.key});

  @override
  State<Splashscreen> createState() => _SplashscreenState();
}

class _SplashscreenState extends State<Splashscreen> {

  Future<void> nextPage() async {
    bool isLogin = await LocalDatabase.getLoogedIn();

    if (!mounted) return;

    if (isLogin) {
      Navigator.pushReplacement(
        context,
        CupertinoPageRoute(builder: (_) => Mainlayout()),
      );
    } else {
      Navigator.pushReplacement(
        context,
        CupertinoPageRoute(builder: (_) => Loginpage()),
      );
    }
  }


  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Future.delayed(Duration(seconds: 2) , (){
      nextPage();
       });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Container(

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
           children: [
            
            Row(
             mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image(image: AssetImage("images/img.png" )),
              ],
            ) ,
            SizedBox(height: 30,),
            Text("Consistency Builds Strength" , style: TextStyle(color: Colors.white , fontSize: 18 , fontWeight: FontWeight.bold),)
          ],
        ),
      ),
    );
  }
}
