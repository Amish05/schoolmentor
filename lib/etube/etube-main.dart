// ignore_for_file: file_names

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:school_mentor/ServerUser.dart';
import 'package:school_mentor/etube/search.dart';
import 'package:school_mentor/etube/video_player.dart';
import 'package:school_mentor/tutorialButton.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ETUBE extends StatefulWidget {
  final userToken;
  final userId;
  final String baseUrl;

  const ETUBE({
    Key? key,
    required this.userToken,
    required this.userId,
    required this.baseUrl,
  }) : super(key: key);

  @override
  _ETUBEState createState() => _ETUBEState();
}

class _ETUBEState extends State<ETUBE> {
  final List<String> categories = [
    'For You',
    'Science And Technology',
    'Sports',
    'Events',
    'Gaming',
    'Comedy',
    'Entertainment',
    'News',
    'Education',
    'Animation',
    'Music',
    'Travel'
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: categories.length,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          title: Row(
            children: [
              const Text(
                'E Tube',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => SearchScreen(
                          userToken: widget.userToken,
                          userId: widget.userId,
                          baseUrl: widget.baseUrl,
                        ),
                      ),
                    );
                  },
                  child: TextField(
                    enabled: false,
                    decoration: InputDecoration(
                      hintText: 'Search',
                      filled: true,
                      fillColor: Colors.grey[200],
                      contentPadding: const EdgeInsets.symmetric(
                          vertical: 0, horizontal: 16),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide.none,
                      ),
                      prefixIcon: const Icon(Icons.search, color: Colors.grey),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const TutorialButton(),
              TabBar(
                indicatorColor: Colors.blue,
                labelColor: Colors.blue,
                unselectedLabelColor: Colors.grey,
                isScrollable: true,
                tabs:
                    categories.map((category) => Tab(text: category)).toList(),
              ),
              Expanded(
                child: TabBarView(
                  children: categories.map((category) {
                    return _buildVideoListView(category);
                  }).toList(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildVideoListView(String category) {
    return FutureBuilder<List<Video>>(
      future: fetchVideos(category),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return const Center(child: Text('No videos available.'));
        }

        final videos = snapshot.data!;
        return ListView.builder(
          itemCount: videos.length,
          itemBuilder: (context, index) {
            final video = videos[index];
            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => VideoPlayerPage(
                      video: video,
                      userToken: widget.userToken,
                      userId: widget.userId,
                      baseUrl: widget.baseUrl,
                    ),
                  ),
                );
              },
              child: VideoCard(video: video),
            );
          },
        );
      },
    );
  }

  Future<List<Video>> fetchVideos(String category) async {
    final Uri apiUrl = category == 'For You'
        ? Uri.parse(
            '${widget.baseUrl}/etube/${widget.userId}/content/foryou/?channel=')
        : Uri.parse(
            '${widget.baseUrl}/etube/${widget.userId}/content/foryou/?category=$category');

    try {
      final response = await http.get(
        apiUrl,
        headers: {
          'Authorization': 'Bearer ${ServerUser().userToken}',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        List jsonResponse = json.decode(response.body)['results'] ?? [];
        return jsonResponse.map((video) => Video.fromJson(video)).toList();
      } else {
        throw Exception('Failed to load videos: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }
}

class Video {
  final int id;
  final String title;
  final String description;
  final String thumbnailUrl;
  final String videoUrl;
  int totalComments;
  int totalLikes;
  int totalViews;
  final String date;
  final String creatorAvatar;
  final List<String> commenters;

  Video({
    required this.id,
    required this.title,
    required this.description,
    required this.thumbnailUrl,
    required this.videoUrl,
    required this.totalComments,
    required this.totalLikes,
    required this.totalViews,
    required this.date,
    required this.creatorAvatar,
    required this.commenters,
  });

  factory Video.fromJson(Map<String, dynamic> json) {
    return Video(
      id: json['id'] ?? 0,
      title: json['title'] ?? 'No title',
      description: json['description'] ?? 'No description',
      thumbnailUrl: json['thumbnail'] ?? '',
      videoUrl: json['video'] ?? '',
      totalComments: json['total_comments'] ?? 0,
      totalLikes: json['total_likes'] ?? 0,
      totalViews: json['total_views'] ?? 0,
      date: json['date'] ?? '',
      creatorAvatar: json['creator_avatar'] ?? '',
      commenters: List<String>.from(json['commenters'] ?? []),
    );
  }
}

class VideoCard extends StatelessWidget {
  final Video video;
  VideoCard({required this.video});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      elevation: 5,
      margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  backgroundImage: NetworkImage(video.creatorAvatar),
                  radius: 20,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        video.title,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        video.description,
                        style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  DynamicNetworkImage(imageUrl: video.thumbnailUrl),
                  Image.asset(
                    'images/Play.png',
                    width: 48,
                    height: 48,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Text('Comments: ${video.totalComments}'),
                const SizedBox(width: 8),
                Expanded(
                  child: Row(
                    children: video.commenters.take(5).map((commenter) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 2.0),
                        child: CircleAvatar(
                          backgroundImage: NetworkImage(commenter),
                          radius: 12,
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class DynamicNetworkImage extends StatelessWidget {
  final String imageUrl;

  const DynamicNetworkImage({required this.imageUrl, Key? key})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Check if the URL ends with .svg (case-insensitive)
    bool isSvg = imageUrl.toLowerCase().endsWith(".svg");

    return isSvg
        ? SvgPicture.network(
            imageUrl,
            width: double.infinity,
            height: 180,
            fit: BoxFit.cover,
            placeholderBuilder: (context) => CircularProgressIndicator(),
            // errorBuilder: (context, error, stackTrace) =>
            //     Icon(Icons.error, color: Colors.red), // Error icon if loading fails
          )
        : Image.network(
            imageUrl,
            width: double.infinity,
            height: 180,
            fit: BoxFit.cover,
            loadingBuilder: (context, child, loadingProgress) {
              if (loadingProgress == null) return child;
              return Center(child: CircularProgressIndicator());
            },
            errorBuilder: (context, error, stackTrace) =>
                Icon(Icons.broken_image, size: 180),
          );
  }
}
