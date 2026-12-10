/// Fiyatı Türk Lirası biçiminde yazar. Örn: 1299.9 -> "₺1.299,90"
String formatPrice(double value) {
  final parts = value.toStringAsFixed(2).split('.');
  final integer = parts[0];
  final decimals = parts[1];

  final buffer = StringBuffer();
  for (var i = 0; i < integer.length; i++) {
    final positionFromEnd = integer.length - i;
    buffer.write(integer[i]);
    if (positionFromEnd > 1 && positionFromEnd % 3 == 1) {
      buffer.write('.');
    }
  }
  return '₺${buffer.toString()},$decimals';
}
