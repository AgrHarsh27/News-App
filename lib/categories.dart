import 'package:flutter/material.dart';

import 'package:google_fonts/google_fonts.dart';
import 'package:newsapp/api_callers/category_news.dart';
import 'package:newsapp/generalcategory.dart';

class Categories extends StatefulWidget {
  const Categories({super.key});

  @override
  State<Categories> createState() => _CategoriesState();
}

class _CategoriesState extends State<Categories> {
  General general = General();
  CategoryNews apiCall = CategoryNews();
  String selectedCat = 'General';
  final cat = [
    'General',
    'Business',
    'Sports',
    'Entertainment',
    'Health',
    'Science',
    'Technology',
  ];
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
          Container(
            padding: EdgeInsets.all(8),
            height: height * 0.06,
            width: width,
            color: Colors.white,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: cat.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.all(5.0),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 99, 97, 97),
                      foregroundColor: Colors.white,
                    ),
                    onPressed: () {
                      setState(() {
                        selectedCat = cat[index];
                      });
                    },
                    child: Text(
                      cat[index],
                      style: GoogleFonts.poppins(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          general.getGeneralNews(
            selectedCat: selectedCat,
            height: height,
            width: width,
          ),
        ],
      ),
    );
  }
}
