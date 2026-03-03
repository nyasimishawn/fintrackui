import 'package:flutter/material.dart';
import 'package:fintrack/src/constants/color_constants.dart';

class CustomFilterChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onSelected;
  final IconData? icon;
  final Color? selectedColor;
  final Color? textColor;

  const CustomFilterChip({
    super.key,
    required this.label,
    required this.selected,
    required this.onSelected,
    this.icon,
    this.selectedColor,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final chipSelectedColor = selectedColor ?? AppColors.primary;
    final chipTextColor = textColor ?? AppColors.textPrimary;

    return FilterChip(
      label: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(
              icon,
              size: 16,
              color: selected ? Colors.white : chipTextColor,
            ),
            const SizedBox(width: 4),
          ],
          Text(
            label,
            style: TextStyle(
              color: selected ? Colors.white : chipTextColor,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
      selected: selected,
      onSelected: (_) => onSelected(),
      backgroundColor: theme.cardColor,
      selectedColor: chipSelectedColor,
      checkmarkColor: Colors.white,
      side: BorderSide(
        color: selected ? chipSelectedColor : AppColors.borderLight,
        width: 1,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
    );
  }
}

class FilterChipGroup extends StatefulWidget {
  final List<FilterChipOption> options;
  final List<String> selectedValues;
  final Function(List<String>) onSelectionChanged;
  final bool multiSelect;

  const FilterChipGroup({
    super.key,
    required this.options,
    required this.selectedValues,
    required this.onSelectionChanged,
    this.multiSelect = true,
  });

  @override
  State<FilterChipGroup> createState() => _FilterChipGroupState();
}

class _FilterChipGroupState extends State<FilterChipGroup> {
  void _onChipSelected(String value, bool selected) {
    final newSelection = List<String>.from(widget.selectedValues);

    if (selected) {
      if (widget.multiSelect) {
        newSelection.add(value);
      } else {
        newSelection.clear();
        newSelection.add(value);
      }
    } else {
      newSelection.remove(value);
    }

    widget.onSelectionChanged(newSelection);
  }

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: widget.options.map((option) {
        final isSelected = widget.selectedValues.contains(option.value);

        return CustomFilterChip(
          label: option.label,
          selected: isSelected,
          onSelected: () => _onChipSelected(option.value, !isSelected),
          icon: option.icon,
        );
      }).toList(),
    );
  }
}

class FilterChipOption {
  final String value;
  final String label;
  final IconData? icon;

  const FilterChipOption({
    required this.value,
    required this.label,
    this.icon,
  });
}