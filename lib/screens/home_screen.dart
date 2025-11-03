import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import '../services/api_service.dart';
import '../models/offer.dart';
import 'offer_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Offer> offers = [];
  bool isLoading = true;

  get StaggeredGridView => null;

  @override
  void initState() {
    super.initState();
    _loadOffers();
  }

  Future<void> _loadOffers() async {
    try {
      final data = await ApiService.getOffers();
      setState(() {
        offers = data.map((item) => Offer.fromJson(item)).toList();
        isLoading = false;
      });
    } catch (e) {
      setState(() => isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error al cargar ofertas')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return Center(child: CircularProgressIndicator());
    }

    return Scaffold(
      appBar: AppBar(title: Text('OFERTÓN')),
      body: MasonryGridView.count(
        crossAxisCount: 1, // Una sola columna
        mainAxisSpacing: 8,
        crossAxisSpacing: 8,
        itemCount: offers.length,
        itemBuilder: (context, index) {
          final offer = offers[index];
          // ⬇️ Ya no necesita StaggeredTile; el MasonryGridView lo maneja por defecto.
          return GestureDetector(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => OfferDetailScreen(offer: offer),
              ),
            ),
            child: Card(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.network(
                    'https://via.placeholder.com/300x200', // Reemplaza con URL real
                    height: 200,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                  Padding(
                    padding: EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Oferta #${offer.id}'),
                        Text('\$${offer.precioOferta}'),
                        Text('Stock: ${offer.stockOferta}'),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}