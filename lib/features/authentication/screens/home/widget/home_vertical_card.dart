import 'package:flutter/material.dart';
import 'package:urjaconnect/features/authentication/screens/home/rounded_container.dart';
import 'package:urjaconnect/features/authentication/screens/home/rounded_image.dart';
import 'package:urjaconnect/utils/constants/sizes.dart';


class TCardVertical extends StatelessWidget {
  final dynamic imageUrl;

  final dynamic text;

  final VoidCallback? onTap;

  final dynamic image;

  const TCardVertical({
    super.key,

  this.imageUrl, this.text,this.onTap,
    this.image,

  });

  @override
  Widget build(BuildContext context) {

    return Card(
      elevation: 6,
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Container(
          height: 120,
          width: 115,
          padding: const EdgeInsets.all(1),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color:Colors.green[100],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center, // ✅ prevents extra height overflow
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  height: 50,
                  width: 40,
                  child: image,
                ),
              // TRoundedContainer(
              //   height: 50,
              //   width: 60,
              //   padding: const EdgeInsets.all(TSizes.sm),
              //   backgroundColor: Colors.white,
              //   child: Center(
              //     child: Stack(
              //       children: [
              //         TRoundedImage(
              //           imageUrl: imageUrl,
              //           applyImageRadius: false,
              //         ),
              //       ],
              //     ),
              //   ),
              // ),

              const SizedBox(height:5),

              // ---------- TITLE ----------
              Padding(
                padding: const EdgeInsets.only(left: TSizes.sm, right: TSizes.sm),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children:  [
                    Text(text,maxLines: 2,textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 14,color: Colors.black,fontWeight: FontWeight.w600),)
                    ]),

                ),
              ]),
          ),
        ),
    );
  }
}
