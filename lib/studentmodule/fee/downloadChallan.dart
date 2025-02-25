import 'package:dio/dio.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';
import 'package:permission_handler/permission_handler.dart';
import 'package:school_mentor/ServerUser.dart';


Future<String?> downloadAndSavePDF(
    String fileName, String challanId, String userId, String User_token) async {
  Dio dio = Dio();
  String url =
      '${ServerUser().baseUrl}/api/fee/$userId/download/challan/?challan_id=$challanId';

  try {
    // Request storage permission
    if (await Permission.storage.request().isGranted) {
      // Get the directory to save the file
      Directory? externalDir = await getExternalStorageDirectory();
      String appDocPath = externalDir!.path.split('Android')[0] + 'Download/';
      String fullPath = '$appDocPath/$fileName.pdf';

      // Set up the headers with the authorization token
      Options options = Options(
        headers: {
          HttpHeaders.authorizationHeader: 'Bearer ${ServerUser().userToken}',
        },
      );

      // Ensure the directory exists
      final Directory directory = Directory(appDocPath);
      if (!await directory.exists()) {
        await directory.create(recursive: true);
      }

      // Download the file
      await dio.download(url, fullPath, options: options,
          onReceiveProgress: (received, total) {
        if (total != -1) {
        }
      });

      return fullPath; // Return the file path on success
    } else {
      print('Permission denied');
      return null;
    }
  } catch (e) {
    print(e);
    return null;
  }
}
