import 'package:flutter/material.dart';

import '../services/firestore_service.dart';

class FavoriteScreen
    extends StatelessWidget {

  const FavoriteScreen({
    super.key,
  });

  @override
  Widget build(
      BuildContext context) {

    return StreamBuilder(

      stream:
          FirestoreService
              .favorites(),

      builder:
          (
        context,
        snapshot,
      ) {

        if (!snapshot
            .hasData) {

          return const Center(
            child:
                CircularProgressIndicator(),
          );
        }

        final docs =
            snapshot
                .data!
                .docs;

        return ListView(

          children:

              docs.map(

            (e) {

              return Card(

                child:
                    ListTile(

                  leading:
                      Image.network(
                    e["image"],
                  ),

                  title:
                      Text(
                    e["title"],
                  ),
                ),
              );
            },
          ).toList(),
        );
      },
    );
  }
}