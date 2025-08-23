import 'dart:math';
import 'dart:developer' as klog;

class BmiCalculator {

  final int height;
  final int weight;
  double _bmi = 0;

  BmiCalculator({required this.height,required this.weight});

  String getBmiResult () {
    _bmi = weight / pow(height/100, 2);
    return _bmi.toStringAsFixed(1);
  }

  String getBmiText () {
    if (_bmi >= 25) {
      return "OVERWEIGHT";
    }else if (_bmi >= 18.5) {
      return "NORMAL";
    }else {
      return "UNDERWEIGHT";
    }
  }

  String getFeedBack () {
    if (_bmi >= 25) {
      klog.log("You have a higher than norman body weight. Try to exercise more.");
      return "You have a higher than norman body weight. Try to exercise more.";
    }else if (_bmi >= 18.5) {
      klog.log("You have a normal body weight. Good job!");
      return "You have a normal body weight. Good job!";
    }else {
      klog.log("You have a lower than norman body weight. You can eat a bit more.");
      return "You have a lower than norman body weight. You can eat a bit more.";
    }
  }


}