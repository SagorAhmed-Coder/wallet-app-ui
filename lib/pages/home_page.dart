import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:wallet_app/pages/visa_card.dart';


class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  final controller = PageController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      floatingActionButton: FloatingActionButton(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(59),
        ),
        backgroundColor: Colors.pink,
          child: Icon(Icons.monetization_on,color: Colors.white,),
          onPressed: (){}),
      bottomNavigationBar: BottomAppBar(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            IconButton(onPressed: (){}, icon: Icon(Icons.home,size: 40,color: Colors.pink[400],)),
            IconButton(onPressed: (){}, icon: Icon(Icons.settings,size: 30,color: Colors.grey,)),
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25,vertical: 12),
              child: Row(
                children: [
                  Text('My',style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 30,
                  ),),
                  SizedBox(width: 5,),
                  Text('Cards',style: TextStyle(
                    fontSize: 30,
                  ),),
                  Spacer(),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.grey[400],
                      shape: BoxShape.circle,
                    ),
                      padding: EdgeInsets.all(5),
                      child: Icon(Icons.add)),
                ],
              ),
            ),

            //card
            Container(
              height: 190,
              child: PageView(
                controller: controller,
                scrollDirection: Axis.horizontal,
                children: [
                  my_card(
                    color: Colors.deepPurple[400],
                    banance: '\$352.523',
                    cardNumber: '**** 5326',
                    date: '10/25',
                  ),
                  my_card(
                    color: Colors.blue[600],
                    banance: '\$762.374',
                    cardNumber: '**** 6323',
                    date: '33/77',
                  ),
                  my_card(
                    color: Colors.red[400],
                    banance: '\$352.523',
                    cardNumber: '**** 5326',
                    date: '10/25',
                  ),
                ],
              ),
            ),
            Center(
              child: SmoothPageIndicator(
                  controller: controller, count: 3,
                effect: ExpandingDotsEffect(
                   activeDotColor: Colors.blue,
                ),
              ),
            ),
            const SizedBox(height: 12,),
            //horizontal list view
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25,vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  my_button(
                    title: 'Send',
                    img: 'asset/send.png',
                  ),
                  my_button(
                    title: 'Tax-Credit',
                    img: 'asset/tax-credit.png',
                  ),
                  my_button(
                    title: 'pay bill',
                    img: 'asset/mobile-banking.png',
                  ),
                  my_button(
                    title: 'world health',
                    img: 'asset/vert.png',
                  ),
                ],
              ),
            ),
            const SizedBox(height: 15,),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 35,vertical: 10),
              child: Text('Popular Services',style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
              ),),
            ),
            Column(
              children: [
               my_last_card(
                 img: 'asset/vert.png',
                 title: "World Helth",
                 subtitle: 'Health organization in the word',
               ),
                my_last_card(
                  img: 'asset/tax-credit.png',
                  title: "Tax Creadit",
                  subtitle: 'Compleate your tax with us',
                ),
                my_last_card(
                  img: 'asset/mobile-banking.png',
                  title: "Mobial banking",
                  subtitle: 'Mobile bank services',
                ),

              ],
            )

          ],
        ),
      ),

    );
  }
}

class my_last_card extends StatelessWidget {
  final String img;
  final String title;
  final String subtitle;
  const my_last_card({
    super.key, required this.img, required this.title, required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: ListTile(
        leading: Container(
          height: 80,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
          ),
            padding: EdgeInsets.all(5),
            child: Image.asset(img)),
        title: Text(title,style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 20,
        ),),
        subtitle: Text(subtitle,style: TextStyle(
          color: Colors.grey,
        ),),
        trailing: Icon(Icons.arrow_forward_sharp),
      ),
    );
  }
}

class my_button extends StatelessWidget {
  final String img;
  final String title;
  const my_button({
    super.key, required this.img, required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 70,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
          ),
          padding: EdgeInsets.all(12),
          child: Image.asset(img),
        ),
        SizedBox(height: 2,),
        Text(title,style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 15,
        ),),
      ],
    );
  }
}

