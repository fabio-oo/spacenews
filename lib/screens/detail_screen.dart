import 'package:flutter/material.dart';

import '../models/article_model.dart';

import '../services/firestore_service.dart';

class DetailScreen
    extends StatefulWidget {

  final Article article;

  const DetailScreen({

    super.key,

    required this.article,
  });

  @override
  State<DetailScreen>
      createState() =>
          _DetailScreenState();
}

class _DetailScreenState
    extends State<
        DetailScreen> {

  bool fav =
      false;

  @override
  Widget build(
      BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        actions: [

          IconButton(

            onPressed:
                () async {

              setState(() {
                fav =
                    !fav;
              });

              await FirestoreService
                  .favorite(

                id:
                    widget.article.id,

                title:
                    widget.article.title,

                image:
                    widget.article.image,
              );
            },

            icon:
                Icon(

              fav
                  ? Icons.favorite
                  : Icons.favorite_border,

              color:
                  Colors.red,
            ),
          )
        ],
      ),

      body:
          SingleChildScrollView(

        child:
            Column(

          crossAxisAlignment:
              CrossAxisAlignment.start,

          children: [

            Image.network(
              widget
                  .article.image,
            ),

            Padding(

              padding:
                  const EdgeInsets.all(
                      20),

              child:
                  Column(

                crossAxisAlignment:
                    CrossAxisAlignment.start,

                children: [

                  Text(

                    widget.article.title,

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
                        10,
                  ),

                  Text(
                    widget
                        .article
                        .newsSite,
                  ),

                  const SizedBox(
                    height:
                        20,
                  ),

                  Text(
                    widget
                        .article
                        .summary,
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}