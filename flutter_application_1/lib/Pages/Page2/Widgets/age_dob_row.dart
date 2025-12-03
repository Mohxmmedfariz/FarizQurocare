import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AgeDobRow extends StatelessWidget {
  final TextEditingController ddController;
  final TextEditingController mmController;
  final TextEditingController yyController;

  final FocusNode ddNode;
  final FocusNode mmNode;
  final FocusNode yyNode;

  final VoidCallback onOpenCalendar;
  final VoidCallback onNext;

  const AgeDobRow({
    super.key,
    required this.ddController,
    required this.mmController,
    required this.yyController,
    required this.ddNode,
    required this.mmNode,
    required this.yyNode,
    required this.onOpenCalendar,
    required this.onNext,
  });

  InputDecoration small(String hint) => InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Color(0xFF9C9C9C)),
        filled: true,
        fillColor: const Color(0xFFF7F7F7),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 18,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(
            color: Color(0xFFCCCCCC),
            width: 1.0,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(
            color: Color(0xFF2F24A5),
            width: 1.2,
          ),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: const [
            Text(
              'Date',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            Text(
              'Month',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            Text(
              'Year',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(width: 30),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: ddController,
                focusNode: ddNode,
                textInputAction: TextInputAction.next,
                onSubmitted: (_) {
                  if (ddController.text.isNotEmpty &&
                      ddController.text.length == 1) {
                    ddController.text = ddController.text.padLeft(2, '0');
                  }
                  FocusScope.of(context).requestFocus(mmNode);
                },
                decoration: small('DD'),
                keyboardType: TextInputType.number,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                ],
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: TextField(
                controller: mmController,
                focusNode: mmNode,
                textInputAction: TextInputAction.next,
                onSubmitted: (_) {
                  if (mmController.text.isNotEmpty &&
                      mmController.text.length == 1) {
                    mmController.text = mmController.text.padLeft(2, '0');
                  }
                  FocusScope.of(context).requestFocus(yyNode);
                },
                decoration: small('MM'),
                keyboardType: TextInputType.number,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                ],
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: TextField(
                controller: yyController,
                focusNode: yyNode,
                textInputAction: TextInputAction.done,
                onSubmitted: (_) {
                  if (yyController.text.length == 4) {
                    onNext();
                  }
                },
                decoration: small('YYYY'),
                keyboardType: TextInputType.number,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(4),
                ],
              ),
            ),
            const SizedBox(width: 8),
            GestureDetector(
              onTap: onOpenCalendar,
              child: Container(
                width: 46,
                height: 54,
                decoration: BoxDecoration(
                  color: const Color(0xFFF7F7F7),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: const Color(0xFFCCCCCC),
                    width: 1.0,
                  ),
                ),
                child: const Icon(Icons.calendar_today),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
