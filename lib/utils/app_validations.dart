import 'package:flutter/material.dart';

class AppValidations {
  static String? isEmptyField(dynamic? value, String field) {
    print("this is value: $value");
    if (value == null || value.trim().isEmpty) {
      return "$field can't be empty.";
    }

  
  }
}
