import 'package:flutter/material.dart';

class CustomLoadingIndicator extends StatelessWidget {
  final Color backgroundColor;
  final double backgroundOpacity;
  final Color indicatorColor;
  final String? message;
  final TextStyle? messageStyle;

  const CustomLoadingIndicator({
    super.key,
    this.backgroundOpacity = 1,
    this.backgroundColor = Colors.grey,
    this.indicatorColor = Colors.black,
    this.message,
    this.messageStyle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(color: Colors.white),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: SizedBox(
              height: 25,
              width: 25,
              child: CircularProgressIndicator(
                strokeWidth: 2.0,
                valueColor: AlwaysStoppedAnimation<Color>(indicatorColor),
              ),
            ),
          ),
          Visibility(
            visible: message != null,
            child: Padding(
              padding: EdgeInsets.all(10),
              child: Text(
                message!,
                style:
                    messageStyle ??
                    Theme.of(context).textTheme.labelMedium!.copyWith(
                      fontFamily: FontStyle.normal.toString(),
                      color: indicatorColor,
                    ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
