import 'package:flutter/material.dart';
import '../navigation/main_navigation.dart';

class NotificationScreen
    extends StatelessWidget {

  const NotificationScreen({
    super.key,
  });

  @override
  Widget build(
      BuildContext context) {

    final notifications = [

      {
        "title":
            "New Headline Released",

        "desc":
            "SpaceX announces next mission",

        "icon":
            Icons.rocket_launch,

        "time":
            "2 min ago",
      },

      {
        "title":
            "Favorite Saved",

        "desc":
            "Article added successfully",

        "icon":
            Icons.favorite,

        "time":
            "1 hour ago",
      },

      {
        "title":
            "Daily News Updated",

        "desc":
            "20 new articles available",

        "icon":
            Icons.newspaper,

        "time":
            "Today",
      },
    ];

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

      child: Scaffold(

        backgroundColor:
            const Color(
          0xffF7F8FD,
        ),

        appBar: AppBar(

          leading: IconButton(

            icon:
                const Icon(
              Icons.arrow_back,
            ),

            onPressed: () {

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

},
          ),

          backgroundColor:
              Colors.transparent,

          elevation: 0,

          title:
              const Text(

            "Notifications",

            style:
                TextStyle(

              fontWeight:
                  FontWeight.bold,
            ),
          ),
        ),

        body: ListView.builder(

          padding:
              const EdgeInsets.all(
                  20),

          itemCount:
              notifications.length,

          itemBuilder:
              (
            context,
            index,
          ) {

            final item =
                notifications[
                    index];

            return Container(

              margin:
                  const EdgeInsets.only(
                      bottom:
                          16),

              padding:
                  const EdgeInsets.all(
                      18),

              decoration:
                  BoxDecoration(

                color:
                    Colors.white,

                borderRadius:
                    BorderRadius.circular(
                        22),

                boxShadow: [

                  BoxShadow(

                    color:
                        Colors.black
                            .withOpacity(
                                .05),

                    blurRadius:
                        12,
                  )
                ],
              ),

              child:
                  Row(

                children: [

                  Container(

                    width:
                        60,

                    height:
                        60,

                    decoration:
                        BoxDecoration(

                      color:
                          Colors
                              .deepPurple
                              .shade50,

                      borderRadius:
                          BorderRadius.circular(
                              18),
                    ),

                    child:
                        Icon(

                      item["icon"]
                          as IconData,

                      color:
                          Colors
                              .deepPurple,

                      size:
                          30,
                    ),
                  ),

                  const SizedBox(
                    width:
                        18,
                  ),

                  Expanded(

                    child:
                        Column(

                      crossAxisAlignment:
                          CrossAxisAlignment
                              .start,

                      children: [

                        Text(

                          item["title"]
                              as String,

                          style:
                              const TextStyle(

                            fontSize:
                                18,

                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),

                        const SizedBox(
                          height:
                              6,
                        ),

                        Text(
                          item["desc"]
                              as String,
                        ),
                      ],
                    ),
                  ),

                  Text(
                    item["time"]
                        as String,
                  )
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}