import 'package:flutter/material.dart';
import 'package:new_loading_indicator/new_loading_indicator.dart';

class CustomLoadingLoadingIndicator extends StatelessWidget {
  const CustomLoadingLoadingIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        height: 80,
        child: LoadingIndicator(
          indicatorType: Indicator.ballSpinFadeLoader,

          colors: [Colors.white],
          strokeWidth: 2,
          backgroundColor: const Color.fromARGB(0, 255, 255, 255),
        ),
      ),
    );
  }
}
