// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:firebase_core/firebase_core.dart';
// import 'package:flutter/material.dart';
//
// class SignupScreen extends StatefulWidget {
//   const SignupScreen({super.key});
//
//   @override
//   State<SignupScreen> createState() => _SignupScreenState();
// }
//
// class _SignupScreenState extends State<SignupScreen> {
//   final TextEditingController _emailTEController=TextEditingController();
//   final TextEditingController _passwordTEController=TextEditingController();
//   final TextEditingController _confirmPasswordTEController=TextEditingController();
//   final GlobalKey<FormState> _formKey=GlobalKey<FormState>();
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Sign Up"),),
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
//                   hintText: "Email "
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
//               TextFormField(
//                 controller: _confirmPasswordTEController,
//                 decoration: InputDecoration(
//                     hintText: "Confirm Password "
//                 ),
//                 validator: (String? value){
//                   if(value?.trim().isEmpty?? true){
//                     return "enter a valid password";
//                   }else if(value! !=_passwordTEController.text){
//                     return "confirm password does not match";
//                   }
//                   return null;
//                 },
//               ),
//               FilledButton(onPressed: _onTapSubmitButton, child: Text("Submit"))
//             ],
//           ),
//         ),
//       ),
//     );
//
//   }
//   void _onTapSubmitButton(){
//     if(_formKey.currentState!.validate()){
//       _createNewUser();
//     }
//   }
//   Future<void> _createNewUser() async {
//     try {
//       await FirebaseAuth.instance
//           .createUserWithEmailAndPassword(email: _emailTEController.text.trim(),
//         password: _passwordTEController.text,
//       );
//       showSnackbar("user registered success");
//     } on FirebaseAuthException catch(e) {
//       if (e.code == 'weak-password') {
//         showSnackbar('The password provided is too weak.');
//       } else if (e.code == 'email-already-in-use') {
//         showSnackbar('The account already exists for that email.');
//       }
//     }catch(e){
//       showSnackbar(e.toString());
//     }
//     }
//   void showSnackbar(String message) {
//     ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
//   }
// }