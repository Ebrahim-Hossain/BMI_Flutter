import 'package:bmi_calculator/components/build_card.dart';
import 'package:bmi_calculator/components/button_calculate.dart';
import 'package:bmi_calculator/constants.dart';
import 'package:flutter/material.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key, required this.bmiResult, required this.bmiText, required this.bmiFeedBack});

  final String bmiResult;
  final String bmiText;
  final String bmiFeedBack;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
            'BMI CALCULATOR'
        ),
      ),
      body:Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
        Padding(
          padding: const EdgeInsets.all(10.0),
          child: Text(
              'Your Result :',
            style: kLargeButtonStyled,
          ),
        ),
        Expanded(
          child: BuildCard(
            cardChild: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
              Text(
                  bmiText,
                style: TextStyle(fontWeight: FontWeight.w700,fontSize: 35,color: Colors.green,),
              ),
              Text(
                bmiResult,
                style: kResultScore,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Text(
                  bmiFeedBack,
                  textAlign: TextAlign.center,
                  style: kResultText,
                ),
              ),
            ],),
              color: kActiveColor
          ),
        ),
        ButtonCalculate(onTap: () {
          Navigator.pop(context);
        },
          label: "RECALCULATE",
        )
      ],
      )
    );
  }
}
