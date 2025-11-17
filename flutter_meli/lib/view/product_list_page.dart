import 'package:flutter/material.dart';
import '../service/meli_service.dart';
import 'product_detail_page.dart';

class ProductListPage extends StatefulWidget {
  @override
  ProductListPageState createState() => ProductListPageState();
}

class ProductListPageState extends State<ProductListPage> {
  String _search = "";
  int _offset = 0;
  bool _loadingMore = false;
  bool _isSearching = false;
  List _productData = [];
  
  final MeliService meliService = MeliService();

  @override
  void initState() {
    super.initState();
    _loadProducts();
  }

  void _loadProducts() async {
    setState(() {
      _loadingMore = true;
    });

    var newProducts = await meliService.getProducts(_search, _offset);
    
    setState(() {
      _loadingMore = false;

      if (newProducts.containsKey('results')) {
        _productData.addAll(newProducts['results']);
      }
      _isSearching = false;
    });
  }

  Widget _createProductGrid() {
    return GridView.builder(
      padding: EdgeInsets.all(10.0),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2, 
        crossAxisSpacing: 10.0, 
        mainAxisSpacing: 10.0,
      ),
      itemCount: _productData.length + 1, 
      itemBuilder: (context, index) {
        
        if (index < _productData.length) {
          var product = _productData[index];
          var productImageUrl = product["thumbnail"]; 

          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ProductDetailPage(product), 
                )
              );
            },
            child: Image.network(
              productImageUrl,
              height: 300.0,
              fit: BoxFit.cover,
            ),
          );
        } else {
          return Container( 
            child: GestureDetector(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  _loadingMore
                      ? const CircularProgressIndicator(
                          valueColor: AlwaysStoppedAnimation<Color>(Colors.blue),
                          strokeWidth: 5.0,
                        )
                      : Icon(
                          Icons.add,
                          color: Colors.blue,
                          size: 70.0,
                        ),
                  Text(
                    _loadingMore ? "Carregando..." : "Carregar mais...",
                    style: TextStyle(color: Colors.blue, fontSize: 22.0),
                  ),
                ],
              ),
              onTap: _loadingMore
                  ? null
                  : () {
                      setState(() {
                        _loadingMore = true;
                        _offset += 25;
                      });
                      _loadProducts();
                    },
            ),
          );
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.yellow,
        title: const Text("Mercado Livre API Search", style: TextStyle(color: Colors.black)),
        centerTitle: true,
      ),
      body: Column(
        children: <Widget>[
          Padding(
            padding: EdgeInsets.all(10.0),
            child: TextField(
              decoration: InputDecoration(
                labelText: "Pesquise no Mercado Livre",
                labelStyle: TextStyle(color: Colors.grey),
                border: OutlineInputBorder(),
              ),
              style: TextStyle(color: Colors.black, fontSize: 18),
              textAlign: TextAlign.left,
              onSubmitted: (value) {
                setState(() {
                  _search = value;
                  _offset = 0;
                  _productData.clear();
                  _isSearching = true;
                });
                _loadProducts();
              },
            ),
          ),
          Expanded(
            child: _productData.isEmpty && !_loadingMore && !_isSearching
                ? Center(
                    child: Text(
                      "Busque um produto!",
                      style: TextStyle(fontSize: 20.0, color: Colors.grey),
                    ),
                  )
                : _productData.isEmpty && _isSearching 
                  ? Center(
                      child: CircularProgressIndicator(
                         valueColor: AlwaysStoppedAnimation<Color>(Colors.blue),
                         strokeWidth: 5.0,
                      )
                    )
                  : _createProductGrid(),
          ),
        ],
      ),
    );
  }
}