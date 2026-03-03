import 'package:flutter/material.dart';
import 'package:fintrack/src/constants/color_constants.dart';

class CustomSearchBar extends StatefulWidget {
  final String hintText;
  final Function(String) onSearch;
  final Function()? onClear;
  final bool autoFocus;
  final TextInputType keyboardType;
  final TextInputAction textInputAction;

  const CustomSearchBar({
    super.key,
    this.hintText = 'Search...',
    required this.onSearch,
    this.onClear,
    this.autoFocus = false,
    this.keyboardType = TextInputType.text,
    this.textInputAction = TextInputAction.search,
  });

  @override
  State<CustomSearchBar> createState() => _CustomSearchBarState();
}

class _CustomSearchBarState extends State<CustomSearchBar> {
  final _controller = TextEditingController();
  final _focusNode = FocusNode();

  bool _hasText = false;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_onTextChanged);
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _onTextChanged() {
    setState(() {
      _hasText = _controller.text.isNotEmpty;
    });
    widget.onSearch(_controller.text);
  }

  void _clearText() {
    _controller.clear();
    widget.onClear?.call();
    _focusNode.requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.borderLight),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: TextField(
        controller: _controller,
        focusNode: _focusNode,
        autofocus: widget.autoFocus,
        keyboardType: widget.keyboardType,
        textInputAction: widget.textInputAction,
        decoration: InputDecoration(
          hintText: widget.hintText,
          border: InputBorder.none,
          prefixIcon: const Icon(Icons.search, size: 20),
          suffixIcon: _hasText
              ? IconButton(
            icon: const Icon(Icons.clear, size: 20),
            onPressed: _clearText,
          )
              : null,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        ),
        onSubmitted: (value) {
          widget.onSearch(value);
          _focusNode.unfocus();
        },
      ),
    );
  }
}

class SearchBarWithFilters extends StatelessWidget {
  final String hintText;
  final Function(String) onSearch;
  final Function() onFilter;
  final bool hasActiveFilters;

  const SearchBarWithFilters({
    super.key,
    this.hintText = 'Search...',
    required this.onSearch,
    required this.onFilter,
    this.hasActiveFilters = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: CustomSearchBar(
            hintText: hintText,
            onSearch: onSearch,
          ),
        ),
        const SizedBox(width: 8),
        Container(
          decoration: BoxDecoration(
            color: hasActiveFilters ? AppColors.primary : Theme.of(context).cardColor,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: hasActiveFilters ? AppColors.primary : AppColors.borderLight,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: IconButton(
            icon: Icon(
              Icons.filter_list,
              color: hasActiveFilters ? Colors.white : AppColors.textSecondary,
              size: 20,
            ),
            onPressed: onFilter,
          ),
        ),
      ],
    );
  }
}