import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirestoreService {

  static final db =
      FirebaseFirestore.instance;

////////////////////////////////////////////////
/// SAVE USER
////////////////////////////////////////////////

 static Future<bool>
saveUser({

required String name,

required String email,

required String instagram,

})

async {

try{

final user=

FirebaseAuth
.instance
.currentUser;

if(
user==
null
){

print(
"USER NULL",
);

return false;
}

await db

.collection(
"users",
)

.doc(
user.uid,
)

.set({

"name":
name,

"email":
email,

"instagram":
instagram,

"photo":
"",

});

print(
"FIRESTORE SUCCESS",
);

return true;

}

catch(e){

print(
e.toString(),
);

return false;

}

}

////////////////////////////////////////////////
/// PROFILE
////////////////////////////////////////////////

  static Stream<DocumentSnapshot>
      profile() {

    final user =
        FirebaseAuth
            .instance
            .currentUser;

    return db

        .collection(
            "users")

        .doc(
            user!.uid)

        .snapshots();
  }

////////////////////////////////////////////////
/// FAVORITE
////////////////////////////////////////////////

  static Future favorite({

    required int id,

    required String title,

    required String image,

  }) async {

    final user =
        FirebaseAuth
            .instance
            .currentUser;

    await db

        .collection(
            "favorites")

        .doc(
            user!.uid)

        .collection(
            "items")

        .doc(
            id.toString())

        .set({

      "title":
          title,

      "image":
          image,
    });
  }

////////////////////////////////////////////////
/// GET FAVORITE
////////////////////////////////////////////////

  static Stream<QuerySnapshot>
      favorites() {

    final user =
        FirebaseAuth
            .instance
            .currentUser;

    return db

        .collection(
            "favorites")

        .doc(
            user!.uid)

        .collection(
            "items")

        .snapshots();
  }
}