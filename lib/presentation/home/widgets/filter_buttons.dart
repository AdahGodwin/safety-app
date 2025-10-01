import 'package:flutter/material.dart';

class FilterButtons extends StatelessWidget {
  final List<String> filters;
  final Function(String filter) onSelected;
  final String selectedFilter;

  const FilterButtons({
    super.key,
    required this.filters,
    required this.onSelected,
    required this.selectedFilter,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 24),
        itemCount: filters.length,
        itemBuilder: (context, index) {
          final filter = filters[index];
          final isSelected = selectedFilter == filter;

          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: FilterChip(
              visualDensity: VisualDensity.compact,
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(50),
                side: BorderSide(width: 1, color: Colors.black),
              ),
              label: Text(filter),
              selected: isSelected,
              onSelected: (selected) {
                onSelected(filter);
              },
              selectedColor: Colors.black,
              labelStyle: TextStyle(
                color: isSelected ? Colors.white : Colors.black,
              ),
              showCheckmark: false,
            ),
          );
        },
      ),
    );
  }
}
