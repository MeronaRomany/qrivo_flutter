import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qrivo/screen/history_qr_code/cubit/history_qr_code_cubit.dart';


class SaveQrCodeView extends StatelessWidget {
  const SaveQrCodeView({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<HistoryQrCodeCubit>();

    return Scaffold(
      appBar:  PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: BlocBuilder<HistoryQrCodeCubit, HistoryState>(
          buildWhen: (prev, curr) => prev.isSearching != curr.isSearching,
          builder: (context, state) {
            return AppBar(
              title: state.isSearching
                  ? TextField(
                autofocus: true,
                decoration: InputDecoration(
                  hintText: 'history.search_hint'.tr(),
                  border: InputBorder.none,
                ),
                onChanged: cubit.search,
              )
                  :  Text('history.app_bar_title'.tr()),
              actions: [
                IconButton(
                  onPressed: cubit.toggleSearch,
                  icon: Icon(state.isSearching ? Icons.close : Icons.search),
                ),
              ],
            );
          },
        ),
      ),
      body: BlocBuilder<HistoryQrCodeCubit, HistoryState>(

        builder: (BuildContext context, state) {
          if (state.status == HistoryStatus.loading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }
          if (state.status == HistoryStatus.failure) {
            return Center(
              child: Text(state.error ?? 'history.error_default'.tr()),
            );
          }
          final items = state.filtered;

          if (items.isEmpty) {
            return Center(
              child: Text(state.query.isEmpty
                  ? 'history.empty'.tr()
                  : 'history.no_results'.tr(),),
            );
          }
         return
           ListView.builder(
              itemCount: items.length,
              itemBuilder: (context, index) =>
                  Card(
                    margin: EdgeInsets.all(8),
                    child: ListTile(
                      leading: GestureDetector(
                        onTap: () => showDialog(
                          context: context,
                          builder: (_) => Dialog(
                            child: Padding(
                              padding: const EdgeInsets.all(12),
                              child: Image.memory(items[index].qrImage),
                            ),
                          ),
                        ),
                        child: Container(
                          width: 72,
                          height: 72,
                          color: Colors.white,
                          padding: const EdgeInsets.all(4),
                          child: Image.memory(
                            items[index].qrImage,
                            fit: BoxFit.contain,
                            filterQuality: FilterQuality.none,
                            gaplessPlayback: true,
                          ),
                        ),
                      ),
                      title: Text(items[index].qrTitle),
                      subtitle: Column(
                        spacing: 5,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(items[index].qrContent),
                          Text(
                            DateFormat('MMM d, yyyy • hh:mm a', context.locale.toString()).format(
                              DateTime.fromMillisecondsSinceEpoch(items[index].createdAt),
                            ),
                          ),
                        ],
                      ),
                      trailing: IconButton(
                        onPressed:()=> cubit.deleteQrCode(items[index]),
                        icon: const Icon(Icons.delete),
                      ),
                    ),
                  )
          );

        }
      ),

    );
  }
}
