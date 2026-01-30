import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class CardWidget extends StatelessWidget {
  const CardWidget({
    super.key,
    required this.onTap,
    required this.icon,
    required this.textt,
  });
  final Function()? onTap;
  final IconData? icon;
  final String textt;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Row(
        children: [
          SizedBox(
            width: 100, 
            height: 100,
            child: Card(
              color:
                  Theme.of(
                    context,
                  ).colorScheme.primary,
              elevation: 5, 
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    icon,
                    size: 40,
                    color: Theme.of(context).colorScheme.secondary,
                  ),
                  Gap(5),
                  Text(
                    textt,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 15,
                      color: Theme.of(context).colorScheme.secondary,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
