import 'package:familydaily/bottom_sheets.dart';
import 'package:familydaily/log_data.dart';
import 'package:material_ui/material_ui.dart';

class LogCard extends StatelessWidget {
  const LogCard({super.key, required this.log});

  final LogData log;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.88),
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: const Color(0xFFF1DFC2)),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF6F5638).withValues(alpha: 0.07),
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(22),
                child: log.avatar.isEmpty
                    ? const CircleAvatar(
                        radius: 22,
                        backgroundColor: Color(0xFFFEE6B6),
                        child: Icon(Icons.person, color: Colors.white),
                      )
                    : Image.asset(
                        log.avatar,
                        width: 44,
                        height: 44,
                        fit: BoxFit.cover,
                      ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    log.name,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    log.time,
                    style: const TextStyle(
                      fontSize: 11,
                      color: Color(0xFF9A938A),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 14),
          ClipRRect(
            borderRadius: BorderRadius.circular(5),
            child: log.aspectRatio == null
                ? SizedBox(
                    width: double.infinity,
                    child: Image.asset(log.photo),
                  )
                : AspectRatio(
                    aspectRatio: log.aspectRatio!,
                    child: Image.asset(log.photo, fit: BoxFit.cover),
                  ),
          ),
          const SizedBox(height: 14),
          Text(
            log.text,
            style: const TextStyle(
              fontSize: 14,
              height: 1.55,
              color: Color(0xFF48423D),
            ),
          ),
          const SizedBox(height: 14),
          const Divider(height: 1, color: Color(0xFFF2E7D8)),
          const SizedBox(height: 6),
          Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () => showLikeSheet(context),
                  behavior: HitTestBehavior.opaque,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Text(
                      '❤️  ${log.likes}',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF635B55),
                      ),
                    ),
                  ),
                ),
              ),
              GestureDetector(
                onTap: () => showCommentSheet(context),
                behavior: HitTestBehavior.opaque,
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.chat_bubble_outline_rounded,
                        size: 17,
                        color: Color(0xFF776D65),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        '댓글 ${log.comments}',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF635B55),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
