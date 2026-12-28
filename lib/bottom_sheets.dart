import 'package:material_ui/material_ui.dart';

// ─────────────────────────────────────────────
// 공통: 아래에서 올라오는 창 띄우기
// ─────────────────────────────────────────────
void showAppBottomSheet(BuildContext context, Widget sheet) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true, // 화면 절반 이상 올라갈 수 있게 허용
    useSafeArea: true, // 상태바 아래까지만 올라오게
    backgroundColor: Colors.transparent, // 둥근 모서리를 직접 그리기 위해 투명 처리
    builder: (context) => sheet,
  );
}

// 댓글창 띄우기
void showCommentSheet(BuildContext context) {
  showAppBottomSheet(context, const CommentSheet());
}

// 좋아요 누른 사람 목록 띄우기
void showLikeSheet(BuildContext context) {
  showAppBottomSheet(context, const LikeSheet());
}

// ─────────────────────────────────────────────
// 공통: 창의 틀 (손잡이 + 제목 + 목록 + 아래 영역)
// ─────────────────────────────────────────────
class AppSheetFrame extends StatelessWidget {
  const AppSheetFrame({
    super.key,
    required this.title,
    required this.itemCount,
    required this.itemBuilder,
    this.bottom,
  });

  final String title; // 창 맨 위 제목
  final int itemCount; // 목록 개수
  final Widget Function(BuildContext context, int index) itemBuilder; // 목록 한 줄 모양
  final Widget? bottom; // 맨 아래 고정 영역 (댓글 입력창 등). 없으면 생략

  @override
  Widget build(BuildContext context) {
    return Padding(
      // 키보드가 올라오면 그만큼 창도 위로 밀어 올림
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.6, // 처음 높이: 화면의 60%
        minChildSize: 0.4, // 이보다 내리면 닫힘
        maxChildSize: 0.95, // 끝까지 끌어올렸을 때
        builder: (context, scrollController) {
          return Container(
            decoration: const BoxDecoration(
              color: Color(0xFFFDF9F3),
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            child: Column(
              children: [
                // 손잡이
                Container(
                  margin: const EdgeInsets.only(top: 10, bottom: 8),
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: const Color(0xFFBDBDBD),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                const Divider(height: 1, color: Color(0xFFFEE6B6)),

                // 목록
                Expanded(
                  child: ListView.builder(
                    controller: scrollController, // 목록을 끌어도 창이 같이 움직이게
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    itemCount: itemCount,
                    itemBuilder: itemBuilder,
                  ),
                ),

                // 아래 고정 영역 (있을 때만)
                if (bottom != null) ...[
                  const Divider(height: 1, color: Color(0xFFFEE6B6)),
                  SafeArea(top: false, child: bottom!),
                ],
              ],
            ),
          );
        },
      ),
    );
  }
}

// 공통: 동그란 프로필 사진 (이미지가 없으면 사람 아이콘)
class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({super.key, required this.image});

  final String image;

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: 18,
      backgroundColor: const Color(0xFFFEE6B6),
      backgroundImage: image.isEmpty ? null : AssetImage(image),
      child: image.isEmpty ? const Icon(Icons.person, size: 20, color: Colors.white) : null,
    );
  }
}

// ─────────────────────────────────────────────
// 댓글창
// ─────────────────────────────────────────────
class CommentSheet extends StatefulWidget {
  const CommentSheet({super.key});

  @override
  State<CommentSheet> createState() => _CommentSheetState();
}

class _CommentSheetState extends State<CommentSheet> {
  final TextEditingController _controller = TextEditingController();

  // 임시 댓글 데이터 (나중에 서버/DB 데이터로 교체)
  final List<Map<String, String>> _comments = [
    {'name': '아빠', 'image': 'assets/test_dad.png', 'text': '사진 너무 예쁘다! 오늘도 화이팅 💪'},
    {'name': '엄마', 'image': 'assets/test_mom.png', 'text': '딸~ 점심 꼭 챙겨 먹어!'},
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    setState(() {
      _comments.add({'name': '나', 'image': '', 'text': text});
    });
    _controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    return AppSheetFrame(
      title: '댓글',
      itemCount: _comments.length,
      itemBuilder: (context, index) {
        final comment = _comments[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ProfileAvatar(image: comment['image']!),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(comment['name']!, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 2),
                    Text(comment['text']!, style: const TextStyle(fontSize: 14, color: Color(0xFF4F4F4F))),
                  ],
                ),
              ),
            ],
          ),
        );
      },
      // 댓글 입력창
      bottom: Padding(
        padding: const EdgeInsets.fromLTRB(20, 8, 8, 8),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: _controller,
                decoration: const InputDecoration(
                  hintText: '댓글 달기...',
                  border: InputBorder.none,
                ),
                onSubmitted: (_) => _submit(),
              ),
            ),
            TextButton(
              onPressed: _submit,
              child: const Text('게시', style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// 좋아요 누른 사람 목록
// ─────────────────────────────────────────────
class LikeSheet extends StatelessWidget {
  const LikeSheet({super.key});

  // 임시 좋아요 데이터 (나중에 서버/DB 데이터로 교체)
  static const List<Map<String, String>> _likes = [
    {'name': '엄마', 'image': 'assets/test_mom.png'},
    {'name': '아빠', 'image': 'assets/test_dad.png'},
  ];

  @override
  Widget build(BuildContext context) {
    return AppSheetFrame(
      title: '좋아요',
      itemCount: _likes.length,
      itemBuilder: (context, index) {
        final like = _likes[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: Row(
            children: [
              ProfileAvatar(image: like['image']!),
              const SizedBox(width: 10),
              Expanded(
                child: Text(like['name']!, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
              ),
              const Text('❤️', style: TextStyle(fontSize: 14)),
            ],
          ),
        );
      },
      // bottom 없음 → 입력창 없이 목록만
    );
  }
}
