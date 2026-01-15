import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gym_tracker/Screens/Workoutadding.dart';
import 'package:gym_tracker/models/WotkoutModel.dart';
import 'package:gym_tracker/models/userModel.dart';
import 'package:gym_tracker/services/LocalData.dart';
import 'package:gym_tracker/services/database.dart';
import 'package:intl/intl.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  String dateOnly = DateFormat('yyyy-MM-dd').format(DateTime.now());


  late Future<User?> _userFuture;

  Future<User?> _loadFuture() async{
    final id = await LocalDatabase.getLocalUID();
    if(id == null) return null;
    return await WorkoutDatabase.instance.getUserId(id);
  }
  // Helper: Calculate totals from list
  int _workoutCount(List<workoutM> workouts) => workouts.length;

  double _totalProtein(List<workoutM> workouts) {
    return workouts.fold<double>(
      0.0,
          (sum, w) => sum + (double.tryParse(w.protein ?? '0') ?? 0),
    );
  }

  double _totalCalories(List<workoutM> workouts) {
    return workouts.fold<double>(
      0.0,
          (sum, w) => sum + (double.tryParse(w.calories ?? '0') ?? 0),
    );
  }

  Future<List<workoutM>> getTodayWorkout() async {
    final userId = await LocalDatabase.getLocalUID();
    if (userId == null) return [];

    // Use consistent dateOnly field
    return await WorkoutDatabase.instance.getTodaysWorkout(userId, dateOnly);
  }
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _userFuture = _loadFuture();
  }
  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final monthName = DateFormat("MMMM").format(now);
    final dayName = DateFormat('EEEE').format(now);
    final todayStr = "$dayName, $monthName ${now.day}, ${now.year}";

    return Scaffold(
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.black,
        shape: const CircleBorder(),
        child: const Icon(Icons.add, color: Colors.white),
        onPressed: () {
          Navigator.push(
            context,
            CupertinoPageRoute(builder: (_) => const Workoutadding()),
          ).then((_) {
            // Refresh data when returning from add screen
            setState(() {});
          });
        },
      ),
      backgroundColor: const Color(0xFF171a1f),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),

              FutureBuilder(future: _userFuture,
                  builder: (context , snapshot){
                    if(snapshot.connectionState == ConnectionState.waiting){
                      return const CircularProgressIndicator(color: Colors.white,);
                    }
                    if(!snapshot.hasData || snapshot.data == null){
                      return const Text("User Not Found" , style: TextStyle(color: Colors.white),);
                    }
                    final user = snapshot.data!;
                    return
                      Container(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "Welcome back,",
                              style: TextStyle(color: Colors.white,
                                  fontSize: 40,
                                  fontWeight: FontWeight.bold),
                            ),

                            Text(
                              user.name,
                              style: TextStyle(color: Colors.white,
                                  fontSize: 45,
                                  fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(height: 5),
                            Text(
                              todayStr,
                              style: const TextStyle(color: Color(0xFFc0c3c8),
                                  fontSize: 20,
                                  fontWeight: FontWeight.w500),
                            ),
                          ],
                        ),

                      );
                  }),
               const SizedBox(height: 24),

              // ── Dashboard ───────────────────────────────────────────────────────
              SizedBox(
                height: 220,
                child: FutureBuilder<List<workoutM>>(
                  future: getTodayWorkout(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator(color: Colors.white));
                    }
                    if (snapshot.hasError) {
                      return Center(child: Text("Error: ${snapshot.error}", style: const TextStyle(color: Colors.red)));
                    }

                    final workouts = snapshot.data ?? [];

                    if (workouts.isEmpty) {
                      return const Center(
                        child: Text(
                          "No workout logged today",
                          style: TextStyle(color: Colors.white70, fontSize: 18),
                        ),
                      );
                    }

                    // Real values
                    final count = _workoutCount(workouts);
                    final protein = _totalProtein(workouts);
                    final calories = _totalCalories(workouts);

                    return Row(
                      children: [
                        // Left card - Today's Workout
                        Expanded(
                          flex: 2,
                          child: Card(
                            color: const Color(0xFF323743),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: const [
                                      Text(
                                        "Today's",
                                        style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w500),
                                      ),
                                      SizedBox(width: 10),
                                      Icon(Icons.fitness_center_outlined, color: Colors.white, size: 32),
                                    ],
                                  ),
                                  const Text(
                                    "Workout",
                                    style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w500),
                                  ),
                                  const Spacer(),
                                  Text(
                                    count == 1 ? (workouts.first.bodyPart ?? "Workout") : "$count Workouts",
                                    style: const TextStyle(color: Colors.white, fontSize: 36, fontWeight: FontWeight.bold),
                                  ),
                                  const Text(
                                    "Trained",
                                    style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(width: 12),

                        // Right cards - Protein & Calories
                        Expanded(
                          flex: 1,
                          child: Column(
                            children: [
                              Expanded(
                                child: Card(
                                  color: const Color(0xFF323743),
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                  child: Center(
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        const Text("Protein", style: TextStyle(color: Colors.white, fontSize: 18)),
                                        const SizedBox(height: 8),
                                        Text(
                                          "${protein.toStringAsFixed(0)} gm",
                                          style: const TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.bold),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 10),
                              Expanded(
                                child: Card(
                                  color: const Color(0xFF323743),
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                  child: Center(
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        const Text("Calories", style: TextStyle(color: Colors.white, fontSize: 18)),
                                        const SizedBox(height: 8),
                                        Text(
                                          "${calories.toStringAsFixed(0)} kcal",
                                          style: const TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.bold),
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
                    );
                  },
                ),
              ),

              const SizedBox(height: 24),

              // Last 7 Days Activity (still static – we can make it dynamic later)
              Card(
                color: const Color(0xFF1e2228),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Last 7 Days Activity",
                        style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 20),
                      SizedBox(
                        height: 140,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: List.generate(7, (index) {
                            final days = ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"];
                            // You can make 'active' dynamic later based on DB
                            return activityBar(height: 100, day: days[index], active: index % 2 == 0);
                          }),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget activityBar({
    required double height,
    required String day,
    required bool active,
  }) {
    return Column(
      children: [
        Container(
          width: 8,
          height: height,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(6),
            color: active ? Colors.redAccent : const Color(0xFF3a3f4b),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          day,
          style: const TextStyle(color: Colors.white70, fontSize: 12),
        ),
      ],
    );
  }
}