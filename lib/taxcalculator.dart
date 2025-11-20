class TaxCalculator {
  static const double igvRate = 0.18;

  /// Calcula el IGV total para una lista de precios
  double calculateIGV(List<double> prices) {
    double subtotal = prices.fold(0, (acc, price) => acc + price);
    return subtotal * igvRate;
  }

  /// Calcula el total (subtotal + IGV)
  double calculateTotalWithIGV(List<double> prices) {
    double subtotal = prices.fold(0, (acc, price) => acc + price);
    return subtotal + (subtotal * igvRate);
  }
}
