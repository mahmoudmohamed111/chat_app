import 'package:chat_app/constants.dart';
import 'package:flutter/material.dart';

class BubbleChat extends StatelessWidget {
  String? message;
  BubbleChat({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        padding: EdgeInsets.only(left: 10, top: 20, bottom: 20, right: 10),
        margin: EdgeInsets.symmetric(horizontal: 15, vertical: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
            bottomRight: Radius.circular(40),
            topLeft: Radius.circular(40),
            topRight: Radius.circular(40),
          ),
          color: kPrimaryColor,
        ),
        child: Text(
          message!,
          style: TextStyle(fontSize: 15, color: Colors.white),
        ),
      ),
    );
  }
}

class BubbleChatForFriend extends StatelessWidget {
  String? message;
  BubbleChatForFriend({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerRight,
      child: Container(
        padding: EdgeInsets.only(left: 10, top: 20, bottom: 20, right: 10),
        margin: EdgeInsets.symmetric(horizontal: 15, vertical: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(40),
            topLeft: Radius.circular(40),
            topRight: Radius.circular(40),
          ),
          color: Colors.orange,
        ),
        child: Text(
          message!,
          style: TextStyle(fontSize: 15, color: Colors.white),
        ),
      ),
    );
  }
}
