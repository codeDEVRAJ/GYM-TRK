import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gym_tracker/Screens/Workoutadding.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(onPressed: (){
        Navigator.push(context, CupertinoPageRoute(builder: (context) => Workoutadding()));

      } ,child: Icon(Icons.add  , color: Colors.white,), shape: CircleBorder(), backgroundColor: Colors.black, ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        backgroundColor: Colors.black,
        elevation: 2,
        selectedItemColor: Colors.red,
        unselectedItemColor: Colors.white,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home, size: 30),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.monitor_heart_outlined, size: 30),
            label: "Activity",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline, size: 30),
            label: "Profile",
          ),
        ],
      ),



      backgroundColor: const Color(0xFF171a1f),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),

              const Text(
                "Welcome back,",
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 40,
                    fontWeight: FontWeight.bold),
              ),
              const Text(
                "Devraj!",
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 45,
                    fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 5),
              const Text(
                "Wednesday , January 7, 2026",
                style: TextStyle(
                    color: Color(0xFFc0c3c8),
                    fontSize: 20,
                    fontWeight: FontWeight.w500),
              ),

              const SizedBox(height: 20),

              /// DASHBOARD SECTION
              LayoutBuilder(
                builder: (context, constraints) {
                  final double height = 220; // fixed dashboard height

                  return SizedBox(
                    height: height,
                    child: Row(
                      children: [
                        /// LEFT BIG CARD
                        Expanded(
                          flex: 2,
                          child: Card(
                            color: const Color(0xFF323743),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: const [
                                  Row(
                                    children: [
                                      Text(
                                        "Today's",
                                        style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 22,
                                            fontWeight: FontWeight.w500),
                                      ),
                                      SizedBox(width: 10),
                                      Icon(Icons.fitness_center_outlined,
                                          color: Colors.white, size: 32),
                                    ],
                                  ),
                                  Text(
                                    "Workout",
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 22,
                                        fontWeight: FontWeight.w500),
                                  ),
                                  Spacer(),
                                  Text(
                                    "Chest",
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 30,
                                        fontWeight: FontWeight.bold),
                                  ),
                                  Text(
                                    "Trained",
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 30,
                                        fontWeight: FontWeight.bold),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(width: 12),

                        /// RIGHT STACKED CARDS
                        Expanded(
                          flex: 1,
                          child: Column(
                            children: [
                              /// Protein
                              Expanded(
                                child: Card(
                                  color: const Color(0xFF323743),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Center(
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: const [
                                        Row(
                                          mainAxisAlignment:
                                          MainAxisAlignment.center,
                                          children: [
                                            Text(
                                              "Protein",
                                              style: TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 18),
                                            ),
                                            SizedBox(width: 6),
                                            Icon(Icons.local_dining,
                                                color: Colors.white, size: 22),
                                          ],
                                        ),
                                        SizedBox(height: 8),
                                        Text(
                                          "142 gm",
                                          style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 24,
                                              fontWeight: FontWeight.bold),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),

                              const SizedBox(height: 10),

                              /// Calories
                              Expanded(
                                child: Card(
                                  color: const Color(0xFF323743),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Center(
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: const [
                                        Row(
                                          mainAxisAlignment:
                                          MainAxisAlignment.center,
                                          children: [
                                            Text(
                                              "Calories",
                                              style: TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 18),
                                            ),
                                            SizedBox(width: 6),
                                            Icon(
                                                Icons
                                                    .local_fire_department_outlined,
                                                color: Colors.white,
                                                size: 22),
                                          ],
                                        ),
                                        SizedBox(height: 8),
                                        Text(
                                          "2450 kcal",
                                          style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 24,
                                              fontWeight: FontWeight.bold),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),

          SizedBox(height: 20,),

          Card(
            color: const Color(0xFF1e2228),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Last 7 Days Activity",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 20),

                  SizedBox(
                    height: 140,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        activityBar(height: 100, day: "Mon", active: true),
                        activityBar(height: 100, day: "Tue", active: false),
                        activityBar(height: 100, day: "Wed", active: true),
                        activityBar(height: 100, day: "Thu", active: true),
                        activityBar(height: 100, day: "Fri", active: false),
                        activityBar(height: 100, day: "Sat", active: true),
                        activityBar(height: 100, day: "Sun", active: false),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          )

            ],
          ),
        ),
      ),
    );
  }

  Widget activityBar({
    required double height ,
    required String day,
    required bool active
  }){
    return Column(
      children: [
        Container(
          width: 8,
          height: height,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(6) ,
            color: active ? Colors.redAccent :  const Color(0xFF3a3f4b),
          ),

        ),
        const SizedBox(height: 6,),
        Text(day ,
        style: TextStyle(
          color: Colors.white70 ,
          fontSize: 12
        ),
        )
      ],
    );

}

}
