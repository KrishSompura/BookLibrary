import 'package:flutter/material.dart';

class PrivacypolicyPage extends StatefulWidget {
  const PrivacypolicyPage({super.key});

  @override
  State<PrivacypolicyPage> createState() => PrivacypolicyPageState();
}

class PrivacypolicyPageState extends State<PrivacypolicyPage> {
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
            "Privacy & Policy",
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          elevation: 20,
        ),


      body: SingleChildScrollView(
      child: SizedBox(
      height: 2000, // Adjust height if more content is added
      child: Stack(
        children: [

        Positioned(
        top:0,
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
          //
          // Positioned(
          //   top: 30,
          //   right: 400,
          //   left: 10,
          //   bottom: 2080,
          //   child: Icon(Icons.arrow_back_ios_new_sharp, size: 30,color: Colors.black,),
          // ),

          Positioned(
            top: 30,
            right: 0,
            left: 20,
            bottom: 690,
            child: RichText(
              text: TextSpan(
                text: 'Privacy & Policy ',
                style: TextStyle(fontSize: 36, fontWeight: FontWeight.w600, color: Colors.black),
              ),
            ),
          ),
          Divider(thickness: 5,height: 150,endIndent: 100,indent: 20,color: Colors.black,),

          Positioned(
            top: 130,
            right: 0,
            left: 10,
            bottom: 690,
            child: RichText(
              text: TextSpan(
                text: 'Introduction\n',
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.w600, color: Colors.black),
                children: [
                  TextSpan(
                    text: 'At Torn Pages, your privacy is important to us. '
                        'This Privacy Policy explains how we collect, use, '
                        'and protect your information when you use our eBook app.',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w300, color: Color(0xFF1F3441)),
                  )
                ],
              ),
            ),
          ),

          Positioned(
            top: 250,
            right: 0,
            left: 10,
            bottom: 690,
            child: RichText(
              text: TextSpan(
                text: '1.Information We Collect\n',
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.w600, color: Colors.black),
                children: [
                  TextSpan(
                    text: 'Personal Information: When you sign up or use the app, '
                        'we collect details like your name & email address.\n\n',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w300, color: Color(0xFF1F3441)),
                  ),

                  TextSpan(
                    text: 'Usage Data: We track how you use the app '
                        '(e.g., books you read, time spent reading, device details)\n\n',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w300, color: Color(0xFF1F3441)),
                  ),


                  TextSpan(
                    text: 'Cookies: We use cookies to improve your experience and personalize content.',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w300, color: Color(0xFF1F3441)),
                  )
                ],

              ),
            ),
          ),

          Positioned(
            top: 470,
            right: 0,
            left: 10,
            bottom: 690,
            child: RichText(
              text: TextSpan(
                text: '2.How We Use Your Information\n',
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.w600, color: Colors.black),
                children: [
                  TextSpan(
                    text: "- To provide and improve the app's features\n",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w300, color: Color(0xFF1F3441)),
                  ),
                  TextSpan(
                    text: "- To send you updates, offers, and notifications\n",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w300, color: Color(0xFF1F3441)),
                  ),
                  TextSpan(
                    text: "- To analyze app usage and enhance your experience",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w300, color: Color(0xFF1F3441)),
                  )
                ],
              ),
            ),
          ),

      Positioned(
        top: 580,
        right: 0,
        left: 10,
        bottom: 690,
        child: RichText(
          text: TextSpan(
              text: '3.Sharing Your Information \n',
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.w600, color: Colors.black),
              children: [
                TextSpan(
                  text: 'We do not sell your data. We may share your information with trusted service providers',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w300, color: Color(0xFF1F3441)),
                ),

                TextSpan(
                  text: '(e.g., payment processors) or if required by law.',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w300, color: Color(0xFF1F3441)),
                ),
        ],
      )
        )
      ),

          Positioned(
              top: 680,
              right: 0,
              left: 10,
              bottom: 690,
              child: RichText(
                  text: TextSpan(
                    text: '4.Data Security\n',
                    style: TextStyle(fontSize: 26, fontWeight: FontWeight.w600, color: Colors.black),
                    children: [
                      TextSpan(
                        text: 'We use industry-standard measures to protect your data '
                            'but cannot guarantee 100% security due to the nature of online data transmission.\n\n',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w300, color: Color(0xFF1F3441)),
                      ),

                      TextSpan(
                        text: 'The text is presented on a beige background with a subtle texture, resembling aged paper. The title '
                            '"Privacy & Policy" is displayed at the top, followed by the introduction and the four '
                            'sections outlined above.',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w300, color: Color(0xFF1F3441)),
                      ),
                    ],
                  )
              )
          )

        ]
      ),
      ),
      ),
    );
  }
}
