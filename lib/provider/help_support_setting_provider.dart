import 'package:get/get.dart';

class HelpSupportSettingProvider extends GetxController {
  List<FAQqueston> faqQuestionList = [
    FAQqueston(question: 'How do I register to vote?', answer: 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s'),
    FAQqueston(question: 'What are the requirements to vote?', answer: 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s'),
    FAQqueston(question: 'How do I update my voter registration?', answer: 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s'),
  ];

  FAQqueston? _selectedQuestion;
  FAQqueston? get selectedQuestion => _selectedQuestion;

  showAnswer(int index) {
    if (_selectedQuestion != null) {
      if (_selectedQuestion == faqQuestionList[index]) {
        _selectedQuestion = null;
      } else {
        _selectedQuestion = faqQuestionList[index];
      }
    } else {
      _selectedQuestion = faqQuestionList[index];
    }
    update();
  }
}

class FAQqueston {
  String question = '';
  String answer = '';
  FAQqueston({required this.question, required this.answer});
}
