import 'package:flutter/material.dart';

Widget buildDropdownField({
  required BuildContext context,
  required String labelText,
  required String? value,
  required List<DropdownMenuItem<String>> items,
  required Function(String?) onChanged,
  required bool isLoading,
  required String noDataMessage,
}) {
  return Container(
    height: 52,
    width: MediaQuery.of(context).size.width * 0.9,
    margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(12),
      color: const Color.fromARGB(150, 255, 255, 255),
    ),
    child: Center(
      child: Padding(
        padding: const EdgeInsets.only(top: 8, left: 10, right: 11, bottom: 8),
        child: isLoading
            ? const Center(child: CircularProgressIndicator())
            : Center(
                child: Padding(
                  padding: const EdgeInsets.only(right: 5.5),
                  child: DropdownButtonFormField<String>(
                    value: value != null &&
                            items.any((item) => item.value == value)
                        ? value
                        : null,
                    isExpanded: true,
                    style: const TextStyle(fontSize: 18, color: Colors.black),
                    dropdownColor: const Color.fromARGB(245, 199, 186, 232),
                    decoration: const InputDecoration.collapsed(hintText: ''),
                    icon: const Icon(Icons.keyboard_arrow_down_rounded,
                        color: Colors.white),
                    hint: Text(
                      labelText,
                      style: const TextStyle(fontSize: 18, color: Colors.white),
                    ),
                    items: items.isEmpty
                        ? [
                            DropdownMenuItem(
                              value: null,
                              child: Text(
                                noDataMessage,
                                style: const TextStyle(color: Colors.grey),
                              ),
                            )
                          ]
                        : items,
                    onChanged: items.isNotEmpty ? onChanged : null,
                  ),
                ),
              ),
      ),
    ),
  );
}
