import 'package:bmi_calculator/components/build_card.dart';
import 'package:bmi_calculator/components/button_calculate.dart';
import 'package:bmi_calculator/constants.dart';
import 'package:flutter/material.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key});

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
                  'OVERWEIGHT',
                style: TextStyle(fontWeight: FontWeight.w700,fontSize: 35,color: Colors.green,),
              ),
              Text(
                '28.4',
                style: kResultScore,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Text(
                  'You have a higher than normal body weight. Try to exercise more.',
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
