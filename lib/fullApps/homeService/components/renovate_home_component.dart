import 'package:flutter/material.dart';
import 'package:push_notification/fullApps/homeService/custom_widget/space.dart';
import 'package:push_notification/fullApps/homeService/models/renovate_services_model.dart';
import 'package:push_notification/fullApps/homeService/screens/service_screen.dart';

class RenovateHomeComponent extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 130,
      child: ListView(
        padding: EdgeInsets.symmetric(horizontal: 8),
        scrollDirection: Axis.horizontal,
        children: List.generate(
          renovateServices.length,
          (index) => GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) =>
                        ServiceScreen(index: index, fromRenovate: true)),
              );
            },
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 8),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: SizedBox(
                        width: 160,
                        height: 100,
                        child: Image.asset(renovateServices[index].imagePath!,
                            fit: BoxFit.cover),
                      )),
                  Space(8),
                  Text(
                    renovateServices[index].title,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
