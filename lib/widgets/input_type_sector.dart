import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class InputTypeSelector extends StatelessWidget {
  final bool notSelector;
  final VoidCallback onTextTap;
  final VoidCallback onUrlTap;

  const InputTypeSelector({
    super.key,
    required this.notSelector,
    required this.onTextTap,
    required this.onUrlTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      // padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: onTextTap,
              child: Container(
                decoration: BoxDecoration(
                  color: notSelector ? Colors.white : Colors.green,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Icon(Icons.text_fields),
                      Text(
                        "create_qr.type_text".tr(),
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: GestureDetector(
              onTap: onUrlTap,
              child: Container(
                decoration: BoxDecoration(
                  color: notSelector ? Colors.green : Colors.white,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    crossAxisAlignment: CrossAxisAlignment.center,

                    children: [
                      const Icon(Icons.link),

                      Text(
                        "create_qr.type_url".tr(),
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
