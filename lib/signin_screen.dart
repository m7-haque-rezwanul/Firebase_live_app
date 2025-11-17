// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:firebase_core/firebase_core.dart';
// import 'package:flutter/material.dart';
// import 'package:live_score_app/home_screen.dart';
// import 'package:live_score_app/signup_screen.dart';
//
// class SignInScreen extends StatefulWidget {
//   const SignInScreen({super.key});
//
//   @override
//   State<SignInScreen> createState() => _SignInScreenState();
// }
//
// class _SignInScreenState extends State<SignInScreen> {
//   final TextEditingController _emailTEController=TextEditingController();
//   final TextEditingController _passwordTEController=TextEditingController();
//   final GlobalKey<FormState> _formKey=GlobalKey<FormState>();
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Sign In"),),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Form(
//           key: _formKey,
//           child: Column(
//             spacing: 8,
//             children: [
//               const SizedBox(height: 48,),
//               TextFormField(
//                 controller: _emailTEController,
//                 decoration: InputDecoration(
//                     hintText: "Email "
//                 ),
//                 validator: (String? value){
//                   if(value?.trim().isEmpty?? true){
//                     return "enter a valid email";
//                   }
//                   return null;
//                 },
//               ),
//               TextFormField(
//                 controller: _passwordTEController,
//                 decoration: InputDecoration(
//                     hintText: "Password "
//                 ),
//                 validator: (String? value){
//                   if(value?.trim().isEmpty?? true){
//                     return "enter a valid password";
//                   }
//                   return null;
//                 },
//               ),
//               FilledButton(onPressed: _onTapSubmitButton, child: Text("Sign In")),
//               FilledButton(onPressed: (){Navigator.push(context, MaterialPageRoute(builder: (_)=>SignupScreen()));}, child: Text("Sign Up")),
//
//             ],
//           ),
//         ),
//       ),
//     );
//
//   }
//   void _onTapSubmitButton(){
//     if(_formKey.currentState!.validate()){
//       _logInUser();
//     }
//   }
//   Future<void> _logInUser() async {
//     try {
//       UserCredential user = await FirebaseAuth.instance
//           .signInWithEmailAndPassword(email: _emailTEController.text.trim(),
//         password: _passwordTEController.text,
//       );
//       showSnackbar("user login success");
//       // Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) =>HomeScreen()), (predicate)=>false);
//     } on FirebaseAuthException catch(e) {
//       showSnackbar(e.message ?? "something went wrong");
//     }catch(e){
//       showSnackbar(e.toString());
//     }
//   }
//   void showSnackbar(String message) {
//     ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
//   }
// }