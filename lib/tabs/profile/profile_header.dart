import 'package:event/app_theme.dart';
import 'package:event/providers/user_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ProfileHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.primary,
        borderRadius: BorderRadius.only(bottomLeft: Radius.circular(64)),
      ),
      child: SafeArea(
        child: Row(
          children: [
            Image.asset(
              "assets/logo.png",
              height: MediaQuery.sizeOf(context).height * 0.12,
              fit: BoxFit.fill,
            ),
            SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  Provider.of<UserProvider>(context).currrentUser!.name,
                  style: textTheme.headlineSmall,
                ),
                SizedBox(height: 16),
                Text(
                  Provider.of<UserProvider>(context).currrentUser!.email,
                  style: textTheme.titleMedium!.copyWith(color: AppTheme.white),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
