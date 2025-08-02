// import 'package:flutter/material.dart';
// import 'package:phone_pe/phone_pe_ui/models/slider_model.dart';
//
// class UserList extends StatefulWidget {
//   const UserList({super.key});
//
//   @override
//   State<UserList> createState() => _UserListState();
// }
//
// class _UserListState extends State<UserList> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Slider List"),),
//       body: ListView.builder(
//         itemCount: userList.length,
//
//
//
//         itemBuilder: (context, index) {
//           final user = userList[index];
//           return Card(
//             child: ListTile(
//               leading: CircleAvatar(
//                 backgroundImage: NetworkImage(user.imageUrl),
//               ),
//               title: Text(user.text),
//             ),
//           );
//
//       },),
//     );
//   }
// }
