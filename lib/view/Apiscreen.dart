import 'package:flutter/material.dart';

import 'package:untitled/model/PostModel_2.dart';
import 'package:untitled/services/api_service.dart';


class Api_Screen_2 extends StatefulWidget {
  const Api_Screen_2({Key? key}) : super(key: key);

  @override
  State<Api_Screen_2> createState() => _Api_Screen_2State();
}

class _Api_Screen_2State extends State<Api_Screen_2> {
  final PostService _postService = PostService();
  Future<PostModel_2?>? _futurePosts;

  @override
  void initState() {
    super.initState();
    _futurePosts = _postService.fetchPosts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text("Disease Posts"),
          backgroundColor: Colors.teal,
        ),
        body: FutureBuilder<PostModel_2?>(
            future: _futurePosts,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }
              if (snapshot.hasError) {
                return const Center(child: Text("Something went wrong!"));
              }
              if (!snapshot.hasData || snapshot.data?.data == null) {
                return const Center(child: Text("No data available"));
              }

              final posts = snapshot.data!.data!;

              return ListView.builder(
                itemCount: posts.length,
                itemBuilder: (context, index) {
                  final post = posts[index];
                  return Card(
                    margin: const EdgeInsets.all(10),
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ListTile(
                      leading: post.image != null
                          ? ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.network(
                          post.image!,
                          width: 60,
                          height: 60,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return const Icon(Icons.broken_image, size: 40);
                          },
                        ),
                      )
                          : const Icon(Icons.image_not_supported, size: 40),
                      title: Text(
                        post.diseaseName ?? "Unknown Disease",
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text(
                        post.description ?? "No description available",
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      onTap: () {
                        // Navigate to detail screen if needed
                      },
                    ),
                  );
                },
              );
            },
            ),
        );
    }
}