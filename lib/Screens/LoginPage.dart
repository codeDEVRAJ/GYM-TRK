import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gym_tracker/Screens/SignUp.dart';
import 'package:gym_tracker/Widgets/fieldLogin.dart';
class Loginpage extends StatefulWidget {
  const Loginpage({super.key});

  @override
  State<Loginpage> createState() => _LoginpageState();
}

class _LoginpageState extends State<Loginpage> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: SingleChildScrollView(
          child: Container(
            height: MediaQuery.of(context).size.height,
            width: MediaQuery.of(context).size.width,

            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [

                Image(image: AssetImage("images/img_1.png")),
                SizedBox(height: 30,) ,
                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Email" , style: TextStyle(color: Colors.white , fontWeight: FontWeight.w400 , fontSize: 24),) ,
                    SizedBox(height: 8,) ,
                    Fieldlogin(title: "Enter Email", TextController: emailController),
                    SizedBox(height: 8),
                    Text("Password" , style: TextStyle(color: Colors.white , fontWeight: FontWeight.w400 , fontSize: 24),) ,
                    SizedBox(height: 8),
                    Fieldlogin(title: "Enter Password", TextController: passwordController , isSecure: true,)
                  ],
                ),
                SizedBox(height: 30,),

                Container(

                  child:  SizedBox(
                      height: MediaQuery.of(context).size.height/16,
                      width: MediaQuery.of(context).size.width,
                      child: ElevatedButton(
                          onPressed: (){},
                          style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red.shade600,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16)
                        )
                      ), child: Padding(
                        padding: const EdgeInsets.all(15.0),
                        child: Text("Login" , style: TextStyle(color: Colors.white , fontSize: 16 , fontWeight: FontWeight.w600),),
                      )),
                    ),
                  ),

                SizedBox(height: 20,),

                InkWell(
                  onTap: (){
                    Navigator.push(context, CupertinoPageRoute(builder: (context) => Signup()));
                  },
                  child: Container(
                    child: RichText(text: TextSpan(
                      text: "Don't have an accoutn ?  " , style: Theme.of(context).textTheme.titleMedium?.copyWith(color: Colors.white) ,
                      children: [
                        TextSpan(
                          text: "Create Account" , style: Theme.of(context).textTheme.titleMedium?.copyWith(color: Colors.red)
                        )
                      ]
                    )),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
