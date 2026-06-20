import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../services/firestore_service.dart';

class EditProfileScreen extends StatefulWidget {
  final Map data;

  const EditProfileScreen({
    super.key,
    required this.data,
  });

  @override
  State<EditProfileScreen> createState() =>
      _EditProfileScreenState();
}

class _EditProfileScreenState
    extends State<EditProfileScreen> {

  late TextEditingController name;
  late TextEditingController instagram;
  late TextEditingController photo;

  bool loading = false;

  @override
  void initState() {
    super.initState();

    name = TextEditingController(
      text:
          widget.data["name"] ??
              "",
    );

    instagram =
        TextEditingController(
      text:
          widget.data[
                  "instagram"] ??
              "",
    );

    photo =
        TextEditingController(
      text:
          widget.data[
                  "photo"] ??
              "",
    );
  }

  Future save() async {

    setState(() {
      loading = true;
    });

    try {

      final uid =
          FirebaseAuth
              .instance
              .currentUser!
              .uid;

      await FirestoreService.db

          .collection(
              "users")

          .doc(uid)

          .update({

        "name":
            name.text,

        "instagram":
            instagram.text,

        "photo":
            photo.text,
      });

      if (!mounted)
        return;

      ScaffoldMessenger.of(
              context)
          .showSnackBar(

        const SnackBar(

          content:
              Text(
            "Profile Updated",
          ),
        ),
      );

      Navigator.pop(
          context);

    } catch (e) {

      ScaffoldMessenger.of(
              context)
          .showSnackBar(

        SnackBar(

          content:
              Text(
            e.toString(),
          ),
        ),
      );
    }

    setState(() {
      loading = false;
    });
  }

  @override
  Widget build(
      BuildContext context) {

    return Scaffold(

      backgroundColor:
          const Color(
        0xffF6F8FC,
      ),

      appBar:
          AppBar(

        elevation: 0,

        title:
            const Text(
          "Edit Profile",
        ),
      ),

      body:

          SingleChildScrollView(

        padding:
            const EdgeInsets.all(
                24),

        child:

            Column(

          children: [

            CircleAvatar(

              radius: 60,

              backgroundImage:

                  photo
                          .text
                          .isNotEmpty

                      ? NetworkImage(
                          photo.text,
                        )

                      : null,

              child:

                  photo.text
                          .isEmpty

                      ? const Icon(

                          Icons.person,

                          size: 50,
                        )

                      : null,
            ),

            const SizedBox(
              height: 30,
            ),

            field(
              "Name",
              name,
              Icons.person,
            ),

            const SizedBox(
              height: 20,
            ),

            field(
              "Instagram",
              instagram,
              Icons.alternate_email,
            ),

            const SizedBox(
              height: 20,
            ),

            field(
              "Photo URL",
              photo,
              Icons.image,
            ),

            const SizedBox(
              height: 40,
            ),

            SizedBox(

              width:
                  double.infinity,

              height:
                  60,

              child:

                  ElevatedButton(

                onPressed:

                    loading
                        ? null
                        : save,

                style:

                    ElevatedButton
                        .styleFrom(

                  shape:

                      RoundedRectangleBorder(

                    borderRadius:
                        BorderRadius.circular(
                            18),
                  ),
                ),

                child:

                    loading

                        ? const CircularProgressIndicator()

                        : const Text(

                            "Save Changes",

                            style:
                                TextStyle(
                              fontSize:
                                  18,
                            ),
                          ),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget field(
    String label,
    TextEditingController c,
    IconData icon,
  ) {

    return TextField(

      controller:
          c,

      decoration:
          InputDecoration(

        prefixIcon:
            Icon(
          icon,
        ),

        labelText:
            label,

        filled:
            true,

        fillColor:
            Colors.white,

        border:
            OutlineInputBorder(

          borderRadius:
              BorderRadius.circular(
                  18),

          borderSide:
              BorderSide.none,
        ),
      ),
    );
  }
}