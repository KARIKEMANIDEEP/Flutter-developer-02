import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:developer_03_nano_social_platform/components/my_list_tile.dart';
import 'package:developer_03_nano_social_platform/components/my_textfield.dart';
import 'package:developer_03_nano_social_platform/database/firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../components/my_drawer.dart';
import '../components/my_post_button.dart';
class Homepage extends StatelessWidget {
   Homepage({super.key});

  final TextEditingController newPostController = TextEditingController();
  //firestore access
   final  FirestoreDatabase database = FirestoreDatabase();
  //post message
   void postMessage(){
     //only post message if there is something in the textfield
     if(newPostController.text.isNotEmpty){
       String message = newPostController.text;
       database.addPost(message);
     }
     //clear the controller
     newPostController.clear();
   }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      appBar: AppBar(title: Text("W A L L"),
        backgroundColor: Colors.transparent,
        centerTitle: true,
        foregroundColor: Theme.of(context).colorScheme.inversePrimary,
      elevation: 0,
   ),
      drawer: MyDrawer(),
      body: Column(
        children: [
          Padding(
              padding: EdgeInsets.all(25),
          child: Row(
            children: [
              Expanded(
                child: MyTextfield(
                  hintText: 'Say something',
                  obscureText: false,
                  controller: newPostController,
                ),
              ),
              //post button
              PostButton(
                onTap: postMessage,
              )
            ],
          )
          ),
          //posts
          StreamBuilder(
            stream: database.getPostsStream(),
              builder: (context, snapshot){
              //show loading circle
                if(snapshot.connectionState == ConnectionState.waiting){
                  return Center(
                    child: CircularProgressIndicator(),
                  );
                }
                //get all users
                final posts = snapshot.data!.docs;
                //no data
                if(snapshot.data == null || posts.isEmpty){
                  return const Center(
                    child: Padding(
                        padding: EdgeInsets.all(25),
                    child: Text('No posts.. Post something!'),
                    ),
                  );
                }
                //return a list
                return Expanded(
                    child: ListView.builder(
                      itemCount: posts.length,
                      itemBuilder: (context, index){
                        //get each  individual post
                        final post = posts[index];
                        //get data from each post
                        String message = post['PostMessage'];
                        String userEmail = post['UserEmail'];
                        Timestamp timestamp = post['TimeStamp'];
                        //return a list tile
                        return MyListTile(
                            title: message,
                            subTitle: userEmail
                        );
                      },
                    )
                );
              })
        ],
      ),
    );
  }
}
