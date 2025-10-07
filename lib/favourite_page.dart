// import 'dart:convert';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';
//
// class FavouritePage extends StatefulWidget {
//   const FavouritePage({super.key});
//
//   @override
//   State<FavouritePage> createState() => _favouritePage();
// }
//
// class _favouritePage extends State<FavouritePage> {
//   List<Map<String, dynamic>> favoriteItems = [];
//
//   @override
//   void initState() {
//     super.initState();
//     _loadFavorite();
//   }
//
//   // Load favorites
//   Future<void> _loadFavorite() async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     List<String> items = prefs.getStringList('cart') ?? [];
//
//     setState(() {
//       favoriteItems = items
//           .map((item) => Map<String, dynamic>.from(jsonDecode(item)))
//           .toList();
//     });
//   }
//
//   // remove item
//   Future<void> _removeFromFavorite(int index) async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     List<String> items = prefs.getStringList('cart') ?? [];
//
//     if (index < items.length) {
//       items.removeAt(index);
//       await prefs.setStringList('cart', items);
//       _loadFavorite(); // Refresh list
//     }
//
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         backgroundColor: const Color(0xff243642),
//         content: const Text(
//           "Removed from favorites",
//           style: TextStyle(
//             color: Colors.white,
//             fontWeight: FontWeight.w700,
//             fontSize: 17,
//           ),
//         ),
//         duration: Duration(seconds: 1),
//       ),
//     );
//   }
//
//   @override
//   void didChangeDependencies() {
//     super.didChangeDependencies();
//     _loadFavorite(); // reload
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//         body: Stack(
//             children: [
//               Positioned.fill(
//                 child: Image.asset('assets/images/stakeimg1.jpg', fit: BoxFit.cover),
//               ),
//
//               // Header Title
//               Positioned(
//                 top: 18,
//                 left: 20,
//                 child: Text(
//                   "F",
//                   style: TextStyle(
//                     color: Theme.of(context).brightness == Brightness.light
//                         ? const Color(0xff243642)
//                         : Colors.white,
//                     fontWeight: FontWeight.w700,
//                     fontSize: 80,
//                     fontFamily: 'CicleFina',
//                   ),
//                 ),
//               ),
//               Positioned(
//                 top: 60,
//                 left: 40,
//                 child: Text(
//                   'avorites',
//                   style: TextStyle(
//                     color: Theme.of(context).brightness == Brightness.light
//                         ? const Color(0xff243642)
//                         : Colors.white,
//                     fontWeight: FontWeight.w700,
//                     fontSize: 40,
//                     fontFamily: 'AlegreyaSans',
//                   ),
//                 ),
//               ),
//
//               // Favorites List
//               Positioned(
//                 top: 150,
//                 left: 0,
//                 right: 0,
//                 bottom: 0,
//                 child: favoriteItems.isEmpty
//                     ? const Center(
//                   child: Text(
//                     "No items in favorites",
//                     style: TextStyle(
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                       color: Color(0xff243642),
//                     ),
//                   ),
//                 )
//                     : Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 10),
//                   child: ListView.builder(
//                     itemCount: favoriteItems.length,
//                     itemBuilder: (context, index) {
//                       final item = favoriteItems[index];
//
//                       return Card(
//                         color: Theme.of(context).brightness == Brightness.light
//                             ? Colors.white
//                             : const Color(0xff243642),
//                         elevation: 10,
//                         margin: const EdgeInsets.symmetric(vertical: 10),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(15),
//                         ),
//                         child: ListTile(
//                           // ✅ Null-safe handling for image
//                           leading: item['image'] != null
//                               ? Image.asset(
//                             item['image'],
//                             width: 50,
//                             height: 50,
//                             errorBuilder: (context, error, stackTrace) =>
//                             const Icon(Icons.broken_image,
//                                 size: 50, color: Colors.grey),
//                           )
//                               : const Icon(Icons.image_not_supported,
//                               size: 50, color: Colors.grey),
//
//                           // ✅ Null-safe handling for title
//                           title: Text(
//                             item['title'] ?? "Untitled",
//                             style:
//                             const TextStyle(fontWeight: FontWeight.bold),
//                           ),
//
//                           // ✅ Null-safe handling for author
//                           subtitle: Text(
//                             item['author'] ?? "Unknown Author",
//                             style: const TextStyle(color: Colors.black54),
//                           ),
//
//                           trailing: IconButton(
//                             icon: const Icon(
//                               CupertinoIcons.heart_fill,
//                               color: Colors.black,
//                               size: 30,
//                             ),
//                             onPressed: () => _removeFromFavorite(index),
//                           ),
//                         ),
//                       );
//                     },
//                   ),
//                 ),
//               ),
//             ],
//             ),
//         );
//     }
// }
//
//
//
// // import 'dart:convert';
// // import 'package:flutter/cupertino.dart';
// // import 'package:flutter/material.dart';
// // import 'package:shared_preferences/shared_preferences.dart';
// //
// // class FavouritePage extends StatefulWidget {
// //   const FavouritePage({super.key});
// //
// //   @override
// //   State<FavouritePage> createState() => _favouritePage();
// // }
// //
// // class _favouritePage extends State<FavouritePage> {
// //   List<Map<String, dynamic>> favoriteItems = [];
// //
// //
// //   @override
// //   void initState() {
// //     super.initState();
// //     _loadFavorite();
// //   }
// //
// //   // Load
// //   Future<void> _loadFavorite() async {
// //     SharedPreferences prefs = await SharedPreferences.getInstance();
// //     List<String> items = prefs.getStringList('cart') ?? [];
// //
// //     setState(() {
// //       favoriteItems= items
// //           .map((item) => Map<String, dynamic>.from(jsonDecode(item)))
// //           .toList();
// //     });
// //   }
// //
// //   // remove
// //   Future<void> _removeFromFavorite(int index) async {
// //     SharedPreferences prefs = await SharedPreferences.getInstance();
// //     List<String> items = prefs.getStringList('cart') ?? [];
// //
// //     if (index < items.length) {
// //       items.removeAt(index);
// //       await prefs.setStringList('cart', items);
// //       _loadFavorite(); // Refresh list
// //     }
// //
// //     ScaffoldMessenger.of(context).showSnackBar(
// //       SnackBar(
// //         backgroundColor: Color(0xff243642),
// //         content: Text(
// //           "Removed from favorites",
// //           style: TextStyle(
// //             color: Colors.white,
// //             fontWeight: FontWeight.w700,
// //             fontSize: 17,
// //           ),
// //         ),
// //         duration: Duration(seconds: 1),
// //       ),
// //     );
// //   }
// //
// //   @override
// //   void didChangeDependencies() {
// //     super.didChangeDependencies();
// //     _loadFavorite(); //reload
// //   }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //         body: Stack(
// //             children: [
// //               Positioned.fill(
// //                 child: Image.asset('assets/images/stakeimg1.jpg', fit: BoxFit.cover),
// //               ),
// //               // Header Title
// //               Positioned(
// //                 top: 18,
// //                 left: 20,
// //                 child: Text(
// //                   "F",
// //                   style: TextStyle(
// //                     color: Theme.of(context).brightness == Brightness.light
// //                         ? Color(0xff243642)
// //                         : Colors.white,
// //                     fontWeight: FontWeight.w700,
// //                     fontSize: 80,
// //                     fontFamily: 'CicleFina',
// //                   ),
// //                 ),
// //               ),
// //               Positioned(
// //                 top: 60,
// //                 left: 40,
// //                 child: Text(
// //                   'avorites',
// //                   style: TextStyle(
// //                     color: Theme.of(context).brightness == Brightness.light
// //                         ? Color(0xff243642)
// //                         : Colors.white,
// //                     fontWeight: FontWeight.w700,
// //                     fontSize: 40,
// //                     fontFamily: 'AlegreyaSans',
// //                   ),
// //                 ),
// //               ),
// //
// //               // Favorites List
// //               Positioned(
// //                 top: 150,
// //                 left: 0,
// //                 right: 0,
// //                 bottom: 0,
// //                 child: favoriteItems.isEmpty
// //                     ? Center(
// //                   child: Text(
// //                     "No items in favorites",
// //                     style: TextStyle(
// //                       fontSize: 18,
// //                       fontWeight: FontWeight.bold,
// //                       color: Color(0xff243642),
// //                     ),
// //                   ),
// //                 )
// //                     : Padding(
// //                   padding: const EdgeInsets.symmetric(horizontal: 10),
// //                   child: ListView.builder(
// //                     itemCount: favoriteItems.length,
// //                     itemBuilder: (context, index) {
// //                       final item = favoriteItems[index];
// //                       return Card(
// //                         color:
// //                         Theme.of(context).brightness == Brightness.light
// //                             ? Colors.white
// //                             : Color(0xff243642),
// //                         elevation: 10,
// //                         margin: EdgeInsets.symmetric(vertical: 10),
// //                         shape: RoundedRectangleBorder(
// //                           borderRadius: BorderRadius.circular(15),
// //                         ),
// //                         child: ListTile(
// //                           leading: Image.asset(
// //                             item['image']!,
// //                             width: 50,
// //                             height: 50,
// //                           ),
// //                           title: Text(
// //                             item['title']!,
// //                             style: TextStyle(fontWeight: FontWeight.bold),
// //                           ),
// //                           subtitle: Text(
// //                             item['author'] ?? "Unknown Author",
// //                             style: const TextStyle(color: Colors.black54),
// //                           ),
// //
// //                           trailing: IconButton(
// //                             icon: Icon(
// //                               CupertinoIcons.heart_fill,
// //                               color: Colors.black,
// //                               size: 30,
// //
// //                             ),
// //                             onPressed: () => _removeFromFavorite(index),
// //                           ),
// //                         ),
// //                       );
// //                     },
// //                   ),
// //                 ),
// //               ),
// //             ],
// //             ),
// //         );
// //   }
// // }
