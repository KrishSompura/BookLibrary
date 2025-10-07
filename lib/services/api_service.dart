import 'dart:convert';
import 'package:http/http.dart' as http;

import 'package:untitled/model/PostModel_2.dart';


class PostService {
  static const String baseUrl = "https://pjayurveda.pythonanywhere.com/disease/";

  // Hardcoded image URLs
  static const String image1BaseUrl = "https://pjayurveda.pythonanywhere.com/image/IMG-20250623-WA0007.jpg";
  static const String image2BaseUrl = "https://pjayurveda.pythonanywhere.com/image/IMG-20250623-WA0003.jpg";
  static const String image3BaseUrl = "https://pjayurveda.pythonanywhere.com/image/IMG-20250623-WA0001.jpg";

  Future<PostModel_2?> fetchPosts() async {
    try {
      final response = await http.get(Uri.parse(baseUrl));

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonData = json.decode(response.body);

        final postModel_2 = PostModel_2.fromJson(jsonData);

        if (postModel_2.data != null && postModel_2.data!.isNotEmpty) {
          for (int i = 0; i < postModel_2.data!.length; i++) {
            if (i == 0) postModel_2.data![i].image = image1BaseUrl;
            if (i == 1) postModel_2.data![i].image = image2BaseUrl;
            if (i == 2) postModel_2.data![i].image = image3BaseUrl;
          }
        }

        return postModel_2;
      } else {
        print("❌ Error: ${response.statusCode}");
        return null;
      }
    } catch (e) {
      print("⚠ Exception: $e");
      return null;
    }
    }
}