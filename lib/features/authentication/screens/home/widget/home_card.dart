import 'package:flutter/material.dart';
import 'package:urjaconnect/utils/constants/size_config.dart';

class HomeCard extends StatelessWidget {
  final String title;
  final VoidCallback? onTap;

  /// Optional: use an icon instead of image
  final IconData? icon;

  final dynamic image;

  const HomeCard({
    super.key,
    required this.title,
    this.image,
    this.onTap,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Card(
          elevation: 8,
          shadowColor: Colors.black87,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              children: [
                // --------- Image OR Icon Logic ---------
                Container(
                  width: SizeConfig.w(25),
                  height: SizeConfig.h(10),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE8F3FF),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(18),
                    child: icon != null
                        ? Icon(
                      icon,
                      size: SizeConfig.w(8),
                      color: Colors.blueGrey,
                    )
                        : Image(
                      image: image,
                      // DEFAULT ASSET IMAGE
                      // fit: BoxFit.cover,
                      errorBuilder: (c, e, s) => Icon(
                        Icons.image,
                        size: 40,
                        color: Theme.of(context).primaryColor,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 12),

                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: SizeConfig.font(3),
                    fontWeight: FontWeight.w700,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
