import 'package:familydaily/home01.dart';
import 'package:flutter/material.dart';

class Detail extends StatelessWidget {
  const Detail({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF9F3),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFDF9F3),
        leading: IconButton(
          padding: const EdgeInsets.only(left: 20),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const Home01())
              );
          },
            icon: const Icon(Icons.chevron_left,),),
          actions: [
            IconButton(
              padding: const EdgeInsets.only(right: 20),
              onPressed: () {},
              icon: const Icon(Icons.more_horiz),
            ),
          ]
      ),
      body: SafeArea(child: Padding(padding: EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(
                    width: 2,
                    color: Color(0xFFFEE6B6)
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(50),
                          child: Image.asset('assets/test_mom.png',
                            width: 40,
                            height: 40,
                          ),
                        ),
                        SizedBox(width: 10,),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('엄마', style: TextStyle(fontWeight: FontWeight.bold),),
                            Text('2024.09.26 (토)', style: TextStyle(color: Colors.grey.shade700),),
                            SizedBox(height: 10,),
                          ],
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('오늘 달이 참 예쁘구나!\n날씨가 너무 좋아서 기분 최고'),
                        SizedBox(height: 10,),
                        Image.asset('assets/test_image.jpg'),
                        SizedBox(height: 10,),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('❤️ 아빠, 은채가 좋아합니다',
                              style: TextStyle(
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10,),
              Text('댓글 2', style: TextStyle(fontWeight: FontWeight.bold),),
              SizedBox(height: 10,),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(50),
                    child: Image.asset('assets/test_mom.png',
                      width: 40,
                      height: 40,
                    ),
                  ),
                  SizedBox(width: 10,),
                  Column(
                    children: [
                      Text('엄마', style: TextStyle(fontWeight: FontWeight.bold),),
                    ],
                  ),
                  SizedBox(width: 10,),
                  Transform.translate(
                      offset: const Offset(0, 4),
                      child: Text(
                        '1시간 전',
                        style: TextStyle(
                          fontSize: 10,
                          color: Colors.grey[700],
                        ),
                    ),

                  ),
                ],
              ),
              SizedBox(height: 10,),

            ],
          )
        ),
      ),
    );
  }
}