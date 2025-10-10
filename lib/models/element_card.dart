class ElementCard {
  final String symbol;
  final String nameEn;
  final String nameTr;
  final int atomicNumber;
  final String? descriptionEn;
  final String? descriptionTr;

  ElementCard({
    required this.symbol,
    required this.nameEn,
    required this.nameTr,
    required this.atomicNumber,
    this.descriptionEn,
    this.descriptionTr,
  });
}
