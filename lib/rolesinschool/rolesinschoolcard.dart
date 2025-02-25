import 'package:flutter/material.dart';

class RolesInSchoolcard extends StatelessWidget {
  final String imagePath;
  final String title;
  final String contact;
  final String schoolname;
  final VoidCallback? onPressed;
  final String rolename;

  const RolesInSchoolcard({
    super.key,
    required this.imagePath,
    required this.schoolname,
    required this.contact,
    required this.title,
    required this.rolename,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        color: const Color.fromARGB(255, 255, 255, 255),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 30,
                        height: 30,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          image: DecorationImage(
                            image: NetworkImage(imagePath),
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Text(
                        title,
                        style: const TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w500,
                          fontSize: 16,
                          color: Colors.black87,
                          height: 2,
                        ),
                      ),
                    ],
                  ),
                  ElevatedButton(
                    onPressed: onPressed,
                    style: ButtonStyle(
                      backgroundColor: WidgetStateProperty.all<Color>(
                        const Color.fromARGB(125, 80, 115, 250),
                      ),
                    ),
                    child: Text(
                      rolename,
                      style: const TextStyle(
                          color: Color.fromARGB(255, 78, 116, 249)),
                    ),
                  )
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: const Color.fromARGB(178, 244, 245, 246),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Image.asset('images/call.png'),
                            const SizedBox(
                              width: 5,
                            ),
                            const Text(
                              "Contact",
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.w400,
                                fontSize: 14,
                                color: Colors.black87,
                                height: 2,
                              ),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Image.asset('images/bank.png'),
                            const SizedBox(
                              width: 5,
                            ),
                            const Text(
                              "Branch Name",
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.w400,
                                fontSize: 14,
                                color: Colors.black87,
                                height: 2,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          contact,
                          style: const TextStyle(
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w400,
                            fontSize: 14,
                            color: Color.fromARGB(255, 109, 109, 109),
                            height: 2,
                          ),
                        ),
                        Text(
                          schoolname,
                          style: const TextStyle(
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w400,
                            fontSize: 14,
                            color: Color.fromARGB(255, 109, 109, 109),
                            height: 2,
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
