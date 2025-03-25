import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:scoped_model/scoped_model.dart';
import '../entity/product.dart';
import 'auth_page.dart';
import 'product_detail.dart';

class ProductListScoped extends StatelessWidget {
  const ProductListScoped({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Demo Product List with Scope Model', theme: ThemeData(primarySwatch: Colors.deepPurple),
      home: MyHomePageScp(),
    );
  }
}

class MyHomePageScp extends StatelessWidget {
  MyHomePageScp({super.key, this.title});
  final String? title;
  final items = Product.getProducts();

  void signOut(BuildContext context) {
    FirebaseAuth.instance.signOut().then((_) => {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const AuthPage()),
        (route) => false,
      )
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text(title?? 'Product List'),
          actions: [
            IconButton(
              icon: const Icon(Icons.logout),
              onPressed: () => signOut(context),
            ),
          ],
        ),
        body: ListView.builder(
          itemCount: items.length,
          itemBuilder: (context, index) {
            return GestureDetector(
              child: ProductBox(item: items[index]),
              onTap: () {
                Navigator.push(
                  context, MaterialPageRoute(
                    builder: (context) => ProductDetail(item: items[index]),
                  ),
                );
              },
            );
          },
        )
    );
  }
}

class ProductBox extends StatelessWidget {
  const ProductBox({super.key, required this.item});

  final Product item;

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Container(
      padding: const EdgeInsets.all(2),
      height: 140,
      child: Card(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: <Widget>[
            Image.asset("assets/appimgs/${item.image}"),
            Expanded(
                child: Container(
                    padding: const EdgeInsets.all(5),
                    child: ScopedModel(
                        model: item,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: <Widget>[
                            Text(item.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                            Text(item.description),
                            Text("Price: ${item.price}"),
                            ScopedModelDescendant<Product>(
                                builder: (context, child, item){
                                  return RatingBox(item: item);
                                }
                            )
                          ],
                        )
                    )
                )
            )
          ],
        ),
      ),
    );
  }
}

class RatingBox extends StatelessWidget {
  const RatingBox({super.key, required this.item});
  final Product item;
  @override
  Widget build(BuildContext context) {
    double _size = 20;

    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      crossAxisAlignment: CrossAxisAlignment.end,
      mainAxisSize: MainAxisSize.max,
      children: <Widget>[
        Container(
          padding: const EdgeInsets.all(0),
          child: IconButton(
            icon: (
                item.rating >= 1? Icon( Icons.star, size: _size, )
                    : Icon( Icons.star_border, size: _size, )
            ),
            color: Colors.red[500],
            onPressed: () => item.updateRating(1),
            iconSize: _size,
          ),
        ),
        Container(
          padding: const EdgeInsets.all(0),
          child: IconButton(
            icon: (item.rating >= 2
                ? Icon(
              Icons.star,
              size: _size,
            )
                : Icon(
              Icons.star_border,
              size: _size,
            )
            ),
            color: Colors.red[500],
            onPressed: () => item.updateRating(2),
            iconSize: _size,
          ),
        ),
        Container(
          padding: const EdgeInsets.all(0),
          child: IconButton(
            icon: (
                item.rating >= 3 ?
                Icon( Icons.star, size: _size, )
                    : Icon( Icons.star_border, size: _size, )
            ),
            color: Colors.red[500],
            onPressed: () => item.updateRating(3),
            iconSize: _size,
          ),
        ),
      ],
    );
  }
}