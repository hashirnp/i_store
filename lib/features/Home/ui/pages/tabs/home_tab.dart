import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:i_store/core/widgets/size_widgets.dart';
import 'package:i_store/features/Home/bloc/home_bloc.dart';
import 'package:i_store/features/Home/ui/pages/widgets/product_widget.dart';
import 'package:i_store/features/Product/ui/widgets/custom_search_bar.dart';

class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,

          child: Column(
            children: [
              GestureDetector(
                onTap: () =>
                    context.read<HomeBloc>().add(NavigateToPage(index: 1)),
                child: CustomSearchBar(isEnabled: false),
              ),
              verticalSpace(12),
              ProductWidget(isFromSearch: false,),
            ],
          ),
        ),
      ),
    );
  }
}
