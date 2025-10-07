import 'dart:convert';
import 'dart:io';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:untitled/details_page.dart';
import 'package:untitled/epub_page.dart';


class HomePage1 extends StatefulWidget {
  const HomePage1({super.key});

  @override
  State<HomePage1> createState() => _HomePage1State();
}

class _HomePage1State extends State<HomePage1> {
  final List<String> _assetImage = [
    'assets/images/wings of hire.jpg',
    'assets/images/bhagvat geeta.jpg',
    "assets/images/harry potter.jpg",
    'assets/images/inadian history.jpg',
    'assets/images/mahabharata.jpg',
  ];


  final List<Map<String, String>> bookDetail = [
    {
      "id": "book",
      "image": 'assets/images/wings of hire.jpg',
      "title": 'The Wings Of Fire',
      "author": 'Dr APJ Abdul Kalam',
      "description": 'Wings of Fire is the autobiography of Dr. A.P.J. Abdul Kalam, former President of India and a renowned aerospace scientist. '
          'The book traces his early life, efforts, hardships, and triumphs, highlighting the inspiring journey from Rameswaram to the Rashtrapati Bhavan.'
    },
    {
      "id": "book",
      "image": 'assets/images/bhagvat geeta.jpg',
      "title": 'Bhagvat Geeta',
      "author": 'ved vyas',
      "description": 'The Bhagavad Gita, often referred to as the Gita, is a 700-verse Hindu scripture that is part of the Indian epic Mahabharata, '
          'consisting of a dialogue between Prince Arjuna and the god Krishna, who serves as his charioteer.'
    },
    {
      "id": "book",
      "image": 'assets/images/harry potter.jpg',
      "title": 'The HarryPorter ',
      "author": 'J.K.Rowling',
      "description": 'Harry Potter is a series of seven fantasy novels written by British author J. K. Rowling. '
          'The novels chronicle the lives of a young wizard, Harry Potter, and his friends Harry Potter is a series '
          'of seven fantasy novels written by British author J. K. Rowling. The novels chronicle the lives of a young wizard,'
          ' Harry Potter, and his friends...  Harry Potter is a series of seven fantasy novels written by British author J. K. Rowling. ..'
    },
    {
      "id": "book",
      "image": 'assets/images/mahabharata.jpg',
      "title": 'The MahabHart ',
      "author": 'Ved Vyasa',
      "description": 'The Mahabharata is an ancient Indian epic that narrates the story of the Kurukshetra War between two groups of royal cousins, '
          'the Pandavas and the Kauravas, and explores themes of duty, righteousness, and the complexities of human relationships.'
    },
    {
      "id": "book",
      "image": 'assets/images/inadian history.jpg',
      "title": 'A Brief History of India ',
      "author": 'Alain Danielou',
      "description": 'A Brief History of the Indian Peoples Summary William Wilson Hunter traces the rich history of India from the earliest civilizations in the Indus Valley, '
          'where cities like Harappa and Mohenjo-daro featured advanced drainage systems, to the arrival of the Aryans bringing new languages and religious ideas.'
    },
  ];


  final List<Map<String, String>> epubPath = [
    {
      'image': 'assets/images/wings of hire.jpg',
      'title': 'wings of fire',
      'author': 'Dr APJ Abdul Kalam',
  "description": 'A Brief History of the Indian Peoples Summary William Wilson Hunter traces the rich history of India from the earliest civilizations in the Indus Valley, '
  'where cities like Harappa and Mohenjo-daro featured advanced drainage systems, to the arrival of the Aryans bringing new languages and religious ideas.',
      "url": 'assets/book/call-her-liberty-sweet-historical-romance-the-kingdom-series-book-1-obooko.epub',
    },
    {
      'image': 'assets/images/bhagvat geeta.jpg',
      'title': 'Bhagvat geeta',
      'author': 'ved vyas',
    "description": 'The Bhagavad Gita, often referred to as the Gita, is a 700-verse Hindu scripture that is part of the Indian epic Mahabharata, '
    'consisting of a dialogue between Prince Arjuna and the god Krishna, who serves as his charioteer.',
      'url': 'assets/book/call-her-liberty-sweet-historical-romance-the-kingdom-series-book-1-obooko.epub',
    },
{
 'image': 'assets/images/harry potter.jpg',
   'title': 'Harry Poter',
  'author': 'J.K.Rowling',
   "description": 'Harry Potter is a series of seven fantasy novels written by British author J. K. Rowling. '
  'The novels chronicle the lives of a young wizard, Harry Potter, and his friends Harry Potter is a series '
'of seven fantasy novels written by British author J. K. Rowling. The novels chronicle the lives of a young wizard,'
' Harry Potter, and his friends...  Harry Potter is a series of seven fantasy novels written by British author J. K. Rowling. ..',
'url': 'assets/book/Four-Steps-to-Forgiveness-William-Fergus-Martin.epub',
},
    {
      'image': 'assets/images/mahabharata.jpg',
      'title': ' The Mahabharat',
      'author': 'Ved Vyasa',
      "description": 'The Mahabharata is an ancient Indian epic that narrates the story of the Kurukshetra War between two groups of royal cousins, '
          'the Pandavas and the Kauravas, and explores themes of duty, righteousness, and the complexities of human relationships.',
      'url': 'assets/book/Four-Steps-to-Forgiveness-William-Fergus-Martin.epub',
    },
    {
      'image': 'assets/images/inadian history.jpg',
      'title': ' indian history',
      'author': 'alain danielou',
      "description": 'Indian civilization is an idea, a reality, an enigma. In this riveting book, Namit Arora takes us on an unforgettable journey through 5000 years of history,'
          ' reimagining in rich detail the social and cultural moorings of Indians through the ages.',
      'url': 'assets/book/Four-Steps-to-Forgiveness-William-Fergus-Martin.epub',

    },
  ];


