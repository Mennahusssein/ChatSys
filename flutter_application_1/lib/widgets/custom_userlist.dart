import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/user_model.dart';

class UserCard extends StatelessWidget {
  const UserCard({super.key, required this.model});

  final UserModel model;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        radius: 20,
        backgroundImage: NetworkImage(
          "https://upload.wikimedia.org/wikipedia/commons/7/7c/Profile_avatar_placeholder_large.png?20150327203541",
        ),
      ),
      title: Text(model.username),
      subtitle: Text(model.email),
      trailing: Icon(Icons.arrow_forward_ios),
    );
  }
}
