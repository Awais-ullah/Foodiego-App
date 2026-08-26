import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// A tappable/typeable search field used at the top of the Home Screen.
/// onTap is provided in case you later want to push a dedicated search
/// screen instead of searching inline — for now it filters inline.
class SearchBarWidget extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String> onChanged;

  const SearchBarWidget({
    super.key,
    required this.controller,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      onChanged: onChanged,
      style: const TextStyle(fontSize: 15),
      decoration: InputDecoration(
        hintText: 'Search food or restaurant...',
        prefixIcon: const Icon(Icons.search_rounded, color: AppColors.textHint),
        suffixIcon: controller.text.isNotEmpty
            ? IconButton(
          icon: const Icon(Icons.close_rounded, color: AppColors.textHint),
          onPressed: () {
            controller.clear();
            onChanged('');
          },
        )
            : null,
      ),
    );
  }
}