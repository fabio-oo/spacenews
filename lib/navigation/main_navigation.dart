import 'package:flutter/material.dart';

import '../screens/home_screen.dart';
import '../screens/favorite_screen.dart';
import '../screens/notification_screen.dart';
import '../screens/profile_screen.dart';
import '../screens/bookmark_screen.dart';

class MainNavigation
extends StatefulWidget{

final int initialIndex;

const MainNavigation({

super.key,

this.initialIndex=0,
});

  @override
  State<MainNavigation> createState() =>
      _MainNavigationState();
}

class _MainNavigationState
    extends State<MainNavigation> {

  late int currentIndex;

  final List<Widget> pages = [

    const HomeScreen(),

    const FavoriteScreen(),

    const NotificationScreen(),

    const ProfileScreen(),

    const BookmarkScreen(),
  ];

  @override
void initState(){

super.initState();

currentIndex=
widget.initialIndex;

}

  @override
  Widget build(
      BuildContext context) {

    return Scaffold(

      body: AnimatedSwitcher(

        duration:
            const Duration(
          milliseconds: 350,
        ),

        child:
            pages[currentIndex],
      ),

      bottomNavigationBar:

          Container(

        margin:
            const EdgeInsets.all(
                15),

        decoration:
            BoxDecoration(

          borderRadius:
              BorderRadius.circular(
                  30),

          boxShadow: [

            BoxShadow(

              color:
                  Colors.black
                      .withOpacity(
                          .1),

              blurRadius:
                  20,
            )
          ],
        ),

        child:
            ClipRRect(

          borderRadius:
              BorderRadius.circular(
                  30),

          child:
              NavigationBar(

            height: 75,

            selectedIndex:
                currentIndex,

            backgroundColor:
                Colors.white,

            indicatorColor:
                const Color(
              0xffECE8FF,
            ),

            labelBehavior:
                NavigationDestinationLabelBehavior
                    .alwaysShow,

            onDestinationSelected:
                (value) {

              setState(() {

                currentIndex =
                    value;
              });
            },

            destinations:
                const [

              NavigationDestination(

                icon:
                    Icon(
                  Icons.home_outlined,
                ),

                selectedIcon:
                    Icon(
                  Icons.home,
                ),

                label:
                    "Home",
              ),

              NavigationDestination(

                icon:
                    Icon(
                  Icons.favorite_border,
                ),

                selectedIcon:
                    Icon(
                  Icons.favorite,
                ),

                label:
                    "Favorite",
              ),

              NavigationDestination(

                icon:
                    Icon(
                  Icons.notifications_none,
                ),

                selectedIcon:
                    Icon(
                  Icons.notifications,
                ),

                label:
                    "Notification",
              ),

              NavigationDestination(

                icon:
                    Icon(
                  Icons.person_outline,
                ),

                selectedIcon:
                    Icon(
                  Icons.person,
                ),

                label:
                    "Profile",
              ),
              NavigationDestination(

                icon:
                    Icon(
                  Icons.bookmark_border,
                ),

                selectedIcon:
                    Icon(
                  Icons.bookmark,
                ),

                label:
                    "Bookmark",
              ),
            ],
          ),
        ),
      ),
    );
  }
}