import 'package:intl/intl.dart';

String formatRupiah(num number) {
  final formatCurrency = NumberFormat.currency(
    locale: 'id_ID',
    symbol: 'Rp',
    decimalDigits: 0, // ubah jadi 2 kalau mau ada desimal
  );
  return formatCurrency.format(number);
}
