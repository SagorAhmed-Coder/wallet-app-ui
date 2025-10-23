
import 'package:flutter/material.dart';


class my_card extends StatelessWidget {
  final Color ? color;
  final String banance;
  final String cardNumber;
  final String date;
  const my_card({
    super.key, required this.color, required this.banance, required this.cardNumber, required this.date,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 26,vertical: 12),
      child: Container(
        height: 160,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(15),
        ),
        padding: EdgeInsets.all(25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text('Balance',style: TextStyle(
                  color: Colors.white,
                ),),
                Spacer(),
                Text('VISA',style: TextStyle(
                  color: Colors.blueAccent,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),),
              ],
            ),
            const SizedBox(height: 5,),
            Text(banance,style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 30,
              color: Colors.white,
            ),),
            Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(cardNumber,style: TextStyle(
                  color: Colors.white,
                ),),
                Text(date,style: TextStyle(
                  color: Colors.white,
                ),),
              ],
            )
          ],
        ),
      ),
    );
  }
}
