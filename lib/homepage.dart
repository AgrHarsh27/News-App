import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:newsapp/api_callers/category_news.dart';
import 'package:newsapp/api_callers/news_repo.dart';
import 'package:intl/intl.dart';
import 'package:newsapp/categories.dart';
import 'package:newsapp/detailednews.dart';
import 'package:newsapp/generalcategory.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  General general = General();
  CategoryNews apiCall = CategoryNews();
  NewsRepositories news = NewsRepositories();
  final format = DateFormat('MMMM dd, yyyy');
  String selectedSource = "bbc-news";
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final height = MediaQuery.sizeOf(context).height;
    return Scaffold(
      appBar: AppBar(
        actions: [
          PopupMenuButton<String>(
            child: Icon(Icons.more_vert),
            onSelected: (String value) {
              setState(() {
                selectedSource = value;
              });
            },
            itemBuilder: (context) {
              return [
                PopupMenuItem(value: "bbc-news", child: Text('BBC-NEWS')),
                PopupMenuItem(value: "abc-news", child: Text('ABC-NEWS')),
                PopupMenuItem(value: "axios", child: Text('AXIOS')),
                PopupMenuItem(value: "cnn", child: Text('CNN')),
              ];
            },
          ),
        ],
        leading: IconButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => Categories()),
            );
          },
          icon: Image.asset(
            'assets/images/category_icon.png',
            height: 30,
            width: 30,
          ),
        ),
        centerTitle: true,
        title: Text(
          'News',
          style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.w700),
        ),
      ),
      body: Column(
        children: [
          SizedBox(
            height: height * 0.55,
            width: width,
            child: Container(
              padding: EdgeInsets.all(8),
              child: FutureBuilder(
                future: news.fetchNewsChannelAPI(source: selectedSource),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Center(
                      child: SpinKitCircle(size: 40, color: Colors.blue),
                    );
                  } else {
                    return ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: snapshot.data!.articles!.length,
                      itemBuilder: (context, index) {
                        DateTime dateTime = DateTime.parse(
                          snapshot.data!.articles![index].publishedAt
                              .toString(),
                        );

                        return InkWell(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => DetailedNews(
                                  imgUrl: snapshot
                                      .data!
                                      .articles![index]
                                      .urlToImage
                                      .toString(),

                                  title: snapshot.data!.articles![index].title
                                      .toString(),
                                  content: snapshot
                                      .data!
                                      .articles![index]
                                      .description
                                      .toString(),
                                ),
                              ),
                            );
                          },
                          child: Stack(
                            children: [
                              Container(
                                padding: EdgeInsets.all(3),
                                height: height * 0.6,
                                width: width * 0.9,
                                child: ClipRRect(
                                  borderRadius: BorderRadiusGeometry.all(
                                    Radius.circular(15),
                                  ),
                                  child: Image(
                                    image: NetworkImage(
                                      snapshot.data!.articles![index].urlToImage
                                          .toString(),
                                    ),
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),

                              Positioned(
                                bottom: 20,
                                child: Container(
                                  padding: EdgeInsets.all(8),
                                  width: width * 0.9,
                                  child: Card(
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadiusGeometry.all(
                                        Radius.circular(12),
                                      ),
                                    ),
                                    elevation: 5,
                                    color: Colors.white,
                                    child: Container(
                                      padding: EdgeInsets.all(8),
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          Text(
                                            snapshot
                                                .data!
                                                .articles![index]
                                                .content
                                                .toString(),
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                            style: GoogleFonts.poppins(
                                              fontSize: 18,
                                            ),
                                          ),

                                          SizedBox(height: 10),

                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(
                                                snapshot
                                                    .data!
                                                    .articles![index]
                                                    .source!
                                                    .id
                                                    .toString(),
                                              ),
                                              Text(format.format(dateTime)),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    );
                  }
                },
              ),
            ),
          ),
          SizedBox(height: 10),
          general.getGeneralNews(
            selectedCat: 'general',
            height: height,
            width: width,
          ),
        ],
      ),
    );
  }
}
