import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gym_tracker/Screens/Home.dart';
import 'package:gym_tracker/Screens/SignUp.dart';
import 'package:gym_tracker/Screens/mainLayout.dart';
import 'package:gym_tracker/Widgets/fieldLogin.dart';
import 'package:gym_tracker/models/userModel.dart';
import 'package:gym_tracker/services/LocalData.dart';
import 'package:gym_tracker/services/database.dart';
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
                          onPressed: () async{
                            try{

                              if(emailController.text.trim().isEmpty || passwordController.text.trim().isEmpty){
                                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Please enter All the fields")));

                              }else{

                                final user = await WorkoutDatabase.instance.LoginUser(emailController.text.trim(), passwordController.text.trim());
                                if(user == null){
                                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Invalid email or password")));
                                  return;
                                }
                                await LocalDatabase.setLocalUID(user!.id!);
                                await LocalDatabase.setLoggedIn(true);
                                Navigator.pushReplacement(context, CupertinoPageRoute(builder: (context) => Mainlayout()));

                              }
                            }catch(e){
                              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toString())));
                            }


                          },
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
