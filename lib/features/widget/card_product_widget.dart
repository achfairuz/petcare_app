import 'package:flutter/material.dart';
import 'package:petcare_app/core/constants/app_colors.dart';
import 'package:petcare_app/core/constants/app_texts.dart';
import 'package:petcare_app/features/widget/button_icon.dart';
import 'package:petcare_app/features/widget/format_rupiah_widget.dart';

class CardProduct extends StatelessWidget {
  final String title;
  final String image;
  final double price;
  final int sold;
  final double rate;
  final String location;
  final double discount;

  const CardProduct({
    super.key,
    required this.title,
    required this.image,
    required this.price,
    required this.sold,
    required this.rate,
    required this.location,
    required this.discount,
  });

  @override
  Widget build(BuildContext context) {
    final priceAfterDiscount = price - (price * discount / 100);

    return Container(
      width: 150,
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.black.withOpacity(0.1)),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(8),
              topRight: Radius.circular(8),
            ),
            child: Image.asset(
              image,
              width: double.infinity,
              height: 100,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(9),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: TextSizes.body,
                    color: AppColors.black,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 2),
                      decoration: BoxDecoration(
                        color: const Color.fromARGB(255, 255, 211, 210),
                      ),
                      child: Text(
                        formatRupiah(price),
                        style: TextStyle(
                          color: AppColors.danger,
                          fontSize: TextSizes.caption,
                          decoration: TextDecoration.lineThrough,
                          decorationColor: AppColors.danger,
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      formatRupiah(priceAfterDiscount),
                      style: TextStyle(
                        color: AppColors.black,
                        fontSize: TextSizes.body,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  "$discount% OFF",
                  style: TextStyle(
                    color: AppColors.danger,
                    fontSize: TextSizes.bodySmall,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            // ⭐ Bagian Rating
                            Row(
                              children: [
                                Icon(
                                  Icons.star_rate_rounded,
                                  color: AppColors.secondary,
                                  size: 18,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  (rate <= 5 ? rate.toStringAsFixed(1) : "5.0"),
                                  style: TextStyle(
                                    fontSize: TextSizes.caption,
                                    fontWeight: FontWeight.w500,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(
                              width: 8,
                            ), // Jarak antara rating dan separator
                            const Text(
                              "|",
                              style: TextStyle(
                                color: Colors.grey,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(
                              width: 8,
                            ), // Jarak antara separator dan teks terjual
                            // 🛒 Bagian Sold
                            Text(
                              "$sold+ Terjual",
                              style: TextStyle(
                                fontSize: TextSizes.caption,
                                fontWeight: FontWeight.w500,
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ],
                        ),

                        Row(
                          children: [
                            Icon(
                              Icons.location_on_outlined,
                              color: AppColors.primary,
                            ),
                            SizedBox(width: 4),
                            Text(
                              location,
                              style: TextStyle(
                                color: AppColors.black,
                                fontSize: TextSizes.bodySmall,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),

                    Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        border: Border.all(color: AppColors.primary),
                        borderRadius: BorderRadius.circular(40),
                      ),
                      child: Center(
                        child: Icon(
                          Icons.arrow_forward_rounded,
                          color: AppColors.primary,
                          size: 16,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
