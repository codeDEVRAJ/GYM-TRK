import 'package:flutter/material.dart';

class Profilepage extends StatefulWidget {
  const Profilepage({super.key});

  @override
  State<Profilepage> createState() => _ProfilepageState();
}

class _ProfilepageState extends State<Profilepage> {
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.black,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
        
              SizedBox(height: 30,) ,
              /// PROFILE IMAGE + NAME
              Column(
                children: const [
                  CircleAvatar(
                    radius: 60,
                    backgroundImage: NetworkImage(
                      "https://tse2.mm.bing.net/th/id/OIP.PZsMLTIgXaEsdCA0VjTo7gHaLH?rs=1&pid=ImgDetMain&o=7&rm=3",
                    ),
                  ),
                  SizedBox(height: 20),
                  Text(
                    "Devraj",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 25,
                    ),
                  ),
                ],
              ),
        
              const SizedBox(height: 30),
        
              /// AGE & HEIGHT CARDS
              Row(
                children: [
                  Expanded(
                    child: _infoCard(
                      icon: Icons.person,
                      value: "30",
                      label: "Age",
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _infoCard(
                      icon: Icons.straighten_outlined,
                      value: "175 cm",
                      label: "Height",
                    ),
                  ),
                ],
              ),
        
              const SizedBox(height: 15),
        
              /// WEIGHT CARD
              SizedBox(
                width: screenWidth,
                child: _infoCard(
                  icon: Icons.monitor_weight_outlined,
                  value: "70 kg",
                  label: "Weight",
                ),
              ),
        
              const Spacer(),
        
              /// EDIT PROFILE BUTTON
              SizedBox(
                width: screenWidth,
                height: 55,
                child: OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Colors.red),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    "Edit Profile",
                    style: TextStyle(
                      color: Colors.red,
                      fontSize: 20,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ),
        SizedBox(height: 24,) ,
              SizedBox(
                height: MediaQuery.of(context).size.height/17,
                width:  MediaQuery.of(context).size.width,
                child: ElevatedButton(onPressed: (){},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue  ,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12) ,
                      )
                    ),
                    child: Text("View app status" , style: TextStyle(color: Colors.black , fontWeight: FontWeight.w400 , fontSize: 16),)),
              ) ,
        
              SizedBox(height: 24,) ,
        
              ElevatedButton(onPressed: (){},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)
                    )
                  ),
                  child: Text("Logout" , style: TextStyle(color: Colors.white , fontWeight: FontWeight.w400  , fontSize: 18),)) ,
        
        
            ],
          ),
        ),
      ),
    );
  }

  /// REUSABLE INFO CARD
  Widget _infoCard({
    required IconData icon,
    required String value,
    required String label,
  }) {
    return Card(
      elevation: 2,
      color: const Color(0xFF171a1f),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.blue, size: 30),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 18,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