  Future<void> _downloadAndOpenEpub(String url) async {
    String epubPath;

    try {
      final directory = await getTemporaryDirectory();

      if (url.startsWith('http') || url.startsWith('https')) {
        // Handle online EPUB
        final response = await http.get(Uri.parse(url));
        if (response.statusCode == 200) {
          epubPath = "${directory.path}/downloaded_${DateTime.now().millisecondsSinceEpoch}.epub";
          await File(epubPath).writeAsBytes(response.bodyBytes, flush: true);
          print("Downloaded EPUB from web to: $epubPath");
        } else {
          print("Failed to download EPUB file from URL: $url");
          return;
        }
      } else {
        // Handle EPUB from assets
        final byteData = await rootBundle.load(url);
        epubPath = "${directory.path}/asset_${DateTime.now().millisecondsSinceEpoch}.epub";
        await File(epubPath).writeAsBytes(byteData.buffer.asUint8List(), flush: true);
        print("Loaded EPUB from assets to: $epubPath");
      }

      // Open EPUB reader screen
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => EpubReaderScreen(epubPath: epubPath),
        ),
      );
    } catch (e) {
      print("Error opening EPUB: $e");
    }
    }

  Set<int> heart = {};
  late String imagePath;
  late String title;



  void initState() {
    super.initState();
    _loadFavorites();
  }

  Future<void> _loadFavorites() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> cartItems = prefs.getStringList('cart') ?? [];
    setState(() {
      heart.clear();
      for (int i = 0; i < bookDetail.length; i++) {
        String bookJson = jsonEncode({
          'imagePath': bookDetail[i]['image']!,
          'name': bookDetail[i]['title']!,
          'author':bookDetail[i]['author']!,
        });
        if (cartItems.contains(bookJson)) {
          heart.add(i);
        }
      }
    });
  }

  Future<void> _toggleFavorite(BuildContext context, int index) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> cartItems = prefs.getStringList('cart') ?? [];

    String bookJson = jsonEncode({
      'imagePath': bookDetail[index]['image']!,
      'name': bookDetail[index]['title']!,
      'author':bookDetail[index]['author']!,
    });

    bool isFavorite = cartItems.contains(bookJson);
    setState(() {
      if (isFavorite) {
        cartItems.remove(bookJson);
        heart.remove(index);
      } else {
        cartItems.add(bookJson);
        heart.add(index);
      }
    });


    await prefs.setStringList('cart', cartItems);
    await _syncFavorites();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: Color(0xff243642),
        content: Text(
          isFavorite ? "Unlike Book" : "Liked Book",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w700,
            fontSize: 17,
          ),
        ),
        duration: Duration(seconds: 1),
      ),
    );
  }

  Future<void> _syncFavorites() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> cartItems = prefs.getStringList('cart') ?? [];
    await prefs.setStringList(
      'savedItems',
      cartItems,
    ); // Sync with Favorite Page
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.blueGrey.shade800,
        appBar: AppBar(
        title: const Text("Home", style: TextStyle(color: Colors.white)),
    backgroundColor: const Color(0xff243642),
        ),
        body: SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: SizedBox(
              height: 2700,
              child: Stack(
                children: [
                  Positioned(
                    top: 0,
                    right: 0,
                    left: 0,
                    bottom: 0,

                    child: ClipRRect(
                      child: Image.asset(
                        'assets/images/stakeimg1.jpg',
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                  Positioned(
                    top: 25,
                    left: 20,
                    child: RichText(
                      text: TextSpan(
                        text: 'What Are You\nReading',
                        style: TextStyle(fontSize: 40, fontWeight: FontWeight.w900),
                        children: [
                          TextSpan(
                            text: ' today!!',
                            style: TextStyle(
                              fontSize: 45,
                              fontWeight: FontWeight.w900,
                              color: Colors.blueGrey.shade700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    top: 150,
                    left: 20,
                    right: 10,
                    bottom: 2210,

                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: bookDetail.length,
                      itemBuilder: (context, index) {
                        final item = bookDetail[index];
                        return Padding(
                          padding: const EdgeInsets.all(0),
                          child: SizedBox(
                            width: 220,
                            child: Card(
                              elevation: 5,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Stack(
                                    alignment: Alignment.topRight,
                                    children: [
                                      ClipRRect(
                                        borderRadius: BorderRadius.vertical(
                                          top: Radius.circular(15),
                                        ),

                                        child: Container(
                                          decoration: BoxDecoration(
                                            image: DecorationImage(
                                              image: AssetImage(item['image']!),
                                            ),
                                          ),
                                          height: 210,
                                          width: 230,
                                          margin: EdgeInsets.only(
                                            top: 10,
                                            right: 55,
                                            bottom: 20,
                                          ),
                                        ),
                                      ),
                                      Positioned(
                                        right: 10,
                                        top: 45,
                                        child: Column(
                                          children: [
                                            IconButton(
                                              onPressed: () =>
                                                  _toggleFavorite(context, index),
                                              icon: heart.contains(index)
                                                  ? Icon(
                                                CupertinoIcons
                                                    .heart_circle_fill,
                                                color: Color(0xffB01E15),
                                                size: 35,
                                              )
                                                  : Icon(
                                                CupertinoIcons.heart_circle,
                                                size: 25,
                                                color: Theme.of(
                                                  context,
                                                ).primaryColor,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8.0,
                                      vertical: 0,
                                    ),
                                    child: Text(
                                      item['title']!,
                                      style: TextStyle(fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8.0,
                                    ),
                                    child: Text(item['author']!),
                                  ),

                                  SizedBox(height: 4),
                                  Row(
                                    mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,

                                    children: [
                                      TextButton(
                                        onPressed: () async {
                                          SharedPreferences prefs = await SharedPreferences.getInstance();
                                          await prefs.setString('book_title', item['title']!);
                                          await prefs.setString('book_author', item['author']!);
                                          await prefs.setString('book_image', item['image']!);
                                          await prefs.setString('book_description', item['description']!);


                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(builder: (context) => DetailPage()),
                                          );
                                        },
                                        child: Text(
                                          "Details",
                                          style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 20,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        ),

                                      ElevatedButton(
                                        onPressed: () async {
                                          final url = item['url'] ?? ''; // Add null safety
                                          final title = item['title']!;

                                          if (url.isEmpty) {
                                            ScaffoldMessenger.of(context).showSnackBar(
                                              SnackBar(
                                                content: Text('No EPUB file available for this book'),
                                                backgroundColor: Colors.red,
                                              ),
                                            );
                                            return;
                                          }

                                          SharedPreferences prefs = await SharedPreferences.getInstance();
                                          await prefs.setString('book_name', title);

                                          // await _downloadAndOpenEpub(url);
                                          },

                                      // ElevatedButton(
                                      //   onPressed: () async {
                                      //     final url = book ['url'] !;
                                      //     final title = book['title'] !;
                                      //     SharedPreferences prefs = await SharedPreferences.getInstance();
                                      //     await prefs.setString('book_name', title);
                                      //
                                      //     if (url.isNotEmpty) {
                                      //       await _downloadAndOpenEpub(url);
                                      //     } else {
                                      //       print("No URL found for this book.");
                                      //
                                      //     }
                                      //     },
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.blueGrey.shade600,
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.only(
                                              topLeft: Radius.circular(30),
                                              topRight: Radius.circular(0),
                                              bottomRight: Radius.circular(15),
                                              bottomLeft: Radius.circular(0),
                                            ),
                                          ),
                                        ),
                                        child: Text(
                                          'Read',
                                          style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 20,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  Positioned(
                    top: 575,
                    left: 10,
                    child: Container(
                      height: 250,
                      width: 373,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(30)),
                        color: Colors.white,
                      ),
                    ),
                  ),
                  Positioned(
                    top: 600,
                    right: 15,

                    child: Container(
                      height: 200,
                      width: 135,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        image: DecorationImage(
                          image: AssetImage('assets/images/wings of hire.jpg'),
                          fit: BoxFit.fill,
                          opacity: 1,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 600,
                    left: 33,
                    child: RichText(
                      text: TextSpan(
                        text: ' Published in 1999.\n\n',
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 17,
                          fontWeight: FontWeight.w100,
                        ),

                        children: [
                          TextSpan(
                            text: 'The Wings Of Fire \n',
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          TextSpan(
                            text: 'Dr APJ Abdul Kalam\n',
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 15,
                              fontWeight: FontWeight.w100,
                            ),
                          ),
                          TextSpan(
                            text:
                            'This book is being released \nat a time when Indias \ntechnological endeavours, \nto assert its sovereignty and \nstrengthen its security, \narequestioned by many in the \nworld.\n',
                            style: TextStyle(
                              color: Colors.black45,
                              fontSize: 15,
                              fontWeight: FontWeight.w100,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    top: 510,
                    left: 50,
                    child: RichText(
                      text: TextSpan(
                        text: 'Best Of ',
                        style: TextStyle(fontSize: 40, fontWeight: FontWeight.w900),
                        children: [
                          TextSpan(
                            text: 'The Day',
                            style: TextStyle(
                              fontSize: 40,
                              fontWeight: FontWeight.w900,
                              color: Colors.blueGrey.shade700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  Positioned(
                    top: 860,
                    left: 10,
                    right: 10,

                    child: SizedBox(
                      height: 250,
                      width: 300,
                      child: Padding(
                        padding: const EdgeInsets.all(5.0),

                        child: CarouselSlider(
                          options: CarouselOptions(
                            height: 300,
                            aspectRatio: 16 / 10,
                            viewportFraction: 0.45,
                            enableInfiniteScroll: true,
                            autoPlay: true,
                            autoPlayInterval: Duration(seconds: 3),
                            autoPlayAnimationDuration: Duration(milliseconds: 700),
                            autoPlayCurve: Curves.fastOutSlowIn,
                            enlargeCenterPage: true,
                            enlargeStrategy: CenterPageEnlargeStrategy.zoom,
                            enlargeFactor: 0.5,
                            scrollDirection: Axis.horizontal,
                          ),
                          items: _assetImage.map((arrasset) {
                            return Container(
                              margin: EdgeInsets.all(5.0),
                              child: ClipRRect(
                                borderRadius: BorderRadius.all(
                                  Radius.circular(5.0),
                                ),
                                // child: InkWell(
                                //   onTap: () {
                                //     Navigator.push(
                                //       context,
                                //       MaterialPageRoute(
                                //         builder: (context) => AboutUsPage(),
                                //       ),
                                //     );
                                //   },
                                  child: Image.asset(
                                    arrasset,
                                    fit: BoxFit.cover,
                                    width: 250,
                                  ),
                              )
                                );


                          }).toList(),
                        ),
                      ),
                    ),
                  ),

                  Positioned(
                    top: 1130,
                    left: 30,
                    child: RichText(
                      text: TextSpan(
                        text: 'More Book ',
                        style: TextStyle(fontSize: 35, fontWeight: FontWeight.bold),
                        children: [
                          TextSpan(
                            text: 'To Show',
                            style: TextStyle(
                              fontSize: 35,

                              color: Colors.blueGrey.shade700,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  Positioned(
                    top: 1200,
                    left: 10,
                    child: Container(
                      height: 250,
                      width: 373,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(30)),
                        color: Colors.white,
                      ),
                    ),
                  ),
                  Positioned(
                    top: 1225,
                    right: 15,

                    child: Container(
                      height: 200,
                      width: 135,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        image: DecorationImage(
                          image: AssetImage('assets/images/1a.jpg'),
                          fit: BoxFit.fill,
                          opacity: 1,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 1220,
                    left: 33,
                    child: RichText(
                      text: TextSpan(
                        text: ' Published in 1991.\n\n',
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 17,
                          fontWeight: FontWeight.w100,
                        ),

                        children: [
                          TextSpan(
                            text: 'Panchtantra \n',
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          TextSpan(
                            text: 'Vishnu Sharma\n',
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 15,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          TextSpan(
                            text:
                            'A captivating collection \nof 101 timeless moral stories\nfrom the ancient Indian \nclassic—the Panchatantra. ',
                            style: TextStyle(
                              color: Colors.black45,
                              fontSize: 15,
                              fontWeight: FontWeight.w300,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    top: 1500,
                    left: 10,
                    child: Container(
                      height: 250,
                      width: 373,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(30)),
                        color: Colors.white,
                      ),
                    ),
                  ),
                  Positioned(
                    top: 1525,
                    right: 15,

                    child: Container(
                      height: 200,
                      width: 135,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        image: DecorationImage(
                          image: AssetImage('assets/images/md_9789352774395.jpg'),
                          fit: BoxFit.fill,
                          opacity: 1,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 1520,
                    left: 33,
                    child: RichText(
                      text: TextSpan(
                        text: ' Published in 1984.\n\n',
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 17,
                          fontWeight: FontWeight.w100,
                        ),

                        children: [
                          TextSpan(
                            text: 'Shivaji The Great Maratha \n',
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          TextSpan(
                            text: 'Namita Gokhale\n',
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 15,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          TextSpan(
                            text:
                            'Shivaji: The Maratha – His Life\nand Times is a detailed\n biography. of Chhatrapati \nShivaji Maharaj, the founder \nof the Maratha Empire.',
                            style: TextStyle(
                              color: Colors.black45,
                              fontSize: 15,
                              fontWeight: FontWeight.w300,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    top: 1800,
                    left: 10,
                    child: Container(
                      height: 250,
                      width: 373,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(30)),
                        color: Colors.white,
                      ),
                    ),
                  ),
                  Positioned(
                    top: 1825,
                    right: 15,

                    child: Container(
                      height: 200,
                      width: 135,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        image: DecorationImage(
                          image: AssetImage('assets/images/the-old-man-and-the-sea-9781476787848_hr.jpg'),
                          fit: BoxFit.fill,
                          opacity: 1,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 1820,
                    left: 33,
                    child: RichText(
                      text: TextSpan(
                        text: ' Published in 1952.\n\n',
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 17,
                          fontWeight: FontWeight.w100,
                        ),

                        children: [
                          TextSpan(
                            text: 'The Old man And The Sea  \n',
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          TextSpan(
                            text: 'Ernest Hemingwaym\n',
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 15,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          TextSpan(
                            text:
                            'This book is being released \nat a time when Indias \ntechnological endeavours, \nto assert its sovereignty and \nstrengthen its security, \narequestioned by many in the \nworld.\n',
                            style: TextStyle(
                              color: Colors.black45,
                              fontSize: 15,
                              fontWeight: FontWeight.w300,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    top: 2100,
                    left: 10,
                    child: Container(
                      height: 250,
                      width: 373,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(30)),
                        color: Colors.white,
                      ),
                    ),
                  ),
                  Positioned(
                    top: 2125,
                    right: 15,

                    child: Container(
                      height: 200,
                      width: 135,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        image: DecorationImage(
                          image: AssetImage('assets/images/the-white-tiger-9781416562603_hr.jpg'),
                          fit: BoxFit.fill,
                          opacity: 1,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 2120,
                    left: 33,
                    child: RichText(
                      text: TextSpan(
                        text: ' Published in 2008.\n\n',
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 17,
                          fontWeight: FontWeight.w100,
                        ),

                        children: [
                          TextSpan(
                            text: 'The White Tiger \n',
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          TextSpan(
                            text: 'Aravind Adiga\n',
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 15,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          TextSpan(
                            text:
                            'The stunning Booker Prize&;\nwinning novel from the author\n of Amnesty and Selection Day\n that critics have likened,\n to Richard Wright&;s Native\nSon, The White Tiger follows a \ndarkly comic Bangalore driver',
                            style: TextStyle(
                              color: Colors.black45,
                              fontSize: 15,
                              fontWeight: FontWeight.w300,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    top: 2400,
                    left: 10,
                    child: Container(
                      height: 250,
                      width: 373,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(30)),
                        color: Colors.white,
                      ),
                    ),
                  ),
                  Positioned(
                    top: 2425,
                    right: 15,

                    child: Container(
                      height: 200,
                      width: 135,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        image: DecorationImage(
                          image: AssetImage('assets/images/x300.jpg'),
                          fit: BoxFit.fill,
                          opacity: 1,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 2420,
                    left: 33,
                    child: RichText(
                      text: TextSpan(
                        text: ' Published in 2023.\n\n',
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 17,
                          fontWeight: FontWeight.w100,
                        ),

                        children: [
                          TextSpan(
                            text: 'Beyond The End Of World \n',
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          TextSpan(
                            text: 'Amie Kaufman\n',
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 15,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          TextSpan(
                            text:
                            'Perfect for fans of Brandon \nSanderson and Laini Taylor, \nthis much-anticipated sequel \nto New York Times bestselling \nauthors Amie',
                            style: TextStyle(
                              color: Colors.black45,
                              fontSize: 15,
                              fontWeight: FontWeight.w300,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            ),
        );
    }

  EpubReaderScreen({required String epubPath}) {}


}
