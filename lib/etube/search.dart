import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:school_mentor/ServerUser.dart';
import 'package:school_mentor/etube/etube-main.dart';
import 'package:school_mentor/etube/video_player.dart';

class SearchScreen extends StatefulWidget {
  final  userToken;
  final  userId;
  final String baseUrl;

  SearchScreen({
    required this.userToken,
    required this.userId,
    required this.baseUrl,
  });

  @override
  _SearchScreenState createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final List<String> categories = [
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
    'Travel',
  ];

  List<String> recentSearches = [];

  void _addRecentSearch(String search) {
    setState(() {
      if (recentSearches.contains(search)) {
        recentSearches.remove(search);
      }
      recentSearches.insert(0, search);
      if (recentSearches.length > 5) {
        recentSearches = recentSearches.sublist(0, 5);
      }
    });
  }

  void _removeRecentSearch(String search) {
    setState(() {
      recentSearches.remove(search);
    });
  }

  void _goToCategorySearch(String category) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CategorySearchScreen(
          category: category,
          userToken: widget.userToken,
          userId: widget.userId,
          baseUrl: widget.baseUrl,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Search Categories'),
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Search Categories',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 16),
            Wrap(
              spacing: 8.0,
              runSpacing: 8.0,
              children: categories.map((category) {
                return ChoiceChip(
                  label: Text(category),
                  selected: false,
                  onSelected: (selected) {
                    _addRecentSearch(category);
                    _goToCategorySearch(category);
                  },
                );
              }).toList(),
            ),
            SizedBox(height: 32),
            Text(
              'Recent Searches',
              style: TextStyle(
                fontSize: 18,
                color: Colors.grey,
              ),
            ),
            SizedBox(height: 16),
            if (recentSearches.isNotEmpty)
              Column(
                children: recentSearches.map((search) {
                  return ListTile(
                    title: Text(search),
                    trailing: IconButton(
                      icon: Icon(Icons.close),
                      onPressed: () {
                        _removeRecentSearch(search);
                      },
                    ),
                  );
                }).toList(),
              ),
          ],
        ),
      ),
    );
  }
}

class CategorySearchScreen extends StatefulWidget {
  final String category;
  final  userToken;
  final  userId;
  final String baseUrl;

  CategorySearchScreen({
    required this.category,
    required this.userToken,
    required this.userId,
    required this.baseUrl,
  });

  @override
  _CategorySearchScreenState createState() => _CategorySearchScreenState();
}

class _CategorySearchScreenState extends State<CategorySearchScreen> {
  List<Map<String, dynamic>> videos = [];
  String searchQuery = '';
  bool isLoading = false;
  String errorMessage = '';

  @override
  void initState() {
    super.initState();
    fetchVideos();
  }

  void fetchVideos() async {
    setState(() {
      isLoading = true;
      errorMessage = '';
    });

    final Uri apiUrl = Uri.parse(
      '${widget.baseUrl}/etube/${widget.userId}/content/foryou/?category=${widget.category}',
    );

    try {
      final response = await http.get(
        apiUrl,
        headers: {
          'Authorization': 'Bearer ${ServerUser().userToken}',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        setState(() {
          videos = List<Map<String, dynamic>>.from(data['results'] ?? []);
          isLoading = false;
        });
      } else {
        setState(() {
          errorMessage = 'Failed to load videos: ${response.statusCode}';
          isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        errorMessage = 'Error fetching videos: $e';
        isLoading = false;
      });
    }
  }

  List<Map<String, dynamic>> _filterVideos() {
    if (searchQuery.isEmpty) {
      return videos;
    }
    return videos
        .where((video) => video['title']!.toLowerCase().contains(searchQuery.toLowerCase()))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    List<Map<String, dynamic>> filteredVideos = _filterVideos();

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.category),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              onChanged: (query) {
                setState(() {
                  searchQuery = query;
                });
              },
              decoration: InputDecoration(
                hintText: 'Search',
                filled: true,
                fillColor: Colors.grey[200],
                contentPadding: EdgeInsets.symmetric(vertical: 0, horizontal: 16),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide.none,
                ),
                prefixIcon: Icon(Icons.search, color: Colors.grey),
              ),
            ),
          ),
          Expanded(
            child: isLoading
                ? Center(child: CircularProgressIndicator())
                : errorMessage.isNotEmpty
                    ? Center(child: Text(errorMessage))
                    : filteredVideos.isEmpty
                        ? Center(child: Text('No videos available.'))
                        : ListView.builder(
                            itemCount: filteredVideos.length,
                            itemBuilder: (context, index) {
                              final video = filteredVideos[index];
                              return ListTile(
                                leading: Image.network(
                                  video['thumbnail'] ?? '',
                                  width: 100,
                                  height: 100,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) =>
                                      const Icon(Icons.broken_image),
                                ),
                                title: Text(video['title'] ?? 'No title'),
                                subtitle: Text(video['description'] ?? 'No description'),
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => VideoPlayerPage(
                                        video: Video.fromJson(video),
                                        userToken: widget.userToken,
                                        userId: widget.userId,
                                        baseUrl: widget.baseUrl,
                                      ),
                                    ),
                                  );
                                },
                              );
                            },
                          ),
          ),
        ],
      ),
    );
  }
}
