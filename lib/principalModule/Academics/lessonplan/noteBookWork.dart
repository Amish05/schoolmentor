import 'package:flutter/material.dart';
// import 'package:school_mentor/ServerUser.dart';
import 'package:school_mentor/principalModule/Academics/lessonplan/NoteBookDetialPage.dart';
import 'package:school_mentor/tutorialButton.dart';

class NoteBookWork extends StatefulWidget {
 
  final lessonPlanId;
  final syllabus_id;
  final calss_id;

  NoteBookWork({
    super.key,
    required this.lessonPlanId,
    required this.calss_id,
    required this.syllabus_id,
  });
  @override
  State<NoteBookWork> createState() => _NoteBookWorkState();
}

class _NoteBookWorkState extends State<NoteBookWork> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: const Text(
            'Note Book Work',
            style: TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w700,
                fontSize: 16,
                color: Color.fromARGB(255, 51, 51, 51)),
          ),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(children: [
            const TutorialButton(),
            const SizedBox(
              height: 10,
            ),
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Q No.',
                  style: TextStyle(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w500,
                      fontSize: 16,
                      color: Colors.black),
                ),
                Text(
                  'topic',
                  style: TextStyle(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w500,
                      fontSize: 16,
                      color: Colors.black),
                ),
                Text(
                  'dlps',
                  style: TextStyle(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w500,
                      fontSize: 16,
                      color: Colors.black),
                ),
              ],
            ),
            const SizedBox(
              height: 10,
            ),
            _buildListOFWork(
                dlps: '01',
                qno: "01",
                titel: 'Whole Number',
                onChanged: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => NoteBookDetail(
                          dlp: '01',
                          topic: 'Whole Number',
                          calss_id: widget.calss_id,
                          lessonPlanId: widget.lessonPlanId,
                          syllabus_id: widget.syllabus_id,
                          
                        ),
                      ));
                }),
            _buildListOFWork(
                dlps: '01',
                qno: "01",
                titel: 'Whole Number',
                onChanged: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => NoteBookDetail(
                          dlp: '01',
                          topic: 'Whole Number',
                          calss_id: widget.calss_id,
                          lessonPlanId: widget.lessonPlanId,
                          syllabus_id: widget.syllabus_id,
                        ),
                      ));
                }),
            _buildListOFWork(
                dlps: '01',
                qno: "01",
                titel: 'Whole Number',
                onChanged: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => NoteBookDetail(
                          dlp: '01',
                          topic: 'Whole Number',
                          calss_id: widget.calss_id,
                          lessonPlanId: widget.lessonPlanId,
                          syllabus_id: widget.syllabus_id,
                        ),
                      ));
                }),
            _buildListOFWork(
                dlps: '01',
                qno: "01",
                titel: 'Whole Number',
                onChanged: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => NoteBookDetail(
                          dlp: '01',
                          topic: 'Whole Number',
                          calss_id: widget.calss_id,
                          lessonPlanId: widget.lessonPlanId,
                          syllabus_id: widget.syllabus_id,
                        ),
                      ));
                }),
            _buildListOFWork(
                dlps: '01',
                qno: "01",
                titel: 'Whole Number',
                onChanged: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => NoteBookDetail(
                          dlp: '01',
                          topic: 'Whole Number',
                          calss_id: widget.calss_id,
                          lessonPlanId: widget.lessonPlanId,
                          syllabus_id: widget.syllabus_id,
                        ),
                      ));
                }),
          ]),
        ),
      ),
    );
  }

  Widget _buildListOFWork({
    required String titel,
    required String qno,
    required String dlps,
    required Function() onChanged,
  }) {
    return GestureDetector(
      onTap: onChanged,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(
            color: Colors.white, borderRadius: BorderRadius.circular(10)),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              padding: const EdgeInsets.all(4),
              margin: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                  color: const Color.fromRGBO(244, 245, 246, 1),
                  borderRadius: BorderRadius.circular(8)),
              child: Center(
                child: Text(
                  qno,
                  style: const TextStyle(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w500,
                      fontSize: 16,
                      color: Colors.black),
                ),
              ),
            ),
            Text(
              titel,
              style: const TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w400,
                  fontSize: 16,
                  color: Colors.black),
            ),
            Container(
              padding: const EdgeInsets.all(4),
              margin: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                  color: const Color.fromRGBO(149, 134, 251, 1),
                  borderRadius: BorderRadius.circular(8)),
              child: Center(
                child: Text(
                  dlps,
                  style: const TextStyle(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w500,
                      fontSize: 16,
                      color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
