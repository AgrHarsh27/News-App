import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class DetailedNews extends StatefulWidget {
  final String imgUrl, title, content;
  const DetailedNews({
    super.key,
    required this.imgUrl,
    required this.title,
    required this.content,
  });

  @override
  State<DetailedNews> createState() => _DetailedNewsState();
}

class _DetailedNewsState extends State<DetailedNews> {
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;

    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
          Stack(
            children: [
              Container(
                height: height * 0.5,
                width: width,
                color: Colors.green,
                child: Image(
                  image: NetworkImage(widget.imgUrl),
                  fit: BoxFit.cover,
                ),
              ),
              Positioned(
                right: 20,
                left: 20,
                bottom: 20,
                child: ClipRRect(
                  borderRadius: BorderRadius.all(Radius.circular(15)),
                  child: Container(
                    padding: EdgeInsets.all(10),
                    height: height * 0.09,
                    width: width,
                    color: Colors.white,
                    child: Text(
                      widget.title,
                      style: GoogleFonts.poppins(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          Expanded(
            child: Container(
              padding: EdgeInsets.all(15),
              width: width,
              child: Text(
                widget.content,
                style: GoogleFonts.poppins(
                  fontSize: 20,
                  fontWeight: FontWeight.w300,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
