import 'package:chat_app/constants.dart';
import 'package:chat_app/models/message_model.dart';
import 'package:chat_app/widgets/Chat_Bubble.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ChatPage extends StatelessWidget {
  static String id = "Chat";
  CollectionReference messages = FirebaseFirestore.instance.collection(
    kMessageCollection,
  );
  TextEditingController messageController = TextEditingController();
  final ScrollController scrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
    var email_Id = ModalRoute.settingsOf(context)?.arguments;
    return StreamBuilder<QuerySnapshot>(
      stream: messages.orderBy("createdAt", descending: true).snapshots(),
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          List<MessageModel> MessagesList = [];
          for (var element in snapshot.data!.docs) {
            MessagesList.add(MessageModel.fromjson(element));
          }
          return Scaffold(
            appBar: AppBar(
              automaticallyImplyLeading: false,
              backgroundColor: kPrimaryColor,
              centerTitle: true,
              title: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset(kLogo, height: 50),
                  Text("Chat", style: TextStyle(fontSize: 25)),
                ],
              ),
            ),
            body: Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    reverse: true,
                    physics: BouncingScrollPhysics(),
                    controller: scrollController,
                    itemCount: MessagesList.length,
                    itemBuilder: (context, index) {
                      return MessagesList[index].id == email_Id
                          ? BubbleChat(message: MessagesList[index].message)
                          : BubbleChatForFriend(
                              message: MessagesList[index].message,
                            );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 20,
                    horizontal: 15,
                  ),
                  child: TextField(
                    controller: messageController,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderSide: BorderSide(color: kPrimaryColor),
                        borderRadius: BorderRadius.circular(20),
                      ),

                      hintText: "Type your message here",

                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 15,
                      ),
                      suffixIcon: GestureDetector(
                        onTap: () {
                          messages.add({
                            "text": messageController.text,
                            "createdAt": DateTime.now(),
                            "id": email_Id,
                          });
                          scrollController.animateTo(
                            0,
                            duration: Duration(milliseconds: 300),
                            curve: Curves.easeInOut,
                          );
                          messageController.clear();
                        },
                        child: Icon(Icons.send),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        } else {
          return Center(child: CircularProgressIndicator());
        }
      },
    );
  }
}
