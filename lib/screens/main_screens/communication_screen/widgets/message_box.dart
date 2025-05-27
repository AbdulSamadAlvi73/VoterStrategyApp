import 'package:flutter/material.dart';
import 'package:votestrategy/generic_widgets/textfield/text_field_label.dart';
import 'package:votestrategy/utlis/helper_widgets/add_height.dart';

class MessageBox extends StatefulWidget {
  final TextEditingController messageController;
  const MessageBox({super.key, required this.messageController});

  @override
  State<MessageBox> createState() => _MessageBoxState();
}

class _MessageBoxState extends State<MessageBox> {
  int messageLength = 0;
  int wordLength = 0;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextFieldLabel(
          label: 'Message',
          style: Theme.of(context).textTheme.displayMedium!.copyWith(
            fontSize: 16,
            fontWeight: FontWeight.w400,
          ),
        ),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 8, vertical: 6),
          decoration: BoxDecoration(
            border: Border.all(color: Color(0xffCCCCCC), width: 1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              TextFormField(
                onChanged: (value) {
                  print(value);
                  if (value.length > messageLength) {
                    setState(() {
                      messageLength += 1;
                      final words = value.trim().split(RegExp(r'\s+'));
                      wordLength =
                          words.where((word) => word.isNotEmpty).length;
                    });
                  }

                  if (value.length < messageLength) {
                    setState(() {
                      messageLength -= 1;
                      final words = value.trim().split(RegExp(r'\s+'));
                      wordLength =
                          words.where((word) => word.isNotEmpty).length;
                    });
                  }
                },
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.zero,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.zero,
                  ),
                  hintText: 'Message...',
                ),
                maxLines: 8,
              ),
              Text(
                '${messageLength}/200 words',
                style: Theme.of(context).textTheme.displayMedium!.copyWith(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: Color(0xff777777),
                ),
              ),
            ],
          ),
        ),
        ListTile(
          title: Text(
            '${messageLength} Characters | ${wordLength} Words',
            style: Theme.of(context).textTheme.displayMedium!.copyWith(
              fontSize: 12,
              fontWeight: FontWeight.w400,
              color: Color(0xff777777),
            ),
          ),
          trailing: IconButton(onPressed: (){}, icon: Icon(Icons.delete_outline_outlined, color: Color(0xff777777),)),
        ),
      ],
    );
  }
}
