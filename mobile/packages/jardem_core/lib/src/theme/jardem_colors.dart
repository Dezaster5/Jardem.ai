import 'package:flutter/material.dart';

import '../models/enums.dart';

/// Shared surfaces, text, action and service colours.
abstract final class JardemColors {
  static const background = Color(0xFFF5F7F5);
  static const surface = Colors.white;
  static const navy = Color(0xFF182E2B);
  static const muted = Color(0xFF52675F);
  static const faint = Color(0xFF657770);
  static const border = Color(0xFFD6DFD9);
  static const primary = Color(0xFF006C58);
  static const primaryDark = Color(0xFF005345);
  static const primarySoft = Color(0xFFDDF3EA);

  static const ambulance = Color(0xFFC53643);
  static const police = Color(0xFF245DC1);
  static const fire = Color(0xFFAF4D13);
  static const rescue = Color(0xFF087F59);

  static const success = Color(0xFF087F59);
  static const successSoft = Color(0xFFE3F8F0);
  static const warning = Color(0xFFAF4D13);
  static const warningSoft = Color(0xFFFFF0E4);
  static const danger = Color(0xFFC53643);
  static const dangerSoft = Color(0xFFFFEBEB);

  static Color service(ServiceType s) => switch (s) {
    ServiceType.ambulance => ambulance,
    ServiceType.police => police,
    ServiceType.fire => fire,
    ServiceType.rescue => rescue,
  };

  /// Pale tint of a service colour for chips and selected cards.
  static Color serviceSoft(ServiceType s) => Color.lerp(service(s), Colors.white, 0.88)!;

  static const List<BoxShadow> cardShadow = [BoxShadow(color: Color(0x0C183C30), blurRadius: 12, offset: Offset(0, 3))];
}
