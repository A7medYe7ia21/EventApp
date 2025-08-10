import 'package:event/providers/events_provider.dart';
import 'package:event/providers/user_provider.dart';
import 'package:event/widgets/default_text_from_filed.dart';
import 'package:event/widgets/event_item.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LoveTab extends StatefulWidget {
  @override
  State<LoveTab> createState() => _LoveTabState();
}

class _LoveTabState extends State<LoveTab> {
  late EventsProvider eventsProvider;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      //اول ما البيلد تتندا نفذلي الكول باك دي
      List<String> favouriteEventsIds = Provider.of<UserProvider>(
        context,
        listen: false,
      ).currrentUser!.favouriteEventsIds;
      eventsProvider.filterFavouriteEvents(favouriteEventsIds);
    });
  }

  Widget build(BuildContext context) {
    eventsProvider = Provider.of<EventsProvider>(context);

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

            Expanded(
              child: ListView.separated(
                itemBuilder: (_, index) =>
                    EventItem(eventsProvider.favouriteEvents[index]),
                separatorBuilder: (_, _) => SizedBox(height: 16),
                itemCount: eventsProvider.favouriteEvents.length,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
