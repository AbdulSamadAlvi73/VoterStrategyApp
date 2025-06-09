import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:votestrategy/constant/design_const.dart';
import 'package:votestrategy/provider/help_support_setting_provider.dart';

class FaqQuestionBox extends StatefulWidget {
  final int index;
  const FaqQuestionBox({super.key, required this.index});

  @override
  State<FaqQuestionBox> createState() => _FaqQuestionBoxState();
}

class _FaqQuestionBoxState extends State<FaqQuestionBox> {
  @override
  Widget build(BuildContext context) {
    return GetBuilder<HelpSupportSettingProvider>(
      builder: (val) {
        FAQqueston faqQuestion = val.faqQuestionList[widget.index];
        return Column(
          children: [
            GestureDetector(
              onTap: () {
                val.showAnswer(widget.index);
              },
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 8),
                margin: EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: DesignConst.kGreyBorderColor,
                    width: 1,
                  ),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(
                    faqQuestion.question,
                    style: Theme.of(context).textTheme.displayLarge!.copyWith(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  trailing: val.selectedQuestion == faqQuestion  ? Icon(Icons.keyboard_arrow_up_sharp) : Icon(Icons.keyboard_arrow_down_sharp),
                ),
              ),
            ),
            AnimatedContainer(
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: 26),
              height: val.selectedQuestion == faqQuestion ? 100 : 0,
              duration: Duration(milliseconds: 600),
              child: Center(
                child: Text(
                  faqQuestion.answer,
                  style: Theme.of(context).textTheme.displayLarge!.copyWith(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
