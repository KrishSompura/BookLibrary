import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class ShareAppPage extends StatelessWidget {
  // Function to launch URLs
  Future<void> _launchUrl(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        // backgroundColor: const Color(0xFFF5E6D3), // Light beige like background
        body:Stack( // Use a Stack to layer widgets
          children: [
        // Background Image
        Positioned.fill( // Makes the image fill the entire screen
        child: Image.asset(
          'assets/images/stakeimg1.jpg', // Replace with your image path
          fit: BoxFit.cover, // Adjust the BoxFit as needed (e.g., BoxFit.fill, BoxFit.contain)
        ),
    ),

        SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 40),
                  const Text(
                    "Share This App\nWith Your Friends!",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 20),

                  // WhatsApp
                  ListTile(
                    leading: Image.asset("assets/icons/whatsapp.png", height: 100),
                    title: const Text("Whatsapp",style: TextStyle(fontSize: 30,),),
                    onTap: () {
                      _launchUrl("https://wa.me/?text=Check%20out%20this%20app!");
                    },
                  ),

                  // Facebook
                  ListTile(
                    leading: Image.asset("assets/icons/facebook.png", height: 100,),
                    title: const Text("Facebook",style: TextStyle(fontSize: 30,),),
                    onTap: () {
                      _launchUrl("https://www.facebook.com/sharer/sharer.php?u=https://example.com");
                    },
                  ),

                  // Instagram
                  ListTile(
                    leading: Image.asset("assets/icons/instagram.png", height: 100,),
                    title: const Text("Instagram",style: TextStyle(fontSize: 30,),),
                    onTap: () {
                      _launchUrl("https://www.instagram.com/");
                    },
                  ),

                  // Twitter (X)
                  ListTile(
                    leading: Image.asset("assets/icons/X.png", height: 100,),
                    title: const Text("Twitter",style: TextStyle(fontSize: 30,),),
                    onTap: () {
                      _launchUrl("https://twitter.com/intent/tweet?text=Check%20out%20this%20app!%20https://example.com");
                    },
                  ),

                  // More
                  ListTile(
                    leading: const Icon(Icons.share, size: 50),
                    title: const Text("More",style: TextStyle(fontSize: 30,),),
                    onTap: () {
                      _launchUrl("https://example.com");
                    },
                  ),

                  const Spacer(),

                  // Bottom navigation
                  //
                ],
              ),
            ),
            ),
    ]
        )
        );
    }
}


