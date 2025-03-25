import 'package:flutter/material.dart';
import '../entity/product.dart';

class ProductDetail extends StatelessWidget {
  const ProductDetail({super.key, required this.item});
  final Product item;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(item.name),
      ),
      body: Center(
        child: Container(
          padding: const EdgeInsets.all(0),
          child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Image.asset("assets/appimgs/${item.image}"),
                Expanded(
                    child: Container(
                        padding: const EdgeInsets.all(5),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: <Widget>[
                            Text(
                                item.name, style: const TextStyle(
                                fontWeight: FontWeight.bold
                              )
                            ),
                            Text(item.description),
                            Text("Price: ${item.price}"),
                            const RatingBox(),
                          ],
                        )
                    )
                )
              ]
          ),
        ),
      ),
    );
  }
}

class RatingBox extends StatefulWidget {
  const RatingBox({super.key});

  @override
  State<RatingBox> createState() => _RatingBoxState();
}

class _RatingBoxState extends State<RatingBox> {
  int _rating = 0;
  void _updateRating(int newRating) {
    setState(() {
      _rating = newRating;
    });
  }
  @override
  Widget build(BuildContext context) {
    double size = 20;
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      crossAxisAlignment: CrossAxisAlignment.end,
      mainAxisSize: MainAxisSize.max,
      children: <Widget>[
        Container(
          padding: const EdgeInsets.all(0),
          child: IconButton(
            icon: (_rating >= 1 ? Icon(Icons.star, size: size) : Icon(Icons.star_border, size: size,)),
            color: Colors.red[500],
            onPressed: () {
              _updateRating(1);
            },
            iconSize: size,
          ),
        ),
        Container(
          padding: const EdgeInsets.all(0),
          child: IconButton(
            icon: (_rating >= 2 ? Icon(Icons.star, size: size) : Icon(Icons.star_border, size: size,)),
            color: Colors.red[500],
            onPressed: () {
              _updateRating(2);
            },
            iconSize: size,
          ),
        ),
        Container(
          padding: const EdgeInsets.all(0),
          child: IconButton(
            icon: (_rating >= 3 ? Icon(Icons.star, size: size) : Icon(Icons.star_border, size: size,)),
            color: Colors.red[500],
            onPressed: () {
              _updateRating(3);
            },
            iconSize: size,
          ),
        )
      ],
    );
  }
}