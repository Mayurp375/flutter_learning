import 'package:flutter/material.dart';

/*
Utility functions can be added here*/
class Utils {

  static String initializePhotoUrl(String patientId) {
    return "https://picsum.photos/seed/$patientId/150";
  }

  static Colors customColour(Colors custemColour) {
    return custemColour;
  }

  static Color customColourByHexadecimal(int custemColour) {
    return Color(custemColour);
  }
  
  static Color backgroundCustomColourByHexadecimal() {
    return Color(0xFFF4F9FB);
  }
  //customColourByHexadecimal(0xFF723480)
  // static Color backgroundCustomColourByHexadecimal() {
  //   return Color(0xFFF4F9FB);
  // }
  
}
