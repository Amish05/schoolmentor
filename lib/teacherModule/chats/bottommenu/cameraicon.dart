import 'dart:io';

import 'package:flutter/material.dart';
import 'package:camera/camera.dart';

class CameraScreen extends StatefulWidget {
  const CameraScreen({super.key});

  @override
  _CameraScreenState createState() => _CameraScreenState();
}

class _CameraScreenState extends State<CameraScreen> {
  late CameraController _cameraController;
  late Future<void> _initializeControllerFuture;

  @override
  void initState() {
    super.initState();
    // Initialize the camera controller future with an empty future
    _initializeControllerFuture = Future(() {});

    // Initialize the camera controller
    _initializeCamera();
  }

  Future<void> _initializeCamera() async {
    try {
      // Obtain a list of the available cameras on the device
      final cameras = await availableCameras();

      if (cameras.isEmpty) {
        // Handle the case when no camera is available
        return;
      }

      // Initialize the first camera from the list
      _cameraController = CameraController(
        cameras[0],
        ResolutionPreset.medium,
      );

      // Initialize the controller asynchronously
      _initializeControllerFuture = _cameraController.initialize();
    } catch (e) {
      // Handle camera initialization error
      print('Error initializing camera: $e');
    }
  }

  @override
  void dispose() {
    // Dispose of the controller when the widget is disposed
    _cameraController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Camera'),
      ),
      body: FutureBuilder<void>(
        future: _initializeControllerFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.done) {
            // If the Future is complete, display the camera preview
            return CameraPreview(_cameraController);
          } else if (snapshot.hasError) {
            // If an error occurs, display a message
            return Center(child: Text('Error: ${snapshot.error}'));
          } else {
            // If the Future is not complete, display a loading indicator
            return const Center(child: CircularProgressIndicator());
          }
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.camera),
        onPressed: () async {
          try {
            // Ensure the camera is initialized before attempting to take a picture
            await _initializeControllerFuture;
            // Attempt to take a picture and get the XFile
            final XFile picture = await _cameraController.takePicture();
            // Navigate to the preview screen with the captured picture
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => PreviewScreen(picturePath: picture.path),
              ),
            );
          } catch (e) {
            // If an error occurs, print it to the console
            print('Error: $e');
          }
        },
      ),
    );
  }
}

class PreviewScreen extends StatelessWidget {
  final String picturePath;
  final Function(String)? onPictureAccepted;

  const PreviewScreen({
    Key? key,
    required this.picturePath,
    this.onPictureAccepted,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Preview'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.file(
              File(picturePath),
              width: MediaQuery.of(context).size.width * 0.8,
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () {
                    if (onPictureAccepted != null) {
                      onPictureAccepted!(picturePath);
                    }
                  },
                  child: const Text('Accept'),
                ),
                ElevatedButton(
                  onPressed: () {
                    // Navigate back to the camera screen to retake the picture
                    Navigator.pop(context);
                  },
                  child: const Text('Retake'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
