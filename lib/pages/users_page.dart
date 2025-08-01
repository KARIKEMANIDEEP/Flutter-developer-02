import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:developer_03_nano_social_platform/components/my_back_button.dart';
import 'package:developer_03_nano_social_platform/components/my_list_tile.dart';
import 'package:developer_03_nano_social_platform/helper/helper_functions.dart';
import 'package:flutter/material.dart';
class UsersPage extends StatelessWidget {
  const UsersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      body: StreamBuilder(
          stream: FirebaseFirestore.instance.collection("Users").snapshots(),
          builder: (context, snapshot){
            //any errors
            if(snapshot.hasError){
              displayMessageToUser('Something went wrong ', context);
            }
            //show loading circle
            if(snapshot.connectionState == ConnectionState.waiting){
              return const Center(
                child: CircularProgressIndicator(),
              );
            }
            if(snapshot.data == null){
              return const Text("No Data");
            }
            //get all users
            final users = snapshot.data!.docs;
            return Column(
              children: [
                //back button
                const Padding(
                    padding: EdgeInsets.only(top: 50,left: 25),
                child: Row(
                  children: [
                    MyBackButton()
                  ],
                ),
                ),
                //list of users of the app
                Expanded(
                  child: ListView.builder(
                    itemCount: users.length,
                      padding: EdgeInsets.all(0),
                      itemBuilder: (context, index){
                        //get all individual user
                      final user =  users[index];
                      //get data from each user
                      String username = user['username'];
                      String email  = user['email'];
                      
                      return MyListTile(title: username, subTitle: email);
                      }
                  ),
                ),
              ],
            );
          }
      ),
    );
  }
}
