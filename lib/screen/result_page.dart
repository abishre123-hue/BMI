import 'package:bmi_app/controller/bmi_calculator.dart';
import 'package:bmi_app/screen/home_page.dart';
import 'package:flutter/material.dart';

import '../Widgets/custom_button.dart';

class ResultPage extends StatelessWidget {
  const ResultPage({
    super.key,
    required this.calculatedbmi,
    required this.rating,
    required this.getsuggestion,
    required this.ratingcolor,
  });
  final double calculatedbmi;
  final String rating;
  final String getsuggestion;
  final Color ratingcolor;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: Row(children: [Container(height: 30)]),
      appBar: AppBar(
        title: Text(
          'BMI Calculator',
          style: TextStyle(fontSize: 25, fontWeight: FontWeight.w400),
        ),
        centerTitle: true,
        elevation: 5,
        shadowColor: Colors.black,
        backgroundColor: Colors.white,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(height: 40),
              Center(
                child: Text(
                  'Your Result',
                  style: TextStyle(fontSize: 30, fontWeight: FontWeight.w600),
                ),
              ),
              SizedBox(height: 38),
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black26,
                        blurRadius: 10,
                        offset: Offset(5, 5),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      SizedBox(height: 10),
                      Text(
                        rating,
                        style: TextStyle(
                          fontSize: 30,
                          color: ratingcolor,
                          // color: calculatedbmi >= 25 || calculatedbmi <= 18
                          //     ? Colors.red
                          //     : Colors.lightGreen,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Text(
                        calculatedbmi.toStringAsFixed(1),
                        style: TextStyle(
                          fontSize: 40,
                          color: Colors.black,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Text(
                        getsuggestion,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 20),
              CustomButton(
                buttonText: 'Re-calculate',
                ontap: () {
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
