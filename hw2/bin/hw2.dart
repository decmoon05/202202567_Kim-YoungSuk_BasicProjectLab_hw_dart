import 'dart:math';

class Student {
  String name;
  int kor;
  int eng;
  int math;
  double avg = 0.0;

  Student({
    required this.name,
    required this.kor,
    required this.eng,
    required this.math,
  });

  void setAvg() {
    avg = (kor + eng + math) / 3.0;
  }
}

void main() {
  var students = <Student>[];
  var random = Random();

  for (int i = 0; i < 10; i++) {
    var student = Student(
      name: String.fromCharCode(65 + i),
      kor: random.nextInt(100) + 1,
      eng: random.nextInt(100) + 1,
      math: random.nextInt(100) + 1,
    );
    student.setAvg();
    students.add(student);
  }

  print("--- 성적표 (정렬 전) ---");
  print("이름   국어   영어   수학   평균");
  print("-" * 35);

  for (var student in students) {
    String result =
        '${student.name.padLeft(2)} '
        '${student.kor.toString().padLeft(5)} '
        '${student.eng.toString().padLeft(5)} '
        '${student.math.toString().padLeft(5)} '
        '${student.avg.toStringAsFixed(2).padLeft(8)}';
    print(result);
  }

  var sortedStudents = List<Student>.from(students);
  sortedStudents.sort((a, b) => b.avg.compareTo(a.avg));

  print("\n--- 성적표 (평균점수 정렬 후) ---");
  print("이름   국어   영어   수학   평균        비고");
  print("-" * 45);

  for (var student in sortedStudents) {
    String passOrFail = student.avg >= 50.0 ? 'PASS' : 'FAIL';

    String result =
        '${student.name.padLeft(2)} '
        '${student.kor.toString().padLeft(5)} '
        '${student.eng.toString().padLeft(5)} '
        '${student.math.toString().padLeft(5)} '
        '${student.avg.toStringAsFixed(2).padLeft(8)}   '
        '${passOrFail.padLeft(5)}';
    print(result);
  }
}