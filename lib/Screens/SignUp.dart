import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gym_tracker/Screens/LoginPage.dart';
import 'package:gym_tracker/Widgets/fieldSignup.dart';
class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  TextEditingController emailController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body:  SingleChildScrollView(
        child: Container(
          height: MediaQuery.of(context).size.height,
          width: MediaQuery.of(context).size.width,
          decoration: BoxDecoration(
              gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
        
                  colors: [
                Colors.black ,
                Color(0xFF323743),
              ]),
        
            ),
            child: Padding(
              padding: const EdgeInsets.all(15.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: 30,),
              Image(image: AssetImage("images/img_2.png") ,),
                  SizedBox(height: MediaQuery.of(context).size.height/6,),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                     const Text("Full Name" , style: TextStyle(color: Colors.white , fontSize: 22 , fontWeight: FontWeight.w600),) ,
                      SizedBox(height: 10,) ,
                      Fieldsignup(iconData: Icons.person_outline, title: "Enter Name", TextController: nameController),
                      SizedBox(height: 20,) ,
                      const Text("Email" , style: TextStyle(color: Colors.white , fontSize: 22 , fontWeight: FontWeight.w600),) ,
                      SizedBox(height: 10,) ,
                      Fieldsignup(iconData: Icons.email_outlined, title: "Enter Email", TextController: emailController) ,
                      SizedBox(height: 20,) ,
                      const Text("Password" , style: TextStyle(color: Colors.white , fontSize: 22 , fontWeight: FontWeight.w600),) ,
                      SizedBox(height: 10,) ,
                      Fieldsignup(iconData: Icons.lock_outline_rounded, title: "Password", TextController: passwordController , isObsecure: true,),
                      SizedBox(height: 30,),
                      SizedBox(
                        height: MediaQuery.of(context).size.height/16,
                        width: MediaQuery.of(context).size.width,
                        child: ElevatedButton(onPressed: (){},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.red.shade600,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16)
                              )
                            ),
                            child: Text("Sign Up" , style: TextStyle(color: Colors.white , fontWeight: FontWeight.w600, fontSize: 22),)),
                      ),
                      SizedBox(height: 10,) ,

        
                    ],
                  ),
                  InkWell(
                    onTap: (){
                      Navigator.pushReplacement(context, CupertinoPageRoute(builder: (context) => Loginpage()));
                    },
                    child: RichText(text: TextSpan(
                        text: "Already have an account ? " ,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(color: Colors.white),
                        children: [
                          TextSpan(
                              text: "Sign In" ,style: Theme.of(context).textTheme.titleMedium?.copyWith(color: Colors.red)
                          )
                        ]
                    )),
                  )
                ],
              ),
            ),
          ),
      ),

    );
  }
}
