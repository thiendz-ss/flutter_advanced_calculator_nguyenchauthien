// lib/utils/programmer_utils.dart
//
// Utility functions for Programmer Mode:
// - HEX / DEC / BIN / OCT conversions
// - Bitwise operations
// - Safe parsing
//

class ProgrammerUtils {
  // -----------------------------
  // SAFE PARSE to INT
  // -----------------------------
  static int safeParse(String value, {int base = 10}) {
    value = value.trim();

    try {
      return int.parse(value, radix: base);
    } catch (_) {
      return 0;
    }
  }

  // -----------------------------
  // BASE CONVERSIONS
  // -----------------------------
  static String decToHex(int v) => v.toRadixString(16).toUpperCase();
  static String decToBin(int v) => v.toRadixString(2);
  static String decToOct(int v) => v.toRadixString(8);

  static int hexToDec(String s) => safeParse(s, base: 16);
  static int binToDec(String s) => safeParse(s, base: 2);
  static int octToDec(String s) => safeParse(s, base: 8);

  // -----------------------------
  // BITWISE OPERATIONS
  // -----------------------------
  static int and(int a, int b) => a & b;
  static int or(int a, int b) => a | b;
  static int xor(int a, int b) => a ^ b;
  static int not(int a) => ~a;

  // -----------------------------
  // SHIFT
  // -----------------------------
  static int shl(int a, int n) => a << n; // a << n
  static int shr(int a, int n) => a >> n; // a >> n

  // -----------------------------
  // FORMATTER (clean leading zeros)
  // -----------------------------
  static String cleanBinary(String s) {
    return s.replaceFirst(RegExp(r"^0+(?=.)"), "");
  }

  // -----------------------------
  // Validation
  // -----------------------------
  static bool isHex(String s) => RegExp(r'^[0-9A-Fa-f]+$').hasMatch(s);
  static bool isBin(String s) => RegExp(r'^[01]+$').hasMatch(s);
  static bool isOct(String s) => RegExp(r'^[0-7]+$').hasMatch(s);
}
