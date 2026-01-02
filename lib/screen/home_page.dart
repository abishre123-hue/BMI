import 'package:bmi_app/Widgets/age_button.dart';
import 'package:bmi_app/constants/app_color.dart';
import 'package:bmi_app/controller/bmi_calculator.dart';
import 'package:bmi_app/screen/result_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_switch/flutter_switch.dart';

import '../Widgets/custom_button.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int height = 60;
  double weight = 30;
  int count = 0;
  bool status = false;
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
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Container(
                      height: 250,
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
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text('Age', style: TextStyle(fontSize: 25)),
                          Text(
                            '$count',
                            style: TextStyle(
                              fontSize: 50,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              AgeButton(
                                onTap: () {
                                  count++;
                                  setState(() {});
                                },
                                child: Icon(
                                  Icons.add,
                                  color: AppColor.themecolor,
                                  fontWeight: FontWeight.w900,
                                  size: 30,
                                ),
                              ),
                              AgeButton(
                                onTap: () {
                                  setState(() {
                                    count--;
                                    if (count < 1) {
                                      count = 1;
                                    }
                                  });
                                },
                                child: Icon(
                                  Icons.remove,
                                  color: AppColor.themecolor,
                                  fontWeight: FontWeight.w900,
                                  size: 30,
                                ),
                              ),
                              // RawMaterialButton(
                              //   onPressed: () {
                              //     //age<=1?age=1:age--;
                              //     //setState((){});
                              //     setState(() {
                              //       count--;
                              //       if (count < 1) {
                              //         count = 1;
                              //       }
                              //       ;
                              //     });
                              //   },
                              //   elevation: 5,
                              //   fillColor: Colors.white,
                              //   shape: CircleBorder(),
                              //   constraints: BoxConstraints(
                              //     minHeight: 40,
                              //     minWidth: 40,
                              //   ),
                              //   child: Icon(
                              //     Icons.remove,
                              //     color: Colors.blueAccent,
                              //     fontWeight: FontWeight.w900,
                              //     size: 30,
                              //   ),
                              // ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(width: 17),
                  Expanded(
                    child: Container(
                      height: 250,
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
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text('Gender', style: TextStyle(fontSize: 25)),
                          SizedBox(height: 3),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.man,
                                size: 70,
                                color: status == false
                                    ? AppColor.themecolor
                                    : Colors.black,
                              ),
                              SizedBox(width: 5),
                              Icon(
                                Icons.woman,
                                size: 70,
                                color: status == true
                                    ? AppColor.themecolor
                                    : Colors.black,
                              ),
                            ],
                          ),
                          SizedBox(height: 3),
                          FlutterSwitch(
                            height: 40,
                            width: 110,
                            toggleSize: 30,
                            padding: 5,
                            borderRadius: 30,
                            activeColor: AppColor.themecolor,
                            inactiveColor: AppColor.themecolor,
                            activeIcon: Icon(
                              Icons.check,
                              color: AppColor.themecolor,
                              fontWeight: FontWeight.w600,
                            ),
                            inactiveIcon: Icon(
                              Icons.check,
                              color: AppColor.themecolor,
                              fontWeight: FontWeight.w600,
                            ),
                            showOnOff: true,
                            activeText: 'Female',
                            valueFontSize: 15,
                            activeTextColor: Colors.white,
                            inactiveText: 'Male',
                            inactiveTextColor: Colors.white,
                            value: status,
                            onToggle: (val) {
                              setState(() {
                                status = val;
                              });
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
              Expanded(
                child: Container(
                  height: 200,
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
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(height: 10),
                      RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: 'Height',
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 30,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            TextSpan(
                              text: ' cm',
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 25,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: RotatedBox(
                          quarterTurns: 2,
                          child: Image.asset('assets/image/meter_icon.png'),
                        ),
                      ),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              color: AppColor.themecolor,
                            ),
                            child: RotatedBox(
                              quarterTurns: 1,
                              child: ListWheelScrollView.useDelegate(
                                physics: FixedExtentScrollPhysics(),
                                itemExtent: 50,
                                useMagnifier: true,
                                magnification: 1.5,
                                onSelectedItemChanged: (val) {
                                  height = val + 50;
                                },
                                childDelegate: ListWheelChildBuilderDelegate(
                                  childCount: 100,
                                  builder: (context, index) {
                                    return RotatedBox(
                                      quarterTurns: 3,
                                      child: Center(
                                        child: Text(
                                          (index + 50).toString(),
                                          style: TextStyle(
                                            fontSize: 22,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 20),
              Expanded(
                child: Container(
                  height: 200,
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
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      SizedBox(height: 5),
                      RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: 'Weight',
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 30,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            TextSpan(
                              text: ' kg',
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 25,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        weight.toStringAsFixed(1),
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Slider(
                        activeColor: AppColor.themecolor,
                        max: 150,
                        min: 20,
                        value: weight,
                        onChanged: (val) {
                          weight = val;
                          setState(() {});
                        },
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 20),
              // Container(
              //   height: 60,
              //   width: double.infinity,
              //   decoration: BoxDecoration(borderRadius: BorderRadius.circular(12),color: Colors.blueAccent,boxShadow: [BoxShadow(color: Colors.black26,blurRadius: 10,offset: Offset(5, 5))]),
              //   child:Center(child: Text('Calculate',style: TextStyle(fontSize: 30,fontWeight: FontWeight.w600,color: Colors.white),)) ,
              // )
              CustomButton(
                buttonText: 'Calculate',
                ontap: () {
                  var bmicalculator = BmiCalculator(
                    height: height,
                    weight: weight.toInt(),
                  );
                  var bmi = bmicalculator.Calculatedbmi();
                  var rating = bmicalculator.getrating();
                  var suggestion = bmicalculator.getsuggestion();
                  var ratingcolor = bmicalculator.ratingcolor();
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return ResultPage(
                          calculatedbmi: bmi,
                          rating: rating,
                          getsuggestion: suggestion,
                          ratingcolor: ratingcolor,
                        );
                      },
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
