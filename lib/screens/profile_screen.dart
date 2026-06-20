import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../services/session_service.dart';
import 'edit_profile_screen.dart';
import 'register_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({
    super.key,
  });

  @override
  Widget build(
      BuildContext context) {

    final user =
        FirebaseAuth
            .instance
            .currentUser;

    if (user == null) {

      return const Scaffold(
        body: Center(
          child:
              Text(
            "User belum login",
          ),
        ),
      );
    }

    return Scaffold(

      body:
          StreamBuilder(

        stream:

            FirebaseFirestore
                .instance

                .collection(
                    "users")

                .doc(
                    user.uid)

                .snapshots(),

        builder:
            (
          context,
          snapshot,
        ) {

////////////////////////////////////////////////
//////// LOADING
////////////////////////////////////////////////

          if (snapshot
                  .connectionState ==
              ConnectionState
                  .waiting) {

            return const Center(
              child:
                  CircularProgressIndicator(),
            );
          }

////////////////////////////////////////////////
//////// TIDAK ADA DATA
////////////////////////////////////////////////

          if (!snapshot
                  .hasData ||
              !snapshot
                  .data!
                  .exists) {

            return const Center(

              child:
                  Text(

                "Profile belum dibuat",
              ),
            );
          }

////////////////////////////////////////////////
//////// DATA
////////////////////////////////////////////////

          final data =
              snapshot
                      .data!
                      .data()
                  as Map;

          return SafeArea(

            child:
                Padding(

              padding:
                  const EdgeInsets.all(
                      25),

              child:
                  Column(

                children: [

                  const SizedBox(
                    height:
                        30,
                  ),

                  CircleAvatar(

                    radius:
                        70,

                    backgroundImage:

                        data[
                                    "photo"] !=
                                null &&
                            data["photo"]
                                .toString()
                                .isNotEmpty

                        ? NetworkImage(
                            data[
                                "photo"],
                          )

                        : null,

                    child:

                        data[
                                    "photo"] ==
                                null

                            ? const Icon(

                                Icons
                                    .person,

                                size:
                                    60,
                              )

                            : null,
                  ),

                  const SizedBox(
                    height:
                        20,
                  ),

                  Text(

                    data[
                            "name"] ??
                        "-",

                    style:
                        const TextStyle(

                      fontSize:
                          28,

                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  const SizedBox(
                    height:
                        8,
                  ),

                  Text(
                    data[
                            "email"] ??
                        "-",
                  ),

                  const SizedBox(
                    height:
                        10,
                  ),

                  Text(
                    "@${data["instagram"] ?? "-"}",
                  ),

                  const SizedBox(
                    height:
                        30,
                  ),

                  ElevatedButton(

                    onPressed:
                        () {

                      Navigator.push(

                        context,

                        MaterialPageRoute(

                          builder:
                              (_) =>
                                  EditProfileScreen(
                                    data:
                                        data,
                                  ),
                        ),
                      );
                    },

                    child:
                        const Text(
                      "Edit Profile",
                    ),
                  ),

                  const Spacer(),

                  ElevatedButton(

                    style:
                        ElevatedButton.styleFrom(

                      backgroundColor:
                          Colors.red,
                    ),

                    onPressed:
                        () async {

                      await FirebaseAuth
                          .instance
                          .signOut();

                      await SessionService
                          .clear();

                      Navigator.pushAndRemoveUntil(

                        context,

                        MaterialPageRoute(

                          builder:
                              (_) =>
                                  const RegisterScreen(),
                        ),

                        (
                          route,
                        ) =>
                            false,
                      );
                    },

                    child:
                        const Text(
                      "Logout",
                    ),
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}