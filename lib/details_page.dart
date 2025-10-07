import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DetailPage extends StatefulWidget {
  const DetailPage({super.key});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  String title = '';
  String author = '';
  String imagePath = '';
  String description = '';

  @override
  void initState() {
    super.initState();
    _loadBookDetails();
  }

  Future<void> _loadBookDetails() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      title = prefs.getString('book_title') ?? 'Unknown Title';
      author = prefs.getString('book_author') ?? 'Unknown Author';
      imagePath = prefs.getString('book_image') ?? '';
      description = prefs.getString('book_description') ?? 'No description available.';//  Load description
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
        // backgroundColor: Colors.brown.shade900,
        appBar: AppBar(
          automaticallyImplyLeading: false,
          leading: InkWell(onTap: ()=> Navigator.pop(context),child: Icon(CupertinoIcons.back,color: Colors.white,size: 35,)),
          title: Text("Book Details", style: TextStyle(color: Colors.white)),
          // actions: [
          //   IconButton(
          //     icon: Icon(Icons.favorite_border_rounded, color: Colors.white),
          //     onPressed: () {
          //       // You can add favorite functionality here
          //     },
          //   ),
          // ],
          backgroundColor: Colors.blueGrey.shade900,
        ),
        body:Stack(
          children: [
        // Background image
        Positioned.fill(
        child: Image.asset(
          'assets/images/stakeimg1.jpg',
          fit: BoxFit.cover,
        ),
    ),

        Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(15),
                    child: imagePath.isNotEmpty
                        ? Image.asset(
                      imagePath,
                      height: 250,
                      width: 180,
                      fit: BoxFit.cover,
                    )
                        : Icon(Icons.book, size: 150, color: Colors.black),
                  ),
                ),
                SizedBox(height: 20),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  "By $author",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                    color: Colors.black,
                  ),
                ),
                SizedBox(height: 20),
                Divider(color: Colors.brown,thickness: 3,),
                SizedBox(height: 20),
                Text(
                  description, // Show description from SharedPreferences
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
            ),
    //   floatingActionButton: FloatingActionButton.extended(
    //     onPressed: () {
    //
    // },
    // icon: Icon(Icons.read_more,size: 38,),
    // label: Text('Read',style: TextStyle(fontSize: 24,fontWeight: FontWeight.w900,),),
    // backgroundColor: Colors.blue,
    // foregroundColor: Colors.white,
    // elevation: 2.0,
    // highlightElevation: 5.0,
    //     )
    ]
        )
    );
    }
}




