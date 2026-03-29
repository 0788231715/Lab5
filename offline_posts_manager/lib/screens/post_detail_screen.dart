import 'package:flutter/material.dart';
import '../models/post.dart';

class PostDetailScreen extends StatelessWidget {
  final Post post;

  const PostDetailScreen({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Post Details')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Card(
          elevation: 2,
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: ListView(
              children: [
                const Icon(
                  Icons.description_outlined,
                  size: 60,
                  color: Colors.indigo,
                ),
                const SizedBox(height: 16),
                Text(
                  post.title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 18),
                const Divider(),
                ListTile(
                  leading: const Icon(Icons.person),
                  title: const Text('Author'),
                  subtitle: Text(post.author),
                ),
                ListTile(
                  leading: const Icon(Icons.access_time),
                  title: const Text('Created At'),
                  subtitle: Text(post.createdAt),
                ),
                const Divider(),
                const SizedBox(height: 10),
                const Text(
                  'Content',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                Text(
                  post.content,
                  style: const TextStyle(fontSize: 16, height: 1.6),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
