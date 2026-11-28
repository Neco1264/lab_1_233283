import 'package:flutter_test/flutter_test.dart';
import 'package:lab_1_233283/main.dart';

void main() {
  testWidgets('Exam schedule screen displays its title and total', (WidgetTester tester) async {
    await tester.pumpWidget(const ExamScheduleApp());

    expect(find.text('Распоред за испити - 233283'), findsOneWidget);
    expect(find.text('Вкупно испити: 10'), findsOneWidget);
  });
}
