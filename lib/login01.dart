import 'package:familydaily/home01.dart';
import 'package:material_ui/material_ui.dart';

class Login01 extends StatelessWidget {
  const Login01({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF9F3),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFDF9F3),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          const verticalPadding = 24.0;
          final horizontalPadding = constraints.maxWidth < 360 ? 16.0 : 24.0;
          final logoHeight =
              (constraints.maxHeight * 0.22).clamp(100.0, 160.0).toDouble();

          return SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: horizontalPadding,
              vertical: verticalPadding,
            ),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: (constraints.maxHeight - verticalPadding * 2)
                    .clamp(0.0, double.infinity)
                    .toDouble(),
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 420),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SizedBox(
                        height: logoHeight,
                        child: Image.asset(
                          'assets/familyDailyLogo.png',
                          fit: BoxFit.contain,
                        ),
                      ),
                      const Center(
                        child: Text(
                          '소중한 사람들과',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                            color: Color(0xFF636363),
                          ),
                        ),
                      ),
                      const SizedBox(height: 5),
                      const Center(
                        child: Text(
                          '오늘 하루를 나눠보세요',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                            color: Color(0xFF636363),
                          ),
                        ),
                      ),
                      const SizedBox(height: 40),
                      const _LoginField(
                        icon: Icons.mail_outline,
                        hint: '이메일을 입력하세요',
                      ),
                      const SizedBox(height: 10),
                      const _LoginField(
                        icon: Icons.lock_outline,
                        hint: '비밀번호를 입력하세요',
                      ),
                      const SizedBox(height: 20),
                      SizedBox(
                        height: 55,
                        child: InkWell(
                          onTap: () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (_) => Home01(),
                              ),
                            );
                          },
                          borderRadius: BorderRadius.circular(30),
                          child: Container(
                            decoration: BoxDecoration(
                              color: const Color(0xFF7DAED3),
                              borderRadius: BorderRadius.circular(30),
                              border: Border.all(
                                width: 2,
                                color: const Color(0xFFF0EDEB),
                              ),
                            ),
                            alignment: Alignment.center,
                            child: const Text(
                              '로그인',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      const Row(
                        children: [
                          Expanded(child: Divider()),
                          SizedBox(width: 10),
                          Text(
                            '또는',
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(width: 10),
                          Expanded(child: Divider()),
                        ],
                      ),
                      const SizedBox(height: 20),
                      Container(
                        height: 55,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(
                            width: 2,
                            color: const Color(0xFFF0EDEB),
                          ),
                        ),
                        alignment: Alignment.center,
                        child: const Text(
                          '회원가입',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      const SizedBox(height: 30),
                      const Center(
                        child: Text(
                          '비밀번호를 잊으셨나요?',
                          style: TextStyle(
                            color: Color(0xFF636363),
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _LoginField extends StatelessWidget {
  const _LoginField({required this.icon, required this.hint});

  final IconData icon;
  final String hint;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 55,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(
          width: 2,
          color: const Color(0xFFF0EDEB),
        ),
      ),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF636363)),
          const SizedBox(width: 15),
          Expanded(
            child: Text(
              hint,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(color: Color(0xFF636363)),
            ),
          ),
        ],
      ),
    );
  }
}
