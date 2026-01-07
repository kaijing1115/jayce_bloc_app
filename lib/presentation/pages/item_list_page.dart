import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jayce_app/bloc/item/item_bloc.dart';
import 'package:jayce_app/bloc/pagination/pagination_event.dart';
import 'package:jayce_app/bloc/pagination/pagination_state.dart';
import 'package:jayce_app/data/enums/pagination_status_enum.dart';
import 'package:jayce_app/data/models/item_model.dart';
import 'package:jayce_app/presentation/widgets/custom_button.dart';
import 'package:jayce_app/presentation/widgets/custom_text_field.dart';
import 'package:jayce_app/presentation/widgets/item_list_tile.dart';

class ItemListPage extends StatelessWidget {
  const ItemListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ItemBloc()..add(PaginationFetching()),
      child: Scaffold(
        appBar: AppBar(title: Text('Item List')),
        body: Builder(
          builder: (context) {
            final bloc = context.read<ItemBloc>();
            return SafeArea(
              child: Container(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  children: [
                    CustomTextField(
                      placeholder: "Search by title",
                      prefixIcon: Icon(Icons.search),
                      onChanged: (value) {
                        bloc.add(PaginationSearch(value));
                      },
                    ),
                    const SizedBox(height: 16),
                    Expanded(
                      child: BlocBuilder<ItemBloc, PaginationState<Item>>(
                        builder: (context, state) {
                          final bloc = context.read<ItemBloc>();

                          if (state.status == PaginationStatus.failure) {
                            return _errorStateWidget(
                              error: state.error,
                              onPressed: () => bloc.add(PaginationRefreshing()),
                            );
                          }
                          if (state.status == PaginationStatus.init) {
                            return const Center(
                              child: CircularProgressIndicator(),
                            );
                          }
                          return Expanded(
                            child: RefreshIndicator(
                              onRefresh: () async {
                                bloc.add(PaginationRefreshing());
                              },
                              child:
                                  state.lastPage && state.items.isEmpty
                                      ? _emptyStateView()
                                      : ListView.builder(
                                        shrinkWrap: true,
                                        primary: false,
                                        itemCount: state.items.length,
                                        itemBuilder: (context, index) {
                                          return Column(
                                            children: [
                                              ItemListTile(
                                                key: ValueKey('item_$index'),
                                                index: index,
                                                item: state.items[index],
                                              ),
                                              if (index ==
                                                  state.items.length - 1)
                                                _getBottomWidget(
                                                  status: state.status,
                                                  fetchFunction: () {
                                                    bloc.add(
                                                      PaginationFetching(),
                                                    );
                                                  },
                                                  lastPage: state.lastPage,
                                                ),
                                            ],
                                          );
                                        },
                                      ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _getBottomWidget({
    required PaginationStatus status,
    required bool lastPage,
    required VoidCallback fetchFunction,
  }) {
    if (status == PaginationStatus.loading) {
      return _bottomLoader();
    } else if (status == PaginationStatus.loadNextFailure) {
      return Column(
        children: [
          Text("Failed to load"),
          CustomButton(text: "Retry", onPressed: fetchFunction),
        ],
      );
    } else {
      return Visibility(
        visible: !lastPage,
        child: CustomButton(text: "Load More", onPressed: fetchFunction),
      );
    }
  }

  Widget _errorStateWidget({String? error, VoidCallback? onPressed}) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(error ?? 'Error'),
          const SizedBox(height: 8),
          CustomButton(text: 'Retry', onPressed: onPressed),
        ],
      ),
    );
  }

  Widget _bottomLoader() {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4),
      child: Center(
        child: SizedBox(
          width: 24,
          height: 24,
          child: CircularProgressIndicator(),
        ),
      ),
    );
  }

  Widget _emptyStateView() {
    return Center(child: Text("No results found"));
  }
}
