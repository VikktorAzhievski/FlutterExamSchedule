import '../widgets/exam_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/exam.dart';


class ExamListScreen extends StatelessWidget{
  const ExamListScreen({super.key, required this.title});
  final String title;
  @override
  Widget build(BuildContext context) {
      List<Exam> exams = [
        Exam(subject: "Вовед во наука на податоците", dateTime: DateTime(2025, 11, 06, 10, 0), rooms: ["Лаб 117"]),
        Exam(subject: "Обработка на природни јазици", dateTime: DateTime(2025, 11, 08, 12, 0), rooms: ["Лаб 215"]),
        Exam(subject: "Веб програмирање", dateTime: DateTime(2025, 11, 19, 12, 0), rooms: ["Лаб 3", "Лаб 138"]),
        Exam(subject: "Бази на податоци", dateTime: DateTime(2025, 11, 20, 11, 0), rooms: ["Лаб 2"]),
        Exam(subject: "Машинско учење", dateTime: DateTime(2025, 11, 21, 11, 0), rooms: ["Лаб 2"]),
        Exam(subject: "Дискретна математика", dateTime: DateTime(2025, 11, 22, 8, 30), rooms: ["Лаб 13"]),
        Exam(subject: "Компјутерска графика", dateTime: DateTime(2025, 11, 23, 15, 0), rooms: ["Лаб 117"]),
        Exam(subject: "Интернет програмирање на клиентска страна", dateTime: DateTime(2025, 11, 24, 12, 0), rooms: ["Лаб 200ab"]),
        Exam(subject: "Шаблони", dateTime: DateTime(2025, 11, 25, 9, 0), rooms: ["Лаб 3"]),
        Exam(subject: "Структурно порграмирање", dateTime: DateTime(2025, 11, 26, 11, 0), rooms: ["Лаб 117"]),
        Exam(subject: "Електронска и мобилна трговија", dateTime: DateTime(2025, 11, 28, 08, 0), rooms: ["Лаб 12"]),
        Exam(subject: "Порграмирање на видео игри", dateTime: DateTime(2025, 11, 28, 12, 0), rooms: ["Лаб 138"]),
      ];

    exams.sort((a, b) => a.dateTime.compareTo(b.dateTime));

    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        backgroundColor: const Color.fromARGB(255, 161, 237, 110),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: exams.length,
              itemBuilder: (context, index) => ExamCard(exam: exams[index]),
            ),
          ),

          Container(
            padding: const EdgeInsets.all(12),
            color: const Color.fromARGB(255, 170, 230, 80),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.list_alt),
                const SizedBox(width: 6),
                Text(
                  "Вкупно испити: ${exams.length}",
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}