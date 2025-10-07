import 'package:flutter/material.dart';

class AboutUsPage extends StatelessWidget {
  const AboutUsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blueGrey.shade900,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () => Navigator.pop(context),
          ),
          title: const Text(
            "About Us",
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          elevation: 20,
        ),
        body: Stack(
          children: [
        // Background image
        Positioned.fill(
        child: Image.asset(
          'assets/images/stakeimg1.jpg', // <-- Make sure this image exists in your assets folder and is declared in pubspec.yaml
          fit: BoxFit.cover,
        ),
    ),


    SingleChildScrollView(
            scrollDirection: Axis.vertical, // 👈 Added explicit vertical scrolling
            padding: const EdgeInsets.only(top: 20.0, left: 20, right: 20,bottom: 80),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Welcome to BookVerse!",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 30),
                const Text(
                  "At BookVerse, we believe in the transformative power of books. "
                      "Our mission is to make reading accessible, enjoyable, and meaningful for everyone.\n\n"
                      "We offer curated book recommendations, insightful reviews, and a platform "
                      "to explore the minds of great authors. Whether you're a lifelong reader "
                      "or just beginning your journey, we're here to guide you.\n\n"
                      "Thank you for being a part of our community!",
                  style: TextStyle(
                    fontSize: 16,
                    height: 1.5,
                  ),
                ),
                Divider(
                  height: 60,
                  indent: 10,
                  endIndent: 10,
                  thickness: 2,
                  color: Colors.blueGrey,
                ),
                const SizedBox(height: 30),
                Row(
                  children: [
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(2),
                        child: Image.asset(
                          "assets/images/wings of hire.jpg",
                          fit: BoxFit.cover,
                          height: 250,
                        ),
                      ),
                    ),
                    const SizedBox(width: 20),
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(6),
                        child: Image.asset(
                          "assets/images/mahabharata.jpg",
                          fit: BoxFit.cover,
                          height: 250,
                        ),
                      ),
                    ),

                  ],
                ),
          const SizedBox(height: 30),
          Row(
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(2),
                  child: Image.asset(
                    "assets/images/inadian history.jpg",
                    fit: BoxFit.cover,
                    height: 280,
                  ),
                ),
              ),
    ]
    ),
                const SizedBox(height: 30),
                Row(
                  children: [
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(2),
                        child: Image.asset(
                          "assets/images/harry potter.jpg",
                          fit: BoxFit.cover,
                          height: 250,
                        ),
                      ),
                    ),
                    const SizedBox(width: 20),
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(6),
                        child: Image.asset(
                          "assets/images/bhagvat geeta.jpg",
                          fit: BoxFit.cover,
                          height: 250,
                        ),
                      ),
                    ),
                  ],

                ),
              ],
            ),
            ),
    ]
        )
        );
    }
}
