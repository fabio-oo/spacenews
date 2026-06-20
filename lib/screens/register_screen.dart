import 'package:flutter/material.dart';

import '../services/auth_service.dart';
import '../services/firestore_service.dart';

import 'login_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({
    super.key,
  });

  @override
  State<RegisterScreen> createState() =>
      _RegisterScreenState();
}

class _RegisterScreenState
    extends State<RegisterScreen> {
  final name =
      TextEditingController();

  final instagram =
      TextEditingController();

  final email =
      TextEditingController();

  final password =
      TextEditingController();

  bool loading = false;

  Future register() async {

if(

name.text.isEmpty ||

instagram.text.isEmpty ||

email.text.isEmpty ||

password.text.isEmpty

){

ScaffoldMessenger.of(
context,
)

.showSnackBar(

const SnackBar(

content:

Text(
"Isi semua data",
),
),
);

return;
}

setState(() {

loading =
true;

});

////////////////////////////////////////////////
/// REGISTER FIREBASE
////////////////////////////////////////////////

final result =

await AuthService
.register(

email:
email.text,

password:
password.text,
);

////////////////////////////////////////////////
/// SAVE FIRESTORE
////////////////////////////////////////////////

if(
result ==
null
){

bool saved =

await FirestoreService
.saveUser(

name:
name.text,

email:
email.text,

instagram:
instagram.text,
);

if(
saved==
false
){

setState((){

loading=
false;

});

ScaffoldMessenger.of(
context,
)

.showSnackBar(

const SnackBar(

content:

Text(
"Gagal menyimpan profile",
),
),
);

return;

}

if(
mounted
){

Navigator.pushReplacement(

context,

MaterialPageRoute(

builder:
(_)=>

const LoginScreen(),
),
);
}

}

else{

ScaffoldMessenger.of(
context,
)

.showSnackBar(

SnackBar(

content:

Text(
result,
),
),
);
}

setState(() {

loading =
false;

});
}

  @override
  Widget build(
      BuildContext context) {
    return Scaffold(
      backgroundColor:
          const Color(
        0xffF7F8FD,
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding:
              const EdgeInsets.all(
            28,
          ),

          child: Column(
            children: [
              const SizedBox(
                height: 40,
              ),

              Container(
                width: 120,
                height: 120,

                decoration:
                    BoxDecoration(
                  color:
                      Colors.deepPurple,

                  borderRadius:
                      BorderRadius
                          .circular(
                    35,
                  ),
                ),

                child: const Icon(
                  Icons.public,

                  size: 60,

                  color:
                      Colors.white,
                ),
              ),

              const SizedBox(
                height: 30,
              ),

              const Text(
                "Create Account",

                style:
                    TextStyle(
                  fontSize: 32,

                  fontWeight:
                      FontWeight
                          .bold,
                ),
              ),

              const SizedBox(
                height: 10,
              ),

              const Text(
                "Join SpaceNews Core",
              ),

              const SizedBox(
                height: 40,
              ),

              field(
                controller:
                    name,

                label:
                    "Full Name",

                icon:
                    Icons.person,
              ),

              const SizedBox(
                height: 20,
              ),

              field(
                controller:
                    instagram,

                label:
                    "Instagram",

                icon:
                    Icons.alternate_email,
              ),

              const SizedBox(
                height: 20,
              ),

              field(
                controller:
                    email,

                label:
                    "Email",

                icon:
                    Icons.email,
              ),

              const SizedBox(
                height: 20,
              ),

              field(
                controller:
                    password,

                label:
                    "Password",

                icon:
                    Icons.lock,

                password:
                    true,
              ),

              const SizedBox(
                height: 35,
              ),

              ElevatedButton(
                onPressed:
                    loading
                        ? null
                        : register,

                child:
                    loading
                        ? const SizedBox(
                            height:
                                22,

                            width:
                                22,

                            child:
                                CircularProgressIndicator(
                              color:
                                  Colors.white,
                            ),
                          )
                        : const Text(
                            "Daftar",

                            style:
                                TextStyle(
                              fontSize:
                                  18,
                            ),
                          ),
              ),

              const SizedBox(
                height: 25,
              ),

              Row(
                mainAxisAlignment:
                    MainAxisAlignment
                        .center,

                children: [
                  const Text(
                    "Already have account?",
                  ),

                  TextButton(
                    onPressed:
                        () {
                      Navigator.push(
                        context,

                        MaterialPageRoute(
                          builder:
                              (_) =>
                                  const LoginScreen(),
                        ),
                      );
                    },

                    child:
                        const Text(
                      "Login",
                    ),
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget field({
    required TextEditingController
        controller,

    required String label,

    required IconData icon,

    bool password = false,
  }) {
    return TextField(
      controller:
          controller,

      obscureText:
          password,

      decoration:
          InputDecoration(
        prefixIcon:
            Icon(icon),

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
            18,
          ),

          borderSide:
              BorderSide.none,
        ),
      ),
    );
  }
}