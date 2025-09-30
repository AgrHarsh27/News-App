import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:newsapp/detailednews.dart';
import 'api_callers/category_news.dart';

class General {
  Widget getGeneralNews({
    required String selectedCat,
    required double height,
    required double width,
  }) {
    CategoryNews apiCall = CategoryNews();
    return Expanded(
      child: Container(
        width: width,

        child: FutureBuilder(
          future: apiCall.categorywiseNews(category: selectedCat),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(child: SpinKitCircle(size: 34, color: Colors.blue));
            } else {
              return ListView.builder(
                itemCount: snapshot.data!.articles!.length,
                itemBuilder: (context, index) {
                  double parentHeight = height * 0.3;
                  return Padding(
                    padding: EdgeInsetsGeometry.all(5),
                    child: ClipRRect(
                      borderRadius: BorderRadius.all(Radius.circular(12)),
                      child: InkWell(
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
                        child: Container(
                          padding: EdgeInsets.all(5),
                          height: parentHeight,
                          width: width,
                          color: const Color.fromARGB(255, 99, 97, 97),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.all(
                                  Radius.circular(10),
                                ),
                                child: Container(
                                  height: parentHeight * 0.9,
                                  width: width * 0.45,
                                  color: Colors.grey,
                                  child: Image(
                                    image: NetworkImage(
                                      snapshot.data!.articles![index].urlToImage
                                          .toString(),
                                    ),
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              Container(
                                padding: EdgeInsets.all(8),
                                color: Colors.white,
                                width: width * 0.5,
                                height: parentHeight * 0.9,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      snapshot.data!.articles![index].title
                                          .toString(),
                                      style: GoogleFonts.poppins(
                                        fontSize: 17,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          snapshot
                                              .data!
                                              .articles![index]
                                              .source!
                                              .id
                                              .toString(),
                                          style: GoogleFonts.poppins(
                                            fontSize: 16,
                                            color: Colors.blue,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                        Text(
                                          snapshot.data!.articles![index].author
                                              .toString(),
                                          style: GoogleFonts.poppins(
                                            fontSize: 15,
                                            fontWeight: FontWeight.w400,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              );
            }
          },
        ),
      ),
    );
  }
}
