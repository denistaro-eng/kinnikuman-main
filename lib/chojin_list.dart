import 'package:kinnikuman/chojin_card.dart';
import 'package:flutter/material.dart';
import 'chojin_model.dart';

class ChojinList extends StatelessWidget {
  final List<Chojin> chojins;
  const ChojinList(this.chojins, {super.key});

  @override
  Widget build(BuildContext context) {
    return _buildList(context);
  }

  ListView _buildList(context) {
    return ListView.builder(
      itemCount: chojins.length,
      // ignore: avoid_types_as_parameter_names
      itemBuilder: (context, int) {
        return ChojinCard(chojins[int]);
      },
    );
  }
}
