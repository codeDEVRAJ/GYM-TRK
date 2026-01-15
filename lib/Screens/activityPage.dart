import 'package:flutter/material.dart';
import 'package:gym_tracker/models/WotkoutModel.dart';
import 'package:gym_tracker/services/LocalData.dart';
import 'package:gym_tracker/services/database.dart';
import 'package:intl/intl.dart';

class Activitypage extends StatefulWidget {
  const Activitypage({super.key});

  @override
  State<Activitypage> createState() => _ActivitypageState();
}

class _ActivitypageState extends State<Activitypage> {
  late Future<List<workoutM>?> _getWorkouts;

Future<String> _getShortMonthName(String? date) async{
  if(date == null)return "" ;

  try{
    return DateFormat('MMM').format(date as DateTime);
  }catch(e){
    print("Error in month name shortning");
    return " ";
  }


}

Future<String> _getShortWeekDay(String date) async {
  if(date == null)return "" ;
  try
      {
        return DateFormat('EEE').format(date as DateTime);
      }
      catch(e){
    print(e.toString());
    return "";
      }
}
  Future<List<workoutM>?> getRecenteMonthWorkout() async{
    DateTime now = DateTime.now();
    int month = now.month;
    int year = now.year;

    final id =await LocalDatabase.getLocalUID();
    if(id == null) {
      return null ;
    }
    return await WorkoutDatabase.instance.getWotkoutForMonth(id, month, year);

  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _getWorkouts = getRecenteMonthWorkout();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1a1820),
      appBar: AppBar(
        title: const Text(
          "Recent Workouts",
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: const Color(0xFF1a1820),
        elevation: 2,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
       child: FutureBuilder(future: _getWorkouts,
           builder: (context , snapshot) {
         if(snapshot.connectionState == ConnectionState.waiting){
           return const Center(child: CircularProgressIndicator(color: Colors.white,),) ;
         }
         if (snapshot.hasError) {
           return Center(
             child: Text(
               "Error loading workouts: ${snapshot.error}",
               style: const TextStyle(color: Colors.red, fontSize: 18),
             ),
           );
         }
         if (!snapshot.hasData || snapshot.data == null || snapshot.data!.isEmpty) {
           return const Center(
             child: Text(
               "No workouts performed this month",
               style: TextStyle(
                 color: Colors.white,
                 fontSize: 20,
                 fontWeight: FontWeight.w600,
               ),
             ),
           );
         }
         // We have data → build real list
         final workouts = snapshot.data!;
         return ListView.builder(
             itemCount: workouts.length,
             itemBuilder: (context , index){
               final workout = workouts[index];

               final date = DateTime.parse(workout.date);
               final day = date.day.toString().padLeft(2 , '0');
               final month = DateFormat('MMM').format(date);
               final weekDay = DateFormat('EEE').format(date);
               return Padding(
                 padding: EdgeInsets.symmetric(vertical: 6),
                 child: Card(elevation: 4,
                 color:const Color(0xFF23212a),
                   shape: RoundedRectangleBorder(
                     borderRadius: BorderRadius.circular(12)
                   ),
                   child: ListTile(
                     contentPadding: const EdgeInsets.all(15),
                     leading: Column(
                       mainAxisAlignment: MainAxisAlignment.center,
                       children: [
                         Text("$day $month" , style: TextStyle(color: Colors.white , fontWeight: FontWeight.w500 , fontSize: 17),) ,
                         Text( weekDay as String , style: TextStyle(color: Colors.white70 , fontSize: 14),) ,
                       ],
                     ),

                     title: Text(
                       workout.bodyPart ?? "Rest" ,
                       style: TextStyle(color: Colors.white , fontSize: 20 , fontWeight: FontWeight.bold),
                     ),
                     subtitle: Text(
                       workout.isSatisfied == "True" ? "Felt great" : "Okay",
                       style: TextStyle(color: workout.isSatisfied == "true" ? Colors.green.shade300  : Colors.orange[300] , fontSize: 14),
                     ),


                     trailing: Column(
                       mainAxisAlignment: MainAxisAlignment.center,
                       crossAxisAlignment: CrossAxisAlignment.end,
                       children: [
                     Text(
                     "Protein ${workout.protein ?? '?'}g",
                       style: const TextStyle(
                         color: Color(0xFFd9d8de),
                         fontSize: 15,
                       ),
                     ),
                     const SizedBox(height: 4),
                     Text(
                       "Calories ${workout.calories ?? '?'}",
                       style: const TextStyle(
                         color: Color(0xFFd9d8de),
                         fontSize: 15,
                       )
                     )
                       ],
                     ),

                   ),




                 ),


               );


         });

           }

           ),
      ),
    );
  }
}
