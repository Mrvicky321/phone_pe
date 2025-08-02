import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:cupertino_icons/cupertino_icons.dart';

import 'models/slider_model.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xff230543),
        leading: Padding(
          padding: const EdgeInsets.all(9.0),
          child: FloatingActionButton(
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10)
            ),
            backgroundColor: Color(0xffd5b009),
            onPressed: () {

            },
            child: Text("V", style: TextStyle( color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),),
          ),
        ),
        actions: [
          IconButton(onPressed: () {

          }, icon: Icon(Icons.question_mark, color: Colors.white,))
        ],
      ),

      body: ListView(
        children: [
          Container(
            height: 200,
            color: Color(0xff230543),
            child: Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Column(

                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Column(
                         crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Pick stocks like experts", style: TextStyle(color: Colors.grey, fontSize: 15, fontWeight: FontWeight.bold),textDirection: TextDirection.ltr,),
                          SizedBox(height: 0,),
                          Text("Make data-driven\ninvestments", style: TextStyle(color: Colors.white, fontSize: 25, fontWeight: FontWeight.bold),textDirection: TextDirection.ltr,),
                          SizedBox(height: 0,),
                          Row(
                            children: [
                              Text("Open Free A/C", style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.bold),textDirection: TextDirection.ltr,),
                              IconButton(onPressed: () {
                              }, icon: Icon(Icons.arrow_circle_right_rounded,color: Colors.white,))
                            ],
                          ),
                        ],
                      ),
                      Image.asset("images/sharemarket.png", width: 120,),
                    ],
                  ),

                  Text("Investments in secuities market are subject to market risk all the related\ndocument carefully before investing Visit https://share.market/", style: TextStyle(color:Colors.white54, fontSize: 10, fontWeight: FontWeight.bold),textDirection: TextDirection.ltr,),
                ],
              ),
            ),


          ),
          SizedBox(height: 10,),
          Column(

            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 10),
                child: Text("Money Transfer", style: TextStyle(fontWeight: FontWeight.bold),),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Column(
                      children: [
                        CircleAvatar(
                          radius: 30,
                          backgroundColor: Color(0xff670fc5),
                          child: Icon(Icons.call, color: Colors.white,),
                        ),
                        SizedBox(height: 10,),
                        Text("To Mobile\nNumber", textAlign: TextAlign.center, style: TextStyle(fontSize: 13),)
                      ],
                    ),
                    Column(
                      children: [
                        CircleAvatar(
                          radius: 30,
                          backgroundColor: Color(0xff670fc5),
                          child: Icon(Icons.account_balance, color: Colors.white,),
                        ),
                        SizedBox(height: 10,),
                        Text("To Bank &\nSelf A/c", textAlign: TextAlign.center, style: TextStyle(fontSize: 13),)
                      ],
                    ),

                    Column(
                      children: [
                        CircleAvatar(
                          radius: 30,
                          backgroundColor: Color(0xff670fc5),
                          child: Icon(Icons.sensor_occupied_outlined, color: Colors.white,),
                        ),
                        SizedBox(height: 10,),
                        Text("Refer & Get\nUpto ₹200", textAlign: TextAlign.center, style: TextStyle(fontSize: 13),)
                      ],
                    ),
                    Column(
                      children: [
                        CircleAvatar(
                          radius: 30,
                          backgroundColor: Color(0xff670fc5),
                          child: Icon(Icons.currency_rupee, color: Colors.white,),
                        ),
                        SizedBox(height: 10,),
                        Text("Check\nBalance", textAlign: TextAlign.center, style: TextStyle(fontSize: 13),)
                      ],
                    ),
                  ],
                ),
              )
            ],
          ),
          Container(
            margin: EdgeInsets.all(15),
            padding: EdgeInsets.all(15),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: Color(0xfff6f6f6),
                border: Border.all(width: 0.1, color: Colors.grey)
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Recharge & Bills", style: TextStyle(fontWeight: FontWeight.bold),),
                      Text("View All", style: TextStyle(fontWeight: FontWeight.bold),),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Column(
                        children: [
                          CircleAvatar(
                            radius: 30,
                            backgroundColor: Colors.white,
                            child: Icon(Icons.mobile_screen_share_rounded, color: Color(0xff670fc5),),
                          ),
                          SizedBox(height: 10,),
                          Text("Recharge", textAlign: TextAlign.center, style: TextStyle(fontSize: 13),)
                        ],
                      ),
                      Column(
                        children: [
                          CircleAvatar(
                            backgroundColor: Colors.white,
                            radius: 30,
                            child: Icon(Icons.home_outlined, color: Color(0xff670fc5),),
                          ),
                          SizedBox(height: 10,),
                          Text("Rent", textAlign: TextAlign.center, style: TextStyle(fontSize: 13),)
                        ],
                      ),

                      Column(
                        children: [
                          CircleAvatar(
                            backgroundColor: Colors.white,
                            radius: 30,
                            child: Icon(Icons.lightbulb_outline_rounded, color: Color(0xff670fc5),),
                          ),
                          SizedBox(height: 10,),
                          Text("Electricity", textAlign: TextAlign.center, style: TextStyle(fontSize: 13),)
                        ],
                      ),
                      Column(
                        children: [
                          CircleAvatar(
                            backgroundColor: Colors.white,
                            radius: 30,
                            child: Icon(Icons.currency_rupee, color: Color(0xff670fc5),),
                          ),
                          SizedBox(height: 10,),
                          Text("Loan EMI", textAlign: TextAlign.center, style: TextStyle(fontSize: 13),)
                        ],
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),



          Expanded(
              child: GridView.builder(
              padding: EdgeInsets.all(10),
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 1.8
              ),
              itemCount: userList.length,
              itemBuilder: (context, index) {
                final user = userList[index];

                return Container(

                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: Color(0xffF4F4F4FF),
                      border: Border.all(width: 0.1, color: Colors.grey)
                  ),
                  child: Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(user.text, style: TextStyle(fontWeight: FontWeight.bold),),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Expanded(child: Image.network(user.imageUrl,)),
                        ],
                      )
                    ],
                  ),
                );
              },),
          )

        ],
      ),
    );
  }
}


