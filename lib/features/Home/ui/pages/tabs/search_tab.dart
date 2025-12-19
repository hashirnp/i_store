import 'package:flutter/material.dart';
import 'package:i_store/core/widgets/size_widgets.dart';
import 'package:i_store/features/Home/ui/pages/widgets/product_widget.dart';
import 'package:i_store/features/Product/ui/widgets/custom_search_bar.dart';

class SearchTab extends StatelessWidget {
  const SearchTab({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,

          child: Column(
            children: [
              CustomSearchBar(isEnabled: true),
              verticalSpace(12),
              ProductWidget(),
            ],
          ),
        ),
      ),
    );
  }
}
