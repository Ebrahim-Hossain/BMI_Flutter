import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'build_card.dart';
import 'gender_card.dart';

enum Gender { male, female }

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  Gender? gender;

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
                  child: BuildCard(
                    onTap:() {
                      setState(() {
                        gender = Gender.male;
                      });
                    },
                    color: gender == Gender.male ? activeColor : inactiveColor,
                    cardChild: GenderCard(
                      genderIcon: FontAwesomeIcons.mars,
                      text: 'MALE',
                    ),
                  ),
                ),
                Expanded(
                  child: BuildCard(
                    onTap: () {
                      setState(() {
                        gender = Gender.female;
                      });
                    },
                    color: gender == Gender.female
                        ? activeColor
                        : inactiveColor,
                    cardChild: GenderCard(
                      genderIcon: FontAwesomeIcons.venus,
                      text: 'FEMALE',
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
                    style: TextStyle(color: Color(0xFF8D8F98), fontSize: 18),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        '150',
                        style: TextStyle(
                          fontSize: 50,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'cm',
                        style: TextStyle(
                          fontSize: 15,
                          color: Color(0xFF8D8F98),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: Row(
              children: [
                Expanded(child: BuildCard(color: buildCardColor)),
                Expanded(child: BuildCard(color: buildCardColor)),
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
