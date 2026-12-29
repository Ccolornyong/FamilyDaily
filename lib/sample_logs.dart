import 'package:familydaily/log_data.dart';

const sampleLogs = [
  LogData(
    name: '엄마',
    time: '2024.06.01  10:00',
    text: '오늘은 날씨가 정말 좋네\n우리 딸도 좋은 하루 보내길!',
    avatar: 'assets/test_mom.png',
    photo: 'assets/test_image.jpg',
    aspectRatio: 16 / 10,
    likes: 2,
    comments: 2,
  ),
  LogData(
    name: '아빠',
    time: '2024.06.01  09:30',
    text: '오늘은 점심 먹고 산책했어.\n날씨가 좋아서 기분도 좋다!',
    avatar: 'assets/test_dad.png',
    photo: 'assets/test_image.jpg',
    aspectRatio: 1,
    likes: 1,
    comments: 1,
  ),
  LogData(
    name: '딸',
    time: '2024.05.31  18:20',
    text: '오늘 학교에서 재미있는 일이 있었어.\n다음에 가족이랑 같이 이야기하자!',
    avatar: '',
    photo: 'assets/test_image.jpg',
    aspectRatio: 10 / 16,
    likes: 3,
    comments: 2,
  ),
];
