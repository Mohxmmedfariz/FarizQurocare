import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class NameForm extends StatelessWidget {
  final TextEditingController firstController;
  final TextEditingController lastController;
  final FocusNode firstNode;
  final FocusNode lastNode;
  final VoidCallback onNext;

  const NameForm({
    super.key,
    required this.firstController,
    required this.lastController,
    required this.firstNode,
    required this.lastNode,
    required this.onNext,
  });

  InputDecoration _field() => InputDecoration(
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 18,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(
            color: Colors.black87,
            width: 1.4,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(
            color: Color(0xFF2F24A5),
            width: 1.6,
          ),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'First Name',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 10),
        TextField(
          controller: firstController,
          focusNode: firstNode,
          textInputAction: TextInputAction.next,
          onSubmitted: (_) =>
              FocusScope.of(context).requestFocus(lastNode),
          decoration: _field(),
          inputFormatters: [
            FilteringTextInputFormatter.allow(
              RegExp(r"[a-zA-Z\s\.'’-]+"),
            ),
          ],
        ),
        const SizedBox(height: 22),
        const Text(
          'Last Name',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 10),
        TextField(
          controller: lastController,
          focusNode: lastNode,
          textInputAction: TextInputAction.done,
          onSubmitted: (_) => onNext(),
          decoration: _field(),
          inputFormatters: [
            FilteringTextInputFormatter.allow(
              RegExp(r"[a-zA-Z\s\.'’-]+"),
            ),
          ],
        ),
      ],
    );
  }
}
