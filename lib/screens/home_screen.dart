import 'package:flutter/material.dart';

import 'package:cached_network_image/cached_network_image.dart';

import 'package:shimmer/shimmer.dart';

import '../models/article_model.dart';

import '../services/api_service.dart';

import 'detail_screen.dart';

class HomeScreen
    extends StatefulWidget {

  const HomeScreen({
    super.key,
  });

  @override
  State<HomeScreen>
      createState() =>
          _HomeScreenState();
}

class _HomeScreenState
    extends State<HomeScreen> {

  List<Article> all = [];

  List<Article> filtered = [];

  bool loading =
      true;

  final search =
      TextEditingController();

  Future load() async {

    loading =
        true;

    setState(() {});

    all =
        await ApiService
            .getNews();

    filtered =
        all;

    loading =
        false;

    setState(() {});
  }

  @override
  void initState() {

    super.initState();

    load();
  }

  void searching(
      String value) {

    filtered =
        all.where(

      (e) {

        return e.title
            .toLowerCase()

            .contains(

              value
                  .toLowerCase(),
            );
      },
    ).toList();

    setState(() {});
  }

  @override
  Widget build(
      BuildContext context) {

    return Scaffold(

      body:
          SafeArea(

        child:
            RefreshIndicator(

          onRefresh:
              load,

          child:
              ListView(

            padding:
                const EdgeInsets.all(
                    20),

            children: [

              Row(

                children: [

                  const Expanded(

                    child:
                        Text(

                      "SpaceNews",

                      style:
                          TextStyle(

                        fontSize:
                            34,

                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),
                  ),

                  IconButton(

                    onPressed:
                        load,

                    icon:
                        const Icon(
                      Icons.refresh,
                    ),
                  )
                ],
              ),

              const SizedBox(
                height:
                    25,
              ),

              TextField(

                controller:
                    search,

                onChanged:
                    searching,

                decoration:
                    InputDecoration(

                  hintText:
                      "Search News",

                  prefixIcon:
                      const Icon(
                    Icons.search,
                  ),

                  filled:
                      true,

                  fillColor:
                      Colors.white,

                  border:
                      OutlineInputBorder(

                    borderRadius:
                        BorderRadius.circular(
                            20),

                    borderSide:
                        BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(
                height:
                    25,
              ),

              Container(

                height:
                    180,

                decoration:
                    BoxDecoration(

                  gradient:
                      const LinearGradient(

                    colors: [

                      Color(
                          0xff4F46E5),

                      Color(
                          0xff8B5CF6),
                    ],
                  ),

                  borderRadius:
                      BorderRadius.circular(
                          25),
                ),

                child:
                    const Center(

                  child:
                      Text(

                    "Today's Headline",

                    style:
                        TextStyle(

                      color:
                          Colors.white,

                      fontSize:
                          32,

                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(
                height:
                    30,
              ),

////////////////////////////////////////////////
//////////// LOADING
////////////////////////////////////////////////

              if (loading)

                ...List.generate(

                  5,

                  (index) {

                    return Shimmer
                        .fromColors(

                      baseColor:
                          Colors
                              .grey
                              .shade300,

                      highlightColor:
                          Colors.white,

                      child:
                          Container(

                        margin:
                            const EdgeInsets.only(
                                bottom:
                                    20),

                        height:
                            250,

                        decoration:
                            BoxDecoration(

                          color:
                              Colors.white,

                          borderRadius:
                              BorderRadius.circular(
                                  20),
                        ),
                      ),
                    );
                  },
                )

////////////////////////////////////////////////
//////////// EMPTY
////////////////////////////////////////////////

              else if (
                  filtered
                      .isEmpty)

                const Column(

                  children: [

                    SizedBox(
                      height:
                          50,
                    ),

                    Icon(
                      Icons.search_off,

                      size:
                          100,
                    ),

                    SizedBox(
                      height:
                          20,
                    ),

                    Text(
                      "No Article Found",
                    ),
                  ],
                )

////////////////////////////////////////////////
//////////// DATA
////////////////////////////////////////////////

              else

                ...filtered.map(

                  (e) {

                    return GestureDetector(

                      onTap:
                          () {

                        Navigator.push(

                          context,

                          MaterialPageRoute(

                            builder:
                                (_) =>
                                    DetailScreen(
                                      article:
                                          e,
                                    ),
                          ),
                        );
                      },

                      child:
                          Container(

                        margin:
                            const EdgeInsets.only(
                                bottom:
                                    20),

                        decoration:
                            BoxDecoration(

                          color:
                              Colors.white,

                          borderRadius:
                              BorderRadius.circular(
                                  25),

                          boxShadow: [

                            BoxShadow(

                              blurRadius:
                                  20,

                              color:
                                  Colors.black12,
                            )
                          ],
                        ),

                        child:
                            Column(

                          children: [

                            ClipRRect(

                              borderRadius:
                                  const BorderRadius.vertical(
                                      top:
                                          Radius.circular(
                                              25)),

                              child:
                                  CachedNetworkImage(

                                imageUrl:
                                    e.image,

                                height:
                                    220,

                                width:
                                    double.infinity,

                                fit:
                                    BoxFit.cover,
                              ),
                            ),

                            Padding(

                              padding:
                                  const EdgeInsets.all(
                                      18),

                              child:
                                  Column(

                                crossAxisAlignment:
                                    CrossAxisAlignment.start,

                                children: [

                                  Text(

                                    e.title,

                                    maxLines:
                                        2,

                                    overflow:
                                        TextOverflow
                                            .ellipsis,

                                    style:
                                        const TextStyle(

                                      fontSize:
                                          20,

                                      fontWeight:
                                          FontWeight.bold,
                                    ),
                                  ),

                                  const SizedBox(
                                      height:
                                          10),

                                  Text(
                                    e.newsSite,
                                  ),
                                ],
                              ),
                            )
                          ],
                        ),
                      ),
                    );
                  },
                )
            ],
          ),
        ),
      ),
    );
  }
}