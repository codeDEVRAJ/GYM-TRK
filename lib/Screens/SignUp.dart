import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gym_tracker/Screens/Home.dart';
import 'package:gym_tracker/Screens/LoginPage.dart';
import 'package:gym_tracker/Screens/mainLayout.dart';
import 'package:gym_tracker/Widgets/fieldSignup.dart';
import 'package:gym_tracker/models/userModel.dart';
import 'package:gym_tracker/services/LocalData.dart';
import 'package:gym_tracker/services/database.dart';
class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  TextEditingController emailController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController ageController = TextEditingController();
  TextEditingController heightController = TextEditingController();
  TextEditingController weightController = TextEditingController();
  @override
  void dispose() {
    emailController.dispose();
    nameController.dispose();
    passwordController.dispose();
    ageController.dispose();
    heightController.dispose();
    weightController.dispose();

    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body:  SingleChildScrollView(
        child: Container(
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




                      const Text("Age" , style: TextStyle(color: Colors.white , fontSize: 22 , fontWeight: FontWeight.w600),) ,
                      SizedBox(height: 10,) ,
                      Fieldsignup(iconData: Icons.numbers, title: "Enter Age", TextController: ageController),
                      SizedBox(height: 20,) ,


                      const Text("Height" , style: TextStyle(color: Colors.white , fontSize: 22 , fontWeight: FontWeight.w600),) ,
                      SizedBox(height: 10,) ,
                      Fieldsignup(iconData: Icons.height, title: "Enter Height (cm)", TextController: heightController),
                      SizedBox(height: 20,) ,


                      const Text("Weight" , style: TextStyle(color: Colors.white , fontSize: 22 , fontWeight: FontWeight.w600),) ,
                      SizedBox(height: 10,) ,
                      Fieldsignup(iconData: Icons.monitor_weight, title: "Enter Weight(kgs)", TextController: weightController),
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
                        child: ElevatedButton(onPressed: () async{
             try{
               String name = nameController.text.trim();
               String email = emailController.text.trim();
               String pass = passwordController.text.trim();
               int age = int.parse(ageController.text.trim());
               int height = int.parse(heightController.text.trim());
               int weight = int.parse(weightController.text.trim());
               if(name.isEmpty || email.isEmpty || pass.isEmpty){
                 ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Fill all the fields")));
               }else{

                 if(name.length <3 || !email.contains("@") || email.length <13 || !email.contains(".") || pass.length <6){
                   ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Invalid inputs")));
                   return;
                 }
                 final exists = await WorkoutDatabase.instance.isEmailTaken(email);
                 if(exists){
                   ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Email already taken by another user")));
                   return;
                 }
                final user = await WorkoutDatabase.instance.SignUpUser(name, email, pass , age , height , weight );
                 if(user == null){
                   throw Exception("User creation failed");
                 }
                 await LocalDatabase.setLoggedIn(true);
                 await LocalDatabase.setLocalUID(user.id!);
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
