
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/services/chat_service.dart';
import 'package:flutter_application_1/view_model/app_brain.dart';
import 'package:flutter_application_1/views/Signin.dart';
import 'package:flutter_application_1/views/private_chat.dart';
import 'package:flutter_application_1/widgets/custom_userlist.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Appbrain appBrain = Appbrain();

  @override
  void initState() {
    appBrain.getUsers();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Users List", style: TextStyle(color: Colors.white)),
        centerTitle: false,
        backgroundColor: Colors.blue,
        actions: [
          IconButton(
            onPressed: () async {
              await FirebaseAuth.instance.signOut();
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => SignInScreen()),
                (route) => false,
              );
            },
            icon: Icon(Icons.logout, color: Colors.white),
          ),
        ],
      ),

      body: Column(
        children: [
          Expanded(
            child: ValueListenableBuilder(
              valueListenable: appBrain.users,
              builder: (context, value, child) {
                return ListView.builder(
                  itemCount: appBrain.users.value.length,
                  itemBuilder: (context, index) {
                    final model = appBrain.users.value[index];
                    return GestureDetector(
                      onTap: () async {
                        //creates id

                        final chatId = ChatService.createChatId(model.id);

                        //check if id already exists

                        final doesExists = await ChatService.doesIdExist(
                          chatId,
                        );

                        if (doesExists) {
                          print("chat already exist");

                          //if exists => Navigate only
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder:
                                  (context) =>
                                      PrivateChatScreen(chatId: chatId),
                            ),
                          );
                        } else {
                          print("creating new chat and navigating");

                          //if new => create document then navigate
                          await ChatService.createChat(chatId);

                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder:
                                  (context) =>
                                      PrivateChatScreen(chatId: chatId),
                            ),
                          );
                        }
                      },
                      child: UserCard(model: model),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
