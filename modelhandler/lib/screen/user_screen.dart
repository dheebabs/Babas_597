// // import 'package:flutter/material.dart';
// // import 'dart:convert';
// // import 'package:http/http.dart' as http;
// // import '../model/user_model.dart';

// // class UserScreen extends StatefulWidget {
// //   const UserScreen({super.key});

// //   @override
// //   State<UserScreen> createState() => _UserScreenState();
// // }

// // class _UserScreenState extends State<UserScreen> {
// //   List<User> users = [];
// //   bool isloading = false;

// //   Future<void> fetchUsers() async {
// //     setState(() {
// //       isloading = true;
// //     });

// //     final response = await http.get(
// //       Uri.parse('https://jsonplaceholder.typicode.com/users/'),
// //     );

// //     // 404
// //     //505
// //     //200

// //     if (response.statusCode == 200) {
// //       List<dynamic> jsonData = json.decode(response.body);
// //       setState(() {
// //         users = jsonData.map((json) => User.fromjason(json)).toList();
// //         isloading = false;
// //       });
// //     }
// //   }

// // @override
// //   void initState() {
// //     fetchUsers();
// //     super.initState();
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       body: isloading
// //           ? Center(child: CircularProgressIndicator())
// //           : ListView.builder(
// //               itemCount: users.length,
// //               itemBuilder: (context, index) {
// //                 User user = users[index];

// //                 return ListTile(
// //                   title: Text(user.name),
// //                   subtitle: Text(user.email),
// //                 );
// //               },
// //             ),
// //     );
// //   }
// // }

// import 'package:flutter/material.dart';
// import 'package:modelhandler/controller/users_controller.dart';
// import 'package:modelhandler/model/user_model.dart';

// class UserScreen extends StatefulWidget {
//   const UserScreen({super.key});

//   @override
//   State<UserScreen> createState() => _UserScreenState();
// }

// class _UserScreenState extends State<UserScreen> {
//   final controller = UserController();
//   List<User> users = [];
//   final nameController = TextEditingController();
//   final emailController = TextEditingController();

//   void loaduyser() async {
//     final userdata = await controller.getUsers();
//     setState(() {
//       users = userdata;
//     });
//   }

//   void adduser() async {
//     if (nameController.text.isEmpty || emailController.text.isEmpty) {
//       return;
//     } else {
//       final user = User(name: nameController.text, email: emailController.text);
//       await controller.addUser(user);
//       nameController.clear();
//       emailController.clear();
//       loaduyser();
//     }
//   }

//   void deleteuser(int id) async {
//     await controller.deleteUser(id);
//     loaduyser();
//   }

//   @override
//   void initState() {
//     super.initState();
//     loaduyser();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Column(
//         children: [
//           TextField(
//             controller: nameController,
//             decoration: InputDecoration(label: Text("Enter your name")),
//           ),
//           TextField(
//             controller: emailController,
//             decoration: InputDecoration(label: Text("Enter your email")),
//           ),
//           ElevatedButton(onPressed: () {
//             adduser();
//           }, child: Text("Add User")),

//           Expanded(
//             child: ListView.builder(
//               itemCount: users.length,
//               itemBuilder: (context, index) {
//                 final user = users[index];
//                 return ListTile(
//                   title: Text(user.name),
//                   subtitle: Text(user.email),
//                   trailing: IconButton(
//                     onPressed: () {
//                       deleteuser(user.id!);
//                     },
//                     icon: Icon(Icons.delete),
//                   ),
//                 );
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
