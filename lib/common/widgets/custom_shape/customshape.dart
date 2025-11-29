import 'package:flutter/material.dart';

import '../../../utils/constants/colors.dart';
import 'curve_edge_widget.dart';


class TPrimaryEdge extends StatelessWidget {
  const TPrimaryEdge({
    super.key,
    required this.child,
  }); // <-- Correct constructor

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return TCurvedEdgesWidget(
        child:Container(
          color: TColors.primary,
          padding: EdgeInsets.only(bottom: 0),
          child: Stack(
            children: [
              // Background bubble
              Positioned(
                top: -150,
                right: -250,
                child: Container(
                  width: 400,
                  height: 400,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(400),
                    color: Colors.white.withAlpha(26),
                  ),
                ),
              ),
              // Additional background bubble
              Positioned(
                top: 100,
                right: -300,
                child: Container(
                  width: 400,
                  height: 400,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(400),
                    color: Colors.white.withAlpha(26),
                  ),
                ),
              ),
              // Use the child here!
              child,
            ],
          ),
        )
    );
  }
}
