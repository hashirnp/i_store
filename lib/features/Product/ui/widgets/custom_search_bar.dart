import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:i_store/features/Product/bloc/product_bloc.dart';
import 'package:i_store/l10n/l10n.dart';

class CustomSearchBar extends StatefulWidget {
  final bool isEnabled;

  const CustomSearchBar({super.key, required this.isEnabled});

  @override
  State<CustomSearchBar> createState() => _CustomSearchBarState();
}

class _CustomSearchBarState extends State<CustomSearchBar> {
  late final FocusNode _focusNode;
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
    _controller = TextEditingController();

    _requestFocusIfNeeded();
  }

  @override
  void didUpdateWidget(covariant CustomSearchBar oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.isEnabled && !oldWidget.isEnabled) {
      _requestFocusIfNeeded();
    }
  }

  void _requestFocusIfNeeded() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (widget.isEnabled && mounted) {
        _focusNode.requestFocus();
      }
    });
  }

  void _clearSearch() {
    _controller.clear();
    _focusNode.unfocus();

    context.read<ProductBloc>().add(const SearchProducts(query: ''));
  }

  @override
  void dispose() {
    _focusNode.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SearchBar(
      enabled: widget.isEnabled,
      focusNode: _focusNode,
      controller: _controller,
      onChanged: (value) {
        context.read<ProductBloc>().add(SearchProducts(query: value));
      },
      hintText: S.of(context)!.searchProducts,
      padding: const WidgetStatePropertyAll(EdgeInsets.zero),
      shadowColor: WidgetStateColor.transparent,
      leading: const Padding(
        padding: EdgeInsets.symmetric(horizontal: 12),
        child: Icon(CupertinoIcons.search),
      ),
      trailing: [
        IconButton(
          // tooltip: S.of(context)!.clear,
          onPressed: _clearSearch,
          icon: const Icon(Icons.close),
        ),
      ],
      backgroundColor: WidgetStatePropertyAll(Colors.grey.shade200),
      hintStyle: WidgetStatePropertyAll(TextStyle(color: Colors.grey.shade700)),
    );
  }
}
