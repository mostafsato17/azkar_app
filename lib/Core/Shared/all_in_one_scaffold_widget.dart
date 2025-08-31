import 'package:flutter/material.dart';

class ScaffoldUpgrade extends StatelessWidget { 
  final Widget body;
  final Widget? bottomNavigationBar;
  final PreferredSizeWidget? appBar;
  const ScaffoldUpgrade({
    super.key,
    required this.body, 
    this.bottomNavigationBar,
    this.appBar,
  });

  @override
  Widget build(BuildContext context) {  
    return Scaffold(
      appBar: appBar,
      bottomNavigationBar: bottomNavigationBar,
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient( 
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Theme.of(context).scaffoldBackgroundColor,
              Theme.of(context).highlightColor,
              // Color.fromARGB(255, 44, 44, 44),
            ],
          ),
        ),
        child: body,
      ),
    );
  }
}
