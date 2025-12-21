import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:i_store/features/Home/ui/pages/widgets/home_product_widget.dart';
import 'package:i_store/features/Product/bloc/product_bloc.dart';
import 'package:i_store/features/Home/ui/widget/custom_search_bar.dart';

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
    return CustomScrollView(
      slivers: [
        SliverAppBar(
          pinned: true,
          backgroundColor: Colors.white,
          elevation: 0,
          surfaceTintColor: Colors.white,
          scrolledUnderElevation: 0,

          titleSpacing: 8,
          title: GestureDetector(child: const CustomSearchBar(isEnabled: true)),
        ),

        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: HomeProductWidget(isFromSearch: true),
          ),
        ),
      ],
    );
  }
}
