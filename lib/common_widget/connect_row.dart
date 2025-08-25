import 'package:flutter/material.dart';

import '../common/color_extension.dart';

class ConnectRow extends StatelessWidget {
  final Map oObj;
  final VoidCallback onPressed;
  final bool isActive;
  const ConnectRow(
      {super.key,
      required this.oObj,
      required this.isActive,
      required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 15),
        padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 15),
        decoration: BoxDecoration(
            color: oObj["color"], borderRadius: BorderRadius.circular(5)),
        child: Row(
          children: [
            Image.asset(oObj["icon"], width: 30, height: 30),
            const SizedBox(
              width: 15,
            ),
            Expanded(
              child: Text(
                oObj["name"],
                style: TextStyle(
                    color: OColor.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w700),
              ),
            ),
            const SizedBox(
              width: 15,
            ),
            Image.asset(
              "assets/img/tick.png",
              width: 30,
              height: 30,
              color: isActive ? Colors.green : Colors.white,
            )
          ],
        ),
      ),
    );
  }
}
