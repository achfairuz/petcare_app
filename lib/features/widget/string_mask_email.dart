String maskEmail(
  String email, {
  int showFirst = 2, // berapa karakter depan yang tetap ditampilkan
  int showLast = 0, // berapa karakter akhir local-part yang tetap ditampilkan
  String maskChar = '*',
}) {
  if (email.isEmpty) return email;
  final parts = email.split('@');
  if (parts.length != 2)
    return email; // bukan email valid, kembalikan apa adanya

  final local = parts[0];
  final domain = parts[1];

  // jika local-part pendek, mask semuanya kecuali 1 char awal
  if (local.length <= showFirst + showLast) {
    final visible = local.substring(0, 1);
    final masked = maskChar * (local.length - 1);
    return '$visible$masked@$domain';
  }

  final firstPart = local.substring(0, showFirst);
  final lastPart = showLast > 0 ? local.substring(local.length - showLast) : '';
  final maskedLength = local.length - showFirst - showLast;
  final masked = maskChar * maskedLength;
  return '$firstPart$masked$lastPart@$domain';
}
