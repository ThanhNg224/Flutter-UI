import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:push_notification/main/model/AppModel.dart';
import 'package:push_notification/main/screens/ProKitScreenListing.dart';
import 'package:push_notification/routes.dart';

void main() {
  testWidgets('gallery route handles missing collection metadata', (tester) async {
    final builder = routes()[ProKitScreenListing.tag]!;
    await tester.pumpWidget(MaterialApp(home: Builder(builder: builder)));

    expect(find.text('UI Gallery'), findsOneWidget);
    expect(find.text('No examples in this collection.'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('an empty named collection keeps its name', (tester) async {
    await tester.pumpWidget(MaterialApp(
      home: ProKitScreenListing(ProTheme(name: 'Dashboards', show_cover: false)),
    ));

    expect(find.text('Dashboards'), findsOneWidget);
    expect(find.text('No examples in this collection.'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
