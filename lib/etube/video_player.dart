import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:school_mentor/ServerUser.dart';
import 'package:school_mentor/etube/etube-main.dart';
import 'package:video_player/video_player.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'dart:io';

class VideoPlayerPage extends StatefulWidget {
  final Video video;
  final userToken;
  final userId;
  final String baseUrl;

  VideoPlayerPage({
    required this.video,
    required this.userToken,
    required this.userId,
    required this.baseUrl,
  });

  @override
  _VideoPlayerPageState createState() => _VideoPlayerPageState();
}

class _VideoPlayerPageState extends State<VideoPlayerPage> {
  late VideoPlayerController _controller;
  List<Map<String, dynamic>> comments = [];
  TextEditingController _commentController = TextEditingController();
  int likesCount = 0;
  bool isLiked = false;
  int commentsCount = 0;
  int viewsCount = 0;
  List<Video> nextVideos = [];
  bool _showComments = false;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.network(widget.video.videoUrl)
      ..initialize().then((_) {
        setState(() {});
        incrementViewCount();
      });
    fetchVideoDetails();
    fetchNextVideos();
  }

  @override
  void dispose() {
    _controller.dispose();
    _commentController.dispose();
    super.dispose();
  }

  void fetchVideoDetails() async {
    final Uri videoUrl = Uri.parse(
        '${widget.baseUrl}/etube/${widget.userId}/content/${widget.video.id}/');
    try {
      final response = await http.get(
        videoUrl,
        headers: {
          'Authorization': 'Bearer ${ServerUser().userToken}',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        setState(() {
          likesCount = data['total_likes'] ?? 0;
          isLiked = data['user_liked'] ?? false;
          commentsCount = data['total_comments'] ?? 0;
          viewsCount = data['total_views'] ?? 0;
        });
        fetchComments();
      }
    } catch (e) {
      print('Error fetching video details: $e');
    }
  }

  void fetchComments() async {
    final Uri commentsUrl = Uri.parse(
        '${widget.baseUrl}/etube/${widget.userId}/content/${widget.video.id}/comment/');
    try {
      final response = await http.get(
        commentsUrl,
        headers: {
          'Authorization': 'Bearer ${ServerUser().userToken}',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        setState(() {
          comments = List<Map<String, dynamic>>.from(data['results'] ?? []);
        });
      }
    } catch (e) {
      print('Error fetching comments: $e');
    }
  }

  void addComment(String comment) async {
    if (comment.isEmpty) return;

    final Uri addCommentUrl = Uri.parse(
        '${widget.baseUrl}/etube/${widget.userId}/content/${widget.video.id}/comment/');
    try {
      final response = await http.post(
        addCommentUrl,
        headers: {
          'Authorization': 'Bearer ${ServerUser().userToken}',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({'text': comment}),
      );

      if (response.statusCode == 201 || response.statusCode == 200) {
        _commentController.clear();
        fetchComments();
        setState(() {
          commentsCount++;
        });
      }
    } catch (e) {
      print('Error adding comment: $e');
    }
  }

  void toggleLike() async {
    final Uri likeUrl = Uri.parse(
        '${widget.baseUrl}/etube/${widget.userId}/content/${widget.video.id}/like/');
    try {
      final response = isLiked
          ? await http.delete(
              likeUrl,
              headers: {
                'Authorization': 'Bearer ${ServerUser().userToken}',
                'Content-Type': 'application/json',
              },
            )
          : await http.post(
              likeUrl,
              headers: {
                'Authorization': 'Bearer ${ServerUser().userToken}',
                'Content-Type': 'application/json',
              },
            );

      if (response.statusCode == 200 || response.statusCode == 201) {
        setState(() {
          isLiked = !isLiked;
          likesCount += isLiked ? 1 : -1;
        });
      } else {
        print('Failed to toggle like: ${response.body}');
      }
    } catch (e) {
      print('Error toggling like: $e');
    }
  }

  void incrementViewCount() async {
    final Uri viewUrl = Uri.parse(
        '${widget.baseUrl}/etube/${widget.userId}/content/${widget.video.id}/view/');
    try {
      final response = await http.post(
        viewUrl,
        headers: {
          'Authorization': 'Bearer ${ServerUser().userToken}',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 201 || response.statusCode == 200) {
        setState(() {
          viewsCount++;
        });
      } else {
        print('Failed to increment view count: ${response.body}');
      }
    } catch (e) {
      print('Error incrementing view count: $e');
    }
  }

  void fetchNextVideos() async {
    final Uri apiUrl =
        Uri.parse('${widget.baseUrl}/etube/${widget.userId}/content/foryou/');
    try {
      final response = await http.get(
        apiUrl,
        headers: {
          'Authorization': 'Bearer ${ServerUser().userToken}',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        List jsonResponse = json.decode(response.body)['results'];
        setState(() {
          nextVideos = jsonResponse
              .map((video) => Video.fromJson(video))
              .take(6)
              .toList();
        });
      }
    } catch (e) {
      print('Error fetching next videos: $e');
    }
  }

  void shareVideo() {
    Clipboard.setData(ClipboardData(text: widget.video.videoUrl)).then((_) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Video URL copied to clipboard!')),
      );
    });
  }

  Future<void> downloadVideo() async {
    try {
      final status = await Permission.storage.request();
      if (status.isGranted) {
        final response = await http.get(Uri.parse(widget.video.videoUrl));
        final directory = await getExternalStorageDirectory();
        final filePath = '${directory!.path}/${widget.video.title}.mp4';

        final file = File(filePath);
        await file.writeAsBytes(response.bodyBytes);

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Video downloaded to $filePath')),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content:
                  Text('Storage permission is required to download video')),
        );
      }
    } catch (e) {
      print('Error downloading video: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error downloading video')),
      );
    }
  }

  Widget _buildVideoPlayer() {
    return Stack(
      alignment: Alignment.topLeft,
      children: [
        AspectRatio(
          aspectRatio: _controller.value.aspectRatio,
          child: VideoPlayer(_controller),
        ),
        Positioned(
          top: 16,
          left: 16,
          child: GestureDetector(
            onTap: () {
              Navigator.pop(context);
            },
            child: Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.5),
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.arrow_back, color: Colors.white),
            ),
          ),
        ),
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: _buildVideoControls(),
        ),
        Positioned(
          bottom: 24,
          left: 0,
          right: 0,
          child: VideoProgressIndicator(
            _controller,
            allowScrubbing: true,
            colors: VideoProgressColors(
              playedColor: Colors.blue,
              bufferedColor: Colors.grey,
              backgroundColor: Colors.white,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildVideoControls() {
    return Container(
      color: Colors.black.withOpacity(0.5),
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _buildControlButton(Icons.replay_10, () {
            _controller.seekTo(
              _controller.value.position - Duration(seconds: 10),
            );
          }),
          _buildControlButton(
            _controller.value.isPlaying ? Icons.pause : Icons.play_arrow,
            () {
              setState(() {
                _controller.value.isPlaying
                    ? _controller.pause()
                    : _controller.play();
              });
            },
            isPlayButton: true,
          ),
          _buildControlButton(Icons.forward_10, () {
            _controller.seekTo(
              _controller.value.position + Duration(seconds: 10),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildControlButton(IconData icon, VoidCallback onPressed,
      {bool isPlayButton = false}) {
    return IconButton(
      icon: Icon(icon, color: Colors.white, size: isPlayButton ? 36 : 24),
      onPressed: onPressed,
    );
  }

  Widget _buildActionButtons() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        GestureDetector(
          onTap: toggleLike,
          child: _buildActionIcon(
              'images/like.png', likesCount.toString(), isLiked),
        ),
        GestureDetector(
          onTap: () {
            setState(() {
              _showComments = !_showComments;
            });
          },
          child: _buildActionIcon(
              'images/messagedull.png', commentsCount.toString()),
        ),
        GestureDetector(
          onTap: shareVideo,
          child: _buildActionIcon('images/share.png', 'Share'),
        ),
        GestureDetector(
          onTap: downloadVideo,
          child: _buildActionIcon('images/download.png', 'Download'),
        ),
      ],
    );
  }

  Widget _buildActionIcon(String iconPath, String label,
      [bool isActive = false]) {
    return Column(
      children: [
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 10,
                offset: Offset(0, 4),
              ),
            ],
          ),
          padding: const EdgeInsets.all(8),
          child: Column(
            children: [
              Image.asset(
                iconPath,
                width: 24,
                height: 24,
                color: isActive ? Colors.blue : Colors.grey,
              ),
              SizedBox(height: 4),
              Text(label, style: TextStyle(color: Colors.black, fontSize: 12)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCommentsSection() {
    return AnimatedContainer(
      duration: Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      height: _showComments ? 340 : 0,
      child: ClipRRect(
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: Colors.grey[300]!, width: 2),
            borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
          ),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  'Comments',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: comments.length,
                  itemBuilder: (context, index) {
                    final comment = comments[index];
                    return Padding(
                      padding: const EdgeInsets.symmetric(
                          vertical: 8.0, horizontal: 16.0),
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.grey[100],
                          borderRadius: BorderRadius.circular(12),
                          border:
                              Border.all(color: Colors.grey.withOpacity(0.5)),
                        ),
                        padding: EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                CircleAvatar(
                                  backgroundImage: NetworkImage(
                                      comment['user_avatar'] ?? ''),
                                  radius: 20,
                                ),
                                SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    comment['user_name'] ?? 'User',
                                    style:
                                        TextStyle(fontWeight: FontWeight.bold),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 4),
                            Text(
                              comment['text'] ?? '',
                              style: TextStyle(fontSize: 14),
                            ),
                            SizedBox(height: 4),
                            Text(
                              comment['created_at'] != null
                                  ? formatDate(comment['created_at'])
                                  : 'Unknown date',
                              style:
                                  TextStyle(color: Colors.grey, fontSize: 12),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _commentController,
                        decoration: InputDecoration(
                          hintText: 'Comment this post...',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20),
                            borderSide: BorderSide.none,
                          ),
                          filled: true,
                          fillColor: Colors.grey[200],
                        ),
                      ),
                    ),
                    IconButton(
                      icon: Icon(Icons.send, color: Colors.blue),
                      onPressed: () {
                        addComment(_commentController.text);
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String formatDate(String dateString) {
    DateTime dateTime = DateTime.parse(dateString);
    return "${dateTime.month}/${dateTime.day}/${dateTime.year}";
  }

  Widget _buildNextVideosList() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Next Videos',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        ListView.builder(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemCount: nextVideos.length,
          itemBuilder: (context, index) {
            final video = nextVideos[index];
            return ListTile(
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  video.thumbnailUrl,
                  width: 80,
                  height: 60,
                  fit: BoxFit.cover,
                ),
              ),
              title: Text(video.title,
                  maxLines: 2, overflow: TextOverflow.ellipsis),
              subtitle: Text(
                video.description,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(color: Colors.grey[600]),
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => VideoPlayerPage(
                      video: video,
                      userToken: ServerUser().userToken,
                      userId: widget.userId,
                      baseUrl: widget.baseUrl,
                    ),
                  ),
                );
              },
            );
          },
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: 250,
              width: double.infinity,
              child: _controller.value.isInitialized
                  ? _buildVideoPlayer()
                  : Center(child: CircularProgressIndicator()),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.video.title,
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 4),
                  Text(
                    '$viewsCount Views • ${widget.video.date}',
                    style: TextStyle(color: Colors.grey),
                  ),
                  SizedBox(height: 8),
                  Text(
                    widget.video.description,
                    style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 16),
                  _buildActionButtons(),
                  SizedBox(height: 16),
                  if (_showComments) _buildCommentsSection(),
                  SizedBox(height: 16),
                  _buildNextVideosList(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
