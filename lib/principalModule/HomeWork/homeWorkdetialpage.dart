import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:path_provider/path_provider.dart';
import 'dart:io';
import 'package:school_mentor/ServerUser.dart';

class HomeworkDetailsPage extends StatefulWidget {
  final String homeworkId;

  const HomeworkDetailsPage({
    Key? key,
    required this.homeworkId,
  }) : super(key: key);

  @override
  _HomeworkDetailsPageState createState() => _HomeworkDetailsPageState();
}

class _HomeworkDetailsPageState extends State<HomeworkDetailsPage> {
  late Future<Map<String, dynamic>> _homeworkFuture;
  bool _isLoading = true;
  Map<String, dynamic>? _homeworkData;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _homeworkFuture = _fetchHomeworkDetails();
  }

  Future<Map<String, dynamic>> _fetchHomeworkDetails() async {
    try {
      final response = await http.get(
        Uri.parse(
            '${ServerUser().baseUrl}/api/academic/${ServerUser().userId}/homework/${widget.homeworkId}/'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer ${ServerUser().userToken}',
        },
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        setState(() {
          _homeworkData = data;
          _isLoading = false;
        });
        return data;
      } else {
        setState(() {
          _isLoading = false;
          _errorMessage =
              'Failed to load homework details: ${response.statusCode}';
        });
        throw Exception('Failed to load homework details');
      }
    } catch (e) {
      setState(() {
        _isLoading = false;
        _errorMessage = 'Error fetching data: ${e.toString()}';
      });
      throw Exception('Failed to load homework details: $e');
    }
  }

  Future<void> _downloadFile(String url, String filename) async {
    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final directory = await getExternalStorageDirectory();
        if (directory != null) {
          final filePath =
              '${directory.path.split('Android')[0]}Download/$filename';
          final file = File(filePath);
          await file.writeAsBytes(response.bodyBytes);

          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('File downloaded: $filePath')),
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Unable to access storage')),
          );
        }
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Failed to download file')),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error downloading file: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'Homework Details',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
          centerTitle: true,
          elevation: 0,
          backgroundColor: Colors.transparent,
          foregroundColor: Colors.black,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        body: _buildBody(),
      ),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    if (_errorMessage != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, color: Colors.red, size: 50),
              const SizedBox(height: 20),
              Text(
                _errorMessage!,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 16, color: Colors.red),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    _isLoading = true;
                    _errorMessage = null;
                    _homeworkFuture = _fetchHomeworkDetails();
                  });
                },
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      );
    }

    if (_homeworkData == null) {
      return const Center(
        child: Text('No homework data available'),
      );
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Subject Card
          _buildSubjectCard(),
          const SizedBox(height: 25),

          // Homework Details
          _buildDetailSection(),
          const SizedBox(height: 25),

          _buildAttachmentsSection(),
          const SizedBox(height: 25),
          _buildCreatedBySection(),
          const SizedBox(height: 25),

          // Date Section
          _buildDateSection(),
        ],
      ),
    );
  }

  Widget _buildSubjectCard() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: Colors.blue.shade100,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: Text(
                  _homeworkData!['syllabus']['name']?.substring(0, 1) ?? '?',
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _homeworkData!['syllabus']['name'] ?? 'Subject',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _homeworkData!['syllabus']['title'] ?? '',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey.shade600,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCreatedBySection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Assigned By',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            CircleAvatar(
              radius: 30,
              backgroundImage: NetworkImage(
                _homeworkData!['created_by_detail']['image'] ?? '',
              ),
              onBackgroundImageError: (exception, stackTrace) =>
                  const Icon(Icons.person, size: 30),
            ),
            const SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _homeworkData!['created_by_detail']['name'] ?? 'Unknown',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildDateSection() {
    final createdAt = DateTime.parse(_homeworkData!['created_at']);
    final updatedAt = DateTime.parse(_homeworkData!['updated_at']);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Dates',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        _buildDateItem('Assigned on',
            DateFormat('MMM dd, yyyy - hh:mm a').format(createdAt)),
        const SizedBox(height: 8),
        _buildDateItem('Last updated',
            DateFormat('MMM dd, yyyy - hh:mm a').format(updatedAt)),
      ],
    );
  }

  Widget _buildDateItem(String title, String date) {
    return Row(
      children: [
        Icon(
          Icons.calendar_today,
          size: 18,
          color: Colors.grey.shade600,
        ),
        const SizedBox(width: 8),
        Text(
          '$title: ',
          style: TextStyle(
            fontSize: 14,
            color: Colors.grey.shade600,
          ),
        ),
        Text(
          date,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildDetailSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Homework Details',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.grey.shade100,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            _homeworkData!['detail'] ?? 'No details provided',
            style: const TextStyle(
              fontSize: 16,
              height: 1.5,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAttachmentsSection() {
    if (_homeworkData!['attachemets'] == null ||
        _homeworkData!['attachemets'].isEmpty) {
      return const SizedBox();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Attachments',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        ..._homeworkData!['attachemets'].asMap().entries.map<Widget>((entry) {
          int index = entry.key + 1;
          var attachment = entry.value;
          return Card(
            child: ListTile(
              title: Text('Attachment $index'),
              trailing: IconButton(
                icon: const Icon(Icons.download,
                    color: Color.fromARGB(255, 76, 137, 175)),
                onPressed: () => _downloadFile(
                    attachment['file'], 'attachment_${attachment['id']}.png'),
              ),
            ),
          );
        }).toList(),
      ],
    );
  }
}
