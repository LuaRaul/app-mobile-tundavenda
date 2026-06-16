import 'package:flutter/material.dart';

class ReportCategoryTabs extends StatelessWidget {
  final List<String> categories;

  final String selectedCategory;

  final ValueChanged<String> onChanged;

  final Map<String, int>? counts;

  const ReportCategoryTabs({
    super.key,
    required this.categories,
    required this.selectedCategory,
    required this.onChanged,
    this.counts,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48,

      child: ListView.separated(
        scrollDirection: Axis.horizontal,

        itemCount: categories.length,

        separatorBuilder: (_, __) => const SizedBox(width: 10),

        itemBuilder: (context, index) {
          final category = categories[index];

          final isSelected = category == selectedCategory;

          final count = counts?[category] ?? 0;

          return InkWell(
            onTap: () {
              onChanged(category);
            },

            borderRadius: BorderRadius.circular(14),

            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),

              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),

              decoration: BoxDecoration(
                color: isSelected ? const Color(0xFF2563EB) : Colors.white,

                borderRadius: BorderRadius.circular(14),

                border: Border.all(
                  color: isSelected
                      ? const Color(0xFF2563EB)
                      : const Color(0xFFE5E7EB),
                ),

                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(.03),

                    blurRadius: 8,

                    offset: const Offset(0, 2),
                  ),
                ],
              ),

              child: Row(
                mainAxisSize: MainAxisSize.min,

                children: [
                  Text(
                    category,

                    style: TextStyle(
                      fontSize: 14,

                      fontWeight: FontWeight.w600,

                      color: isSelected
                          ? Colors.white
                          : const Color(0xFF374151),
                    ),
                  ),

                  const SizedBox(width: 6),

                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 2,
                    ),

                    decoration: BoxDecoration(
                      color: isSelected
                          ? Colors.white.withOpacity(.25)
                          : const Color(0xFFF3F4F6),

                      borderRadius: BorderRadius.circular(12),
                    ),

                    child: Text(
                      count.toString(),

                      style: TextStyle(
                        fontSize: 12,

                        fontWeight: FontWeight.bold,

                        color: isSelected
                            ? Colors.white
                            : const Color(0xFF6B7280),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
