import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:i_store/features/Home/bloc/home_bloc.dart';
import 'package:i_store/features/Home/ui/pages/widgets/home_product_widget.dart';
import 'package:i_store/features/Home/ui/widget/custom_search_bar.dart';

class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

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
          title: GestureDetector(
            onTap: () => context.read<HomeBloc>().add(NavigateToPage(index: 1)),
            child: const CustomSearchBar(isEnabled: false),
          ),
        ),

        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: HomeProductWidget(isFromSearch: false),
          ),
        ),
      ],
    );
  }
}
