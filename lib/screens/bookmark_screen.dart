import 'package:flutter/material.dart';

import '../services/bookmark_service.dart';
import '../navigation/main_navigation.dart';

class BookmarkScreen
    extends StatefulWidget {

  const BookmarkScreen({
    super.key,
  });

  @override
  State<BookmarkScreen>
      createState() =>
          _BookmarkScreenState();
}

class _BookmarkScreenState
    extends State<
        BookmarkScreen> {

  List data = [];

  bool loading =
      true;

  Future load()
  async {

    data =
        await BookmarkService
            .load();

    loading =
        false;

    setState(() {});
  }

  @override
  void initState() {

    super.initState();

    load();
  }

  @override
  Widget build(
      BuildContext context) {

    return WillPopScope(

      onWillPop:
          () async {

        Navigator.pushReplacement(

context,

MaterialPageRoute(

builder:
(_)=>

const MainNavigation(
initialIndex:0,
),
),
);

        return false;
      },

      child:
          Scaffold(

        backgroundColor:
            const Color(
          0xffF7F8FD,
        ),

        appBar:
            AppBar(

          leading:
              IconButton(

            icon:
                const Icon(
              Icons.arrow_back,
            ),

            onPressed:
                () {

              Navigator.popUntil(

                context,

                (route) =>
                    route.isFirst,
              );
            },
          ),

          title:
              const Text(
            "Offline Bookmark",
          ),

          elevation:
              0,

          backgroundColor:
              Colors.transparent,
        ),

////////////////////////////////////////////////
//////////// BODY
////////////////////////////////////////////////

        body:

            loading

                ?

                const Center(

                  child:

                      CircularProgressIndicator(),
                )

                :

                data.isEmpty

                    ?

                    Center(

                      child:

                          Column(

                        mainAxisAlignment:
                            MainAxisAlignment.center,

                        children: [

                          Icon(

                            Icons.bookmark_border,

                            size:
                                100,

                            color:
                                Colors.grey.shade400,
                          ),

                          const SizedBox(
                            height:
                                20,
                          ),

                          const Text(

                            "No Bookmark Yet",

                            style:
                                TextStyle(

                              fontSize:
                                  22,

                              fontWeight:
                                  FontWeight.bold,
                            ),
                          ),

                          const SizedBox(
                            height:
                                10,
                          ),

                          const Text(
                            "Save article to read later",
                          ),
                        ],
                      ),
                    )

////////////////////////////////////////////////
//////////// LIST
////////////////////////////////////////////////

                    :

                    ListView.builder(

                      padding:
                          const EdgeInsets.all(
                              20),

                      itemCount:
                          data.length,

                      itemBuilder:
                          (
                        context,
                        i,
                      ) {

                        return Container(

                          margin:
                              const EdgeInsets.only(
                                  bottom:
                                      16),

                          decoration:
                              BoxDecoration(

                            color:
                                Colors.white,

                            borderRadius:
                                BorderRadius.circular(
                                    20),

                            boxShadow: [

                              BoxShadow(

                                color:
                                    Colors.black
                                        .withOpacity(
                                            .05),

                                blurRadius:
                                    10,
                              )
                            ],
                          ),

                          child:
                              ListTile(

                            contentPadding:

                                const EdgeInsets.all(
                                    18),

                            leading:

                                Container(

                              width:
                                  60,

                              height:
                                  60,

                              decoration:
                                  BoxDecoration(

                                color:
                                    Colors.deepPurple
                                        .shade50,

                                borderRadius:
                                    BorderRadius.circular(
                                        15),
                              ),

                              child:
                                  const Icon(

                                Icons.bookmark,

                                color:
                                    Colors.deepPurple,
                              ),
                            ),

                            title:

                                Text(

                              data[i]
                                      [
                                      "title"] ??
                                  "-",

                              style:
                                  const TextStyle(

                                fontWeight:
                                    FontWeight.bold,

                                fontSize:
                                    18,
                              ),
                            ),

                            subtitle:

                                const Text(
                              "Saved Offline",
                            ),

                            trailing:

                                IconButton(

                              icon:
                                  const Icon(
                                Icons.delete,
                              ),

                              onPressed:
                                  () {

                                data.removeAt(
                                    i);

                                setState(
                                    () {});
                              },
                            ),
                          ),
                        );
                      },
                    ),
      ),
    );
  }
}