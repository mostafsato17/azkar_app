import 'package:flutter/material.dart';
 
class TitleWidget extends StatelessWidget {
  final bool isTitle;
  final String name;
  final IconData icon;
  const TitleWidget({ 
    super.key,
    required this.isTitle,
    required this.name,
    required this.icon,
  }); 

  @override
  Widget build(BuildContext context) { 
    return Container(
      margin: EdgeInsets.only(top: 50, bottom: 20),
      child: GestureDetector(
        onTap: () => Navigator.of(context).pop(),
        child: Row(
          mainAxisAlignment:
              (isTitle == true)
                  ? MainAxisAlignment.center
                  : MainAxisAlignment.end,
          children: [
            Text(
              name,
              style: TextStyle(
                color: Theme.of(context).primaryColor,//Theme.of(context).primaryColor,
                fontWeight: FontWeight.w900,
                fontSize: 18,
                fontFamily: "Poppins",
              ),
            ),
            SizedBox(width: 8),
            Icon(icon, color: Theme.of(context).primaryColor,size: 24),
            (isTitle == false) ? SizedBox(width: 26) : SizedBox(),
          ],
        ),
      ),
    );
  }
}
