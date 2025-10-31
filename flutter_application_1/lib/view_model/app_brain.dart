import 'package:flutter/widgets.dart';
import 'package:flutter_application_1/services/chat_service.dart';
import 'package:flutter_application_1/models/user_model.dart';

class Appbrain {
  ValueNotifier<List<UserModel>> users = ValueNotifier([]);

  void getUsers() async {
    final serviceUsers = await ChatService.getUsers();

    users.value = serviceUsers;

    //
  }
}
