import 'package:http/http.dart' as http; 
import 'dart:convert'; 

class MeliService { 

  final String _siteId = "MLB";

  Future<Map> getProducts (String search, int offset) async {
    http.Response response; 
    
    final int limit = 25; 

    final String baseUrl = "https://api.mercadolibre.com/sites/$_siteId/search";

    if (search.isEmpty) { 
      
      response = await http.get(Uri.parse(
        "$baseUrl?sort=sold_quantity_desc&limit=$limit&offset=$offset"
      )); 

    } else {
      response = await http.get(Uri.parse(
        "$baseUrl?q=$search&limit=$limit&offset=$offset"
      )); 
    }
    
    return json.decode(response.body);
  }
}