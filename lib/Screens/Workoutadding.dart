import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gym_tracker/Screens/Home.dart';

class Workoutadding extends StatefulWidget {
  const Workoutadding({super.key});

  @override
  State<Workoutadding> createState() => _WorkoutaddingState();
}

class _WorkoutaddingState extends State<Workoutadding> {
  DateTime now = DateTime.now();

  final List<String> workouts = [
    "Chest",
    "Back",
    "Legs",
    "Shoulders",
    "Arms",
    "Core",
    "Cardio",
  ];
  List<bool> selected = [];

  @override
  void initState() {
    super.initState();
    selected = List<bool>.filled(workouts.length, false);
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF181b20),
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
        ),
        title: Text(
          "${now.year}-${now.day}-${now.month}",
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF181b20),
        elevation: 2,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            const Text(
              "Album Part",
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),

            /// Horizontal workout cards
            SizedBox(
              height: 150,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: workouts.length,
                itemBuilder: (context, index) {
                  return InkWell(
                    onTap: () {
                      setState(() {
                        selected[index] = !selected[index];
                      });
                    },
                    child: workOutCard(
                      title: workouts[index],
                      isSelected: selected[index],
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 20,) ,


            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Protein Intake" , style: TextStyle(color: Colors.white , fontSize: 22 , fontWeight: FontWeight.bold),)  ,
                SizedBox(height: 20,),
                TextField(
                  style: TextStyle(color: Colors.white , fontSize: 24 , fontWeight: FontWeight.bold),
                  decoration: InputDecoration(
                    hintStyle: TextStyle(color: Colors.white70 , fontWeight: FontWeight.w600 , fontSize: 22) ,
                    hintText: "0" ,
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        width: 1,
                        color: Colors.white ,
                      ) ,
                      borderRadius: BorderRadius.circular(12)
                    ) ,
                    focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12) ,
                      borderSide: BorderSide(
                         width: 2,
                        color: Colors.red.shade400,
                      ) ,
                    )
                  ),
                ) ,

                SizedBox(height: 20,) ,
                Text("Calories Intake" , style: TextStyle(color: Colors.white , fontSize: 22 , fontWeight: FontWeight.bold),)  ,
                SizedBox(height: 20,),
                TextField(
                  style: TextStyle(color: Colors.white , fontSize: 24 , fontWeight: FontWeight.bold),
                  decoration: InputDecoration(
                      hintStyle: TextStyle(color: Colors.white70 , fontWeight: FontWeight.w600 , fontSize: 22) ,
                      hintText: "0" ,
                      enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            width: 1,
                            color: Colors.white ,
                          ) ,
                          borderRadius: BorderRadius.circular(12)
                      ) ,
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12) ,
                        borderSide: BorderSide(
                          width: 2,
                          color: Colors.red.shade400,
                        ) ,
                      )
                  ),
                )
              ],
            ),
            Spacer(),



            SizedBox(
              height: MediaQuery.of(context).size.height/20,
              width: MediaQuery.of(context).size.width,
              child: ElevatedButton(onPressed: (){},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red.shade800 ,
                    elevation: 2,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12) ,
                    )
                  ),
                  child: Text("Save Workout" , style: TextStyle(color: Colors.white , fontWeight: FontWeight.bold , fontSize: 24),)),
            )



          ],
        ),
      ),
    );
  }

  Widget workOutCard({
    required String title,
    required bool isSelected,
  }) {
    return Padding(
      padding: const EdgeInsets.all(15.0),
      child: Card(
        elevation: 8,
        color: isSelected
            ? const Color(0xFF053666)
            : const Color(0xFF323843),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(6),
        ),
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                isSelected
                    ? Icons.check_box
                    : Icons.check_box_outline_blank,
                size: 30,
                color: Colors.white,
              ),
              const SizedBox(height: 8),
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 22,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
