import 'package:event/widgets/default_text_from_filed.dart';
import 'package:event/widgets/event_item.dart';
import 'package:flutter/material.dart';

class LoveTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [
            DefaultTextFromFiled(
              hintText: "Search for Event",
              preFixIconImageName: "search",
              onChange: (query) {},
            ),
            SizedBox(height: 16),
            /*
            Expanded(
              child: ListView.separated(
                itemBuilder: (_, index) => EventItem(),
                separatorBuilder: (_, _) => SizedBox(height: 16),
                itemCount: 10,
              ),
            ),
            */
          ],
        ),
      ),
    );
  }
}
