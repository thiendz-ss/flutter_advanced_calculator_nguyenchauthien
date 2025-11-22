class CalculatorSettings {
  int decimalPrecision;
  bool isDegreeMode;
  bool hapticFeedback;
  bool soundEnabled;

  CalculatorSettings({
    this.decimalPrecision = 2,
    this.isDegreeMode = true,
    this.hapticFeedback = true,
    this.soundEnabled = true,
  });
}
