import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ToppingCard extends StatelessWidget {
  final String image;
  final String name;
  final VoidCallback onAdd;
  final Color iconbackgroundColor;

  const ToppingCard({
    super.key,
    required this.image,
    required this.name,
    required this.onAdd,
    required this.iconbackgroundColor
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 90,
      height: 105,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // البني
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              height: 65,
              padding: const EdgeInsets.only(top: 30, left: 8, right: 6),
              decoration: BoxDecoration(
                color: const Color(0xff3C2F2F),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      name,
                      style: const TextStyle(color: Colors.white, fontSize: 13),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  GestureDetector(
                    onTap: onAdd,
                    child:  CircleAvatar(
                      radius: 9,
                      backgroundColor:iconbackgroundColor,
                      child: Icon(Icons.add, size: 14, color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // الأبيض راكب فوق البني
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Container(
              height: 65,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: const [
                  BoxShadow(blurRadius: 8, color: Colors.black12),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Image.asset(image, fit: BoxFit.contain, height: 20),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
