import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:i_store/core/widgets/size_widgets.dart';
import 'package:i_store/features/Home/ui/pages/widgets/product_widget.dart';
import 'package:i_store/features/Product/bloc/product_bloc.dart';
import 'package:i_store/features/Product/ui/widgets/custom_search_bar.dart';

class SearchTab extends StatefulWidget {
  const SearchTab({super.key});

  @override
  State<SearchTab> createState() => _SearchTabState();
}

class _SearchTabState extends State<SearchTab> {
  @override
  void initState() {
    super.initState();
    context.read<ProductBloc>().add(ResetSearch());
  }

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
              ProductWidget(isFromSearch: true),
            ],
          ),
        ),
      ),
    );
  }
}
