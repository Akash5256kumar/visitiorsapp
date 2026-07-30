import 'package:flutter/material.dart';
import 'package:visitorapp/Util/app_colors.dart';

class CustomDropdown extends StatefulWidget {
  const CustomDropdown({
    super.key,
    required this.value,
    required this.items,
    required this.hintText,
    required this.onChanged,
    required this.icon,
  });

  final int? value;
  final List<DropdownMenuItem<int>> items;
  final String hintText;
  final ValueChanged<int?> onChanged;
  final Widget icon;

  @override
  State<CustomDropdown> createState() => _CustomDropdownState();
}

class _CustomDropdownState extends State<CustomDropdown> {
  int? _selectedValue;

  @override
  void initState() {
    super.initState();
    _selectedValue = widget.value;
  }

  @override
  void didUpdateWidget(covariant CustomDropdown oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Reset the selected value when the widget's value changes
    if (widget.value != _selectedValue) {
      _selectedValue = widget.value;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Focus(
      onFocusChange: (hasFocus) {
        if (hasFocus) {
          // If the dropdown gets focus, unfocus text fields
          FocusScope.of(context).unfocus();
        }
      },
      child: InputDecorator(
        decoration: InputDecoration(
          hintText: widget.hintText,
          prefixIcon: Padding(
            padding: const EdgeInsets.only(left: 15),
            child: widget.icon,
          ),
          prefixIconConstraints: const BoxConstraints(maxHeight: 40, maxWidth: 40),
          hintStyle: TextStyle(color: Colors.grey.withOpacity(0.6)),
          filled: false,
          fillColor: Colors.white,
          enabledBorder: const UnderlineInputBorder(
            borderSide: BorderSide(color: Colors.grey, width: 2),
          ),
          focusedBorder: const UnderlineInputBorder(
            borderSide: BorderSide(color: Colors.grey, width: 2),
          ),
        ),
        child: DropdownButtonHideUnderline(
          child: DropdownButton<int>(
            value: _selectedValue,
            isExpanded: true,
            hint: Text(
              widget.hintText,
              style: TextStyle(color: Colors.grey.withOpacity(0.6)),
            ),
            icon: const Icon(Icons.arrow_drop_down_outlined, color: AppColors.mainColor),
            iconSize: 24,
            elevation: 16,
            style: const TextStyle(color: Colors.black),
            onChanged: (newValue) {
              // Unfocus text fields
              FocusScope.of(context).unfocus();
              // Call onChanged callback
              widget.onChanged(newValue);
              // Update selected value and rebuild
              setState(() {
                _selectedValue = newValue;
              });
            },
            items: widget.items,
          ),
        ),
      ),
    );
  }
}
