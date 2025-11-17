// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:firebase_core/firebase_core.dart';
// import 'package:flutter/material.dart';
//
// class HomeScreen extends StatefulWidget {
//   const HomeScreen({super.key});
//
//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }
//
// class _HomeScreenState extends State<HomeScreen> {
//   List<FootballMatch> _matchList=[];
//   bool _inProgress=false;
//   // @override
//   // void initState(){
//   //   super.initState();
//   //   _getFootballMatches();
//   // }
//   // Future<void> _getFootballMatches() async{
//   //   _inProgress=true;
//   //   setState(() {
//   //
//   //   });
//   //   _matchList.clear();
//   //   final snapshots= await  FirebaseFirestore.instance.collection("football").get();
//   // for(QueryDocumentSnapshot<Map<String,dynamic>>doc in snapshots.docs){
//   //   _matchList.add(FootballMatch(
//   //       id: doc.id,
//   //       team1: doc.get("team1_name"),
//   //       team1Score: doc.get("team1_score"),
//   //       team2: doc.get("team2_name"),
//   //       team2Score: doc.get("team2_score"),
//   //       isRunning: doc.get("is_running"),
//   //       winner:doc.get("winner_team"),));
//   //
//   // }
//   //   _inProgress=false;
//   // setState(() {
//   //
//   // });
//   // }
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Live Scores"),actions: [
//           IconButton(onPressed: (){
//             FirebaseAuth.instance.signOut();
//           }, icon: Icon(Icons.logout))
//       ],
//       ),
//       body: StreamBuilder(
//         stream: FirebaseFirestore.instance.collection("football").snapshots(),
//           builder: (context,snapshots) {
//           if(snapshots.connectionState==ConnectionState.waiting){
//             return Center(child: CircularProgressIndicator(),);
//           }else if(snapshots.hasError){
//             return Center(
//               child: Text(snapshots.error.toString()),
//             );
//           }else if(snapshots.hasData){
//             _matchList.clear();
//             for(QueryDocumentSnapshot<Map<String,dynamic>>doc in snapshots.data!.docs){
//               _matchList.add(FootballMatch(
//                 id: doc.id,
//                 team1: doc.get("team1_name"),
//                 team1Score: doc.get("team1_score"),
//                 team2: doc.get("team2_name"),
//                 team2Score: doc.get("team2_score"),
//                 isRunning: doc.get("is_running"),
//                 winner:doc.get("winner_team"),));
//
//             }
//             return ListView.builder(
//               itemCount: _matchList.length,
//               itemBuilder: (context, index) {
//                 final footballMatch = _matchList[index];
//                 return ListTile(
//                   leading: CircleAvatar(
//                     backgroundColor: footballMatch.isRunning
//                         ? Colors.green
//                         : Colors.grey, radius: 8,),
//                   title: Text(
//                       "${footballMatch.team1} vs ${footballMatch.team2}"),
//                   trailing: Text("${footballMatch.team1Score}-${footballMatch
//                       .team2Score}"),
//                   subtitle: Text("Winner:${footballMatch.isRunning
//                       ? 'Pending'
//                       : footballMatch.winner}"),
//                 );
//               },
//             );
//           }
//           return SizedBox(height: 10,);
//             },
//       ),
//       floatingActionButton: FloatingActionButton(
//           child: Icon(Icons.add),
//           onPressed: (){
//             // FirebaseFirestore.instance.collection("football")
//             //     .doc("usavsiran")
//             //     .set({
//             //  "team1_name":"USA",
//             //  "team1_score":0,
//             //  "team2_name":"Iran",
//             //  "team2_score":1,
//             //  "winner_team":"",
//             //   "is_running":true,
//             // });
//             FirebaseFirestore.instance.collection("football")
//             .doc("usavsiran")
//             .delete();
//           },
//       ),
//
//
//     );
//   }
// }
//
// class FootballMatch{
//   final String id;
//   final String team1;
//   final int team1Score;
//   final String team2;
//   final int team2Score;
//   final bool isRunning;
//   final String winner;
//
//   FootballMatch({required this.id, required this.team1, required this.team1Score, required this.team2, required this.team2Score, required this.isRunning, required this.winner});
//
//
//
// }


import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Student> _studentList = [];
  bool _inProgress = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Students"),
      ),
      body: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
        stream: FirebaseFirestore.instance.collection("students").snapshots(),
        builder: (context, snapshots) {
          if (snapshots.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshots.hasError) {
            return Center(
              child: Text(snapshots.error.toString()),
            );
          } else if (snapshots.hasData) {
            _studentList.clear();

            for (QueryDocumentSnapshot<Map<String, dynamic>> doc
            in snapshots.data!.docs) {
              _studentList.add(
                Student(
                  id: doc.id,
                  name: doc.get("name"),
                  rollNumber: doc.get("rollNumber"),
                  course: doc.get("course"),
                ),
              );
            }

            if (_studentList.isEmpty) {
              return const Center(child: Text("No students found"));
            }

            return ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: _studentList.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final student = _studentList[index];

                return Card(
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 8),
                    // leading removed
                    title: Text(
                      "name: ${student.name}",
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 4),
                        Text("rollNumber: ${student.rollNumber}"),
                        Text("course: ${student.course}"),
                      ],
                    ),
                  ),
                );
              },
            );
          }
          return const SizedBox.shrink();
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          await FirebaseFirestore.instance.collection("students").add({
            "name": "New Student",
            "rollNumber": 99,
            "course": "TEST",
          });
        },
      ),
    );
  }
}

class Student {
  final String id;
  final String name;
  final int rollNumber;
  final String course;

  Student({
    required this.id,
    required this.name,
    required this.rollNumber,
    required this.course,
  });
}

