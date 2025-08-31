import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class MiniCupertinoSwitch extends StatelessWidget {
  final bool value;
  final Function(bool)? onChanged;
  const MiniCupertinoSwitch({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Transform(
      alignment: Alignment.center,
      transform:
          Matrix4.identity()
            ..scale(-0.7, 0.7), // Flip horizontally and scale both axes
      child: CupertinoSwitch(
        activeTrackColor: Theme.of(context).primaryColor,
        value: value,
        onChanged: (bool value) {
          if (onChanged != null) onChanged!(value);
        },
      ),
    );
  }
}
