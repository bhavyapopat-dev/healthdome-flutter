import 'package:flutter/material.dart';
import 'dart:io';

const primaryAppColor = Color.fromARGB(255, 15, 103, 254);
const primaryAppColorLight = Color.fromARGB(255, 68, 138, 255);

int deviceType = getDeviceType();

int getDeviceType() {
  if (Platform.isAndroid) {
    return 1;
  } else if (Platform.isIOS) {
    return 2;
  } else {
    return 0; // Default case
  }
}
