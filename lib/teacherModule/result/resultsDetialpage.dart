import 'package:flutter/material.dart';
import 'package:school_mentor/tutorialButton.dart';

class ResultsDetailPage extends StatefulWidget {
  const ResultsDetailPage({super.key});

  @override
  State<ResultsDetailPage> createState() => _ResultsDetailPageState();
}

class _ResultsDetailPageState extends State<ResultsDetailPage> {
  late List<TextEditingController> _controllers;

  List<Map<String, String?>> Results = [
    {
      'StudentName': "Javed",
      'RegNo': '245-00084',
    },
    {
      'StudentName': "Javed",
      'RegNo': '245-00085',
    },
    {
      'StudentName': "Javed",
      'RegNo': '245-00086',
    },
    {
      'StudentName': "Javed",
      'RegNo': '245-00087',
    }
  ];

  @override
  void initState() {
    super.initState();
    _controllers =
        List.generate(Results.length, (index) => TextEditingController());
  }

  @override
  void dispose() {
    for (var controller in _controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  void _saveData() {
    List<Map<String, String?>> resultsWithMarks = [];
    for (int i = 0; i < Results.length; i++) {
      resultsWithMarks.add({
        'StudentName': Results[i]['StudentName'],
        'RegNo': Results[i]['RegNo'],
        'ObtainMarks': _controllers[i].text,
      });
    }
    // Send `resultsWithMarks` to the server
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: const Text(
            'Marks Uploading',
            style: TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w700,
                fontSize: 16,
                color: Color.fromARGB(255, 51, 51, 51)),
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 3),
              child: GestureDetector(
                onTap: _saveData,
                child: Row(
                  children: [
                    Image.asset('images/document-upload.png'),
                    const Text(
                      ' Upload',
                      style: TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                          color: Color.fromRGBO(78, 116, 249, 1)),
                    )
                  ],
                ),
              ),
            )
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const TutorialButton(),
              const SizedBox(
                height: 10,
              ),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      ...Results.asMap().entries.map((entry) {
                        int index = entry.key;
                        Map<String, String?> result = entry.value;
                        return Column(
                          children: [
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(16.0),
                              decoration: const BoxDecoration(
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(16.0),
                                  topRight: Radius.circular(16.0),
                                ),
                                color: Color.fromRGBO(93, 216, 208, 0.14),
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    result['StudentName'] ?? 'StudentName',
                                    style: const TextStyle(
                                      fontFamily: 'Poppins',
                                      fontWeight: FontWeight.w500,
                                      fontSize: 16,
                                      color: Color.fromRGBO(93, 216, 208, 1),
                                    ),
                                  ),
                                  Text(
                                    result['RegNo'] ?? 'RegNo',
                                    style: const TextStyle(
                                      fontFamily: 'Poppins',
                                      fontWeight: FontWeight.w500,
                                      fontSize: 16,
                                      color: Color.fromRGBO(93, 216, 208, 1),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.fromLTRB(
                                  MediaQuery.of(context).size.width * 0.03,
                                  8,
                                  MediaQuery.of(context).size.width * 0.03,
                                  16),
                              decoration: const BoxDecoration(
                                borderRadius: BorderRadius.only(
                                  bottomLeft: Radius.circular(16.0),
                                  bottomRight: Radius.circular(16.0),
                                ),
                                color: Color.fromRGBO(255, 255, 255, 1),
                              ),
                              child: Container(
                                padding:
                                    const EdgeInsets.only(left: 5, right: 5),
                                decoration: BoxDecoration(
                                    color:
                                        const Color.fromARGB(86, 158, 158, 158),
                                    borderRadius: BorderRadius.circular(10)),
                                child: TextField(
                                  style: const TextStyle(
                                    fontFamily: 'Poppins',
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                  ),
                                  controller: _controllers[index],
                                  decoration: const InputDecoration(
                                    labelText: 'Obtain Marks',
                                    hintText: 'Enter Obtain Marks',
                                    border: InputBorder.none,
                                    hintStyle: TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: 14,
                                      fontWeight: FontWeight.w400,
                                    ),
                                    labelStyle: TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: 14,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                  keyboardType: TextInputType.number,
                                ),
                              ),
                            ),
                            const SizedBox(
                                height: 16.0), // Add space between each card
                          ],
                        );
                      }).toList(),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
