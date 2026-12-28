import 'package:familydaily/bottom_sheets.dart';
import 'package:material_ui/material_ui.dart';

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
              Navigator.pop(context);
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
      body: SafeArea(child: SingleChildScrollView(
        child: Padding(padding: EdgeInsets.symmetric(horizontal: 20),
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
                        Image.asset('assets/test_mom.png', width: 50,),
                        SizedBox(width: 10,),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("엄마", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),),
                            SizedBox(width: 10,),
                            Text("2024. 06. 01 (월)", style: TextStyle(fontSize: 14, color: Color(0xFFBDBDBD)),),
                            ], 
                        ),
                      ],
                    ),
                    SizedBox(height: 10,),
                    Text("오늘 날씨가 정말 좋네☀️\n우리 딸도 좋은 하루 보내길!", style: TextStyle(fontSize: 16, color: Color(0xFF4F4F4F)),),
                    SizedBox(height: 10,),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.asset('assets/test_image.jpg',
                      width: double.infinity,
                      height: 400,
                      fit: BoxFit.cover
                      ),
                    ),
                      ],
                    ),
                    SizedBox(height: 10,),
                    Row(
                      children: [
                        InkWell(
                          onTap: () => showLikeSheet(context),
                          borderRadius: BorderRadius.circular(50),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text('❤️ 좋아요 2개', style: TextStyle(fontSize: 14, color: Colors.black, fontWeight: FontWeight.w500),),
                              ],
                            ),
                          ),
                        ),
                        Spacer(),
                        InkWell(
                          onTap: () => showCommentSheet(context),
                          borderRadius: BorderRadius.circular(50),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                SizedBox(width: 4,),
                                Text("댓글 2", style: TextStyle(fontSize: 14, color: Colors.black, fontWeight: FontWeight.bold),),
                                Icon(Icons.chevron_right, size: 20, color: Colors.black,),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          )
        ),
      ),
      ),
    );
  }
}
