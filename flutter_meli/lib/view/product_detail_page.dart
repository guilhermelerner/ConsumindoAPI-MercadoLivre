// lib/view/product_detail_page.dart
import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart'; // Pacote de compartilhamento

class ProductDetailPage extends StatelessWidget { 
  final Map _productData; 

  ProductDetailPage(this._productData); 

  // Função para realizar o compartilhamento do link (permalink) do produto.
  void _shareProduct() {
    // A API do MeLi retorna o link direto do produto no campo 'permalink'.
    final String permalink = _productData['permalink'] ?? '';
    final String title = _productData['title'] ?? 'Confira este produto no Mercado Livre!';

    // Verifica se o link existe antes de tentar compartilhar.
    if (permalink.isNotEmpty) {
      // Chama a função nativa de compartilhamento do sistema operacional
      Share.share('Olha só! $title: $permalink');
    }
  }

  @override
  Widget build(BuildContext context) { 
    final String title = _productData['title'] ?? 'Detalhes do Produto';
    // Lógica para obter a URL da imagem (preferindo pictures[0] ou thumbnail)
    final String imageUrl = _productData["pictures"] != null && _productData["pictures"].isNotEmpty
        ? _productData["pictures"][0]["url"] 
        : _productData["thumbnail"] ?? 'https://via.placeholder.com/300';

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.yellow,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pop(context); 
          },
        ),
        title: Text(title, style: TextStyle(color: Colors.black, fontSize: 16)),
        centerTitle: true,
        
        // --- AÇÃO EXTRA IMPLEMENTADA: Botão de Compartilhamento ---
        actions: <Widget>[
          IconButton(
            icon: Icon(Icons.share, color: Colors.black),
            onPressed: _shareProduct, // Chama a função de compartilhamento
          ),
        ],
        // ------------------------------------------
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Imagem do produto
                Image.network(
                  imageUrl,
                  fit: BoxFit.contain,
                  height: 300,
                ),
                const SizedBox(height: 20),
                // Título
                Text(
                  title,
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 10),
                // Preço
                Text(
                  "Preço: R\$ ${_productData['price']?.toStringAsFixed(2) ?? 'N/A'}",
                  style: TextStyle(fontSize: 22, color: Colors.green[700], fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}