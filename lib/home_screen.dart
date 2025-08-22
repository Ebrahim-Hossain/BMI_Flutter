import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'build_card.dart';
import 'gender_card.dart';

const double bottomContainerHeight = 80;
const Color buildCardColor = Color(0xff242537);
const Color activeColor = Color(0xFF1D1E33);
const Color inactiveColor = Color(0xFF101123);

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Color maleButtonColor = inactiveColor;
  Color femaleButtonColor = inactiveColor;

  // 1 = male , 2 = female
  void activeButtonColor(int gender) {
    if (gender == 1) {
      maleButtonColor = activeColor;
      femaleButtonColor = inactiveColor;
    } else {
      maleButtonColor = inactiveColor;
      femaleButtonColor = activeColor;
    }
    setState(() {

    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Center(child: Text('BMI Calculator'))),
      body: Column(
        children: [
          Expanded(
            child: Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      activeButtonColor(1);
                    },
                    child: BuildCard(
                      color: maleButtonColor,
                      cardChild: GenderCard(
                        genderIcon: FontAwesomeIcons.mars,
                        text: 'MALE',
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      activeButtonColor(2);
                    },
                    child: BuildCard(
                      color: femaleButtonColor,
                      cardChild: GenderCard(
                        genderIcon: FontAwesomeIcons.venus,
                        text: 'FEMALE',
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: BuildCard(
              color: buildCardColor,
              cardChild: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'HEIGHT',
                    style: TextStyle(
                        color: Color(0xFF8D8F98),
                        fontSize: 18
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                    Text('150',style: TextStyle(fontSize: 50,fontWeight: FontWeight.bold),),
                    Text('cm',
                      style: TextStyle(
                          fontSize: 15,
                          color: Color(0xFF8D8F98),
                          fontWeight: FontWeight.bold,
                      ),
                    )
                  ],)
                ],
              ),
            ),
          ),
          Expanded(
            child: Row(
              children: [
                Expanded(
                    child: BuildCard(color: buildCardColor),),
                Expanded(
                    child: BuildCard(color: buildCardColor),),
              ],
            ),
          ),
          Container(
            height: bottomContainerHeight,
            margin: EdgeInsetsGeometry.directional(top: 10),
            color: Color(0xFFEB1555),
            width: double.infinity,
          ),
        ],
      ),
    );
  }
}