// import 'package:flutter/material.dart';
// import 'package:url_launcher/url_launcher.dart';
//
// class ShareScreenPage extends StatefulWidget {
//   const ShareScreenPage({super.key});
//
//   @override
//   State<ShareScreenPage> createState() => _ShareScreenPageState();
// }
//
// class _ShareScreenPageState extends State<ShareScreenPage> {
//
//   // Function to launch URLs
//   Future<void> _launchUrl(String url) async {
//     final Uri uri = Uri.parse(url);
//     if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
//       throw Exception('Could not launch $url');
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//
//       body:Stack(
//         children: [
//           Positioned(
//             top: 0,
//           bottom: 0,
//
//           child: ClipRRect(
//             child: Image.asset(
//               'assets/images/stakeimg1.jpg',
//               fit: BoxFit.fill,
//             ),
//           ),
//         ),
//
//
//
//           Positioned(
//               top: 30,
//               left: 30,
//               right: 1,
//               child: RichText(text: TextSpan(text: 'S',
//                 style: TextStyle(fontSize: 90,
//                     fontWeight: FontWeight.w300,
//                     color: (Color(0xff243642))),
//                 children: [
//                   TextSpan(text: 'HARE', style: TextStyle(fontSize: 30,
//                       fontWeight: FontWeight.w500,
//                       color: (Color(0xff243642)))),
//                   TextSpan(text: ' T', style: TextStyle(fontSize: 40,
//                       fontWeight: FontWeight.w500,
//                       color: (Color(0xff243642)))),
//                   TextSpan(text: 'HIS', style: TextStyle(fontSize: 30,
//                       fontWeight: FontWeight.w500,
//                       color: (Color(0xff243642)))),
//                   TextSpan(text: ' A', style: TextStyle(fontSize: 40,
//                       fontWeight: FontWeight.w500,
//                       color: (Color(0xff243642)))),
//                   TextSpan(text: 'PP\n', style: TextStyle(fontSize: 30,
//                       fontWeight: FontWeight.w500,
//                       color: (Color(0xff243642)))),
//                   TextSpan(text: 'W', style: TextStyle(fontSize: 40,
//                       fontWeight: FontWeight.w500,
//                       color: (Color(0xff243642)))),
//                   TextSpan(text: 'ITH', style: TextStyle(fontSize: 30,
//                       fontWeight: FontWeight.w500,
//                       color: (Color(0xff243642)))),
//                   TextSpan(text: ' Y', style: TextStyle(fontSize: 40,
//                       fontWeight: FontWeight.w500,
//                       color: (Color(0xff243642)))),
//                   TextSpan(text: 'OUR', style: TextStyle(fontSize: 30,
//                       fontWeight: FontWeight.w500,
//                       color: (Color(0xff243642)))),
//                   TextSpan(text: ' F', style: TextStyle(fontSize: 40,
//                       fontWeight: FontWeight.w500,
//                       color: (Color(0xff243642)))),
//                   TextSpan(text: 'RIENDS!', style: TextStyle(
//                       fontSize: 30,
//                       fontWeight: FontWeight.w500,
//                       color: (Color(0xff243642)))),
//                 ],
//               )
//               ),
//               ),
//
//
//
//
//
//           Positioned(
//                 top: 225,
//                 left: 140,
//                 right: 0,
//                 bottom: 50,
//                 child: RichText(
//                     text: TextSpan(
//                       text: 'Whatsapp \n\n\n',
//                       style: TextStyle(fontSize: 28, fontWeight: FontWeight.w500, color: Color(0xFF1F3441),letterSpacing: 4,),
//                   children: [
//                         TextSpan(
//                           text: 'Facebook\n\n\n',
//                           style: TextStyle(fontSize: 28, fontWeight: FontWeight.w500, color: Color(0xFF1F3441)),
//                         ),
//                         TextSpan(
//                           text: 'Instagram\n\n\n',
//                           style: TextStyle(fontSize: 28, fontWeight: FontWeight.w500, color: Color(0xFF1F3441)),
//                         ),
//                         TextSpan(
//                           text: 'Twitter\n\n\n',
//                           style: TextStyle(fontSize: 28, fontWeight: FontWeight.w500, color: Color(0xFF1F3441)),
//                         ),
//                         TextSpan(
//                           text: 'More\n\n\n',
//                           style: TextStyle(fontSize: 28, fontWeight: FontWeight.w500, color: Color(0xFF1F3441)),
//                         ),
//                       ],
//                     )
//                 )
//             ),
//
//
//
//           Positioned(
//               top: 208,
//               left: 20,
//               right: 290,
//               child: Container(
//                 color: Colors.transparent,
//                 child: Align(
//                   alignment: Alignment.centerLeft,
//                   child: Column(
//                     mainAxisSize: MainAxisSize.max,
//                     children: [
//                       Image.asset('assets/icons/whatsapp.png', width: 80, height: 60),
//                       Padding(
//                         padding: const EdgeInsets.only(top: 35.0),
//                         child: Image.asset('assets/icons/facebook.png', width: 80, height: 60),
//                       ),
//                       Padding(
//                         padding: const EdgeInsets.only(top: 36.0),
//                         child:  Image.asset('assets/icons/instagram.png', width: 80, height: 60),
//                       ),
//
//                       Padding(
//                         padding: const EdgeInsets.only(top: 35.0,bottom: 1),
//                         child: Image.asset('assets/icons/X.png', width: 80, height: 60),
//                       ),
//                       Padding(
//                         padding: const EdgeInsets.only(top: 40.0),
//                         child: Image.asset('assets/icons/share.png', width: 80, height: 60),
//                       ),
//
//                     ],
//                   ),
//                 ),
//               ),
//               ),
//
//       ]
//
//     ),
//
//
//     );
//
//   }
// }
