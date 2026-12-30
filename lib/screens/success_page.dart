import 'package:flutter/material.dart';

import '../models/student_model.dart';


class SuccessPage extends StatelessWidget {
  final Student student;

  const SuccessPage({super.key, required this.student});

  @override
  Widget build(BuildContext context) {



    return Scaffold(

      appBar: AppBar(

        title: const Text('Registration Complete'),

        backgroundColor: Colors.green,

        foregroundColor: Colors.white,

      ),

      body: SingleChildScrollView(

        padding: const EdgeInsets.all(20),

        child: Column(

          children: [

            const SizedBox(height: 20),

            // SUCCESS ICON
            const Icon(
              Icons.check_circle,
              color: Colors.green,
              size: 100,
            ),

            const SizedBox(height: 15),

            const Text(
              'Registration Successful!',

              textAlign: TextAlign.center,

              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              'Your student registration has been completed successfully.',

              textAlign: TextAlign.center,

              style: TextStyle(
                fontSize: 15,
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 30),

            // REGISTRATION SUMMARY
            const Align(
              alignment: Alignment.centerLeft,

              child: Text(
                'Registration Summary',

                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 15),

            Card(

              elevation: 3,

              child: Padding(

                padding: const EdgeInsets.all(15),

                child: Column(

                  children: [

                    buildDetail(
                      'Full Name',
                      student.fullName,
                    ),

                    buildDetail(
                      'Email Address',
                      student.email,
                    ),

                    buildDetail(
                      'Phone Number',
                      student.phone,
                    ),

                    buildDetail(
                      'Course',
                      student.course,
                    ),

                    buildDetail(
                      'Gender',
                      student.gender,
                    ),

                    buildDetail(
                      'Date of Birth',
                      '${student.dateOfBirth.day}/'
                          '${student.dateOfBirth.month}/'
                          '${student.dateOfBirth.year}',
                    ),

                    buildDetail(
                      'Home Address',
                      student.address,
                    ),

                  ],
                ),
              ),
            ),

            const SizedBox(height: 30),

            // GO BACK HOME
            SizedBox(

              width: double.infinity,

              child: ElevatedButton.icon(

                onPressed: () {

                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    '/',
                        (route) => false,
                  );

                },

                icon: const Icon(Icons.home),

                label: const Text('Go to Home'),

                style: ElevatedButton.styleFrom(

                  backgroundColor: Colors.blue,

                  foregroundColor: Colors.white,

                  padding: const EdgeInsets.all(16),

                ),

              ),
            ),

          ],
        ),
      ),
    );
  }


  // REUSABLE METHOD FOR DISPLAYING DETAILS
  Widget buildDetail(String title, String value) {

    return Padding(

      padding: const EdgeInsets.symmetric(vertical: 9),

      child: Row(

        crossAxisAlignment: CrossAxisAlignment.start,

        children: [

          Expanded(

            flex: 2,

            child: Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),

          ),

          Expanded(

            flex: 3,

            child: Text(value),

          ),

        ],
      ),
    );
  }
}