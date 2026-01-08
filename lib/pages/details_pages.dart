import 'package:flutter/material.dart';

class DetailsPages extends StatelessWidget {
  final Map rates;

  const DetailsPages({super.key, required this.rates});

  @override
  Widget build(BuildContext context) {
    List _currencies = rates.keys.toList();
    List _exchangeRates = rates.values.toList();
    return Scaffold(
      appBar: AppBar(
        title: const Text("Coin Details"),
        backgroundColor: const Color.fromARGB(255, 60, 165, 197),
      ),
      body: SafeArea(
        child: ListView.builder(
          itemCount: _currencies.length,
          itemBuilder: (_context, _index) {
            String _currency = _currencies[_index].toString().toUpperCase();
            String _exchangeRate = _exchangeRates[_index].toString();
            return ListTile(
              title: Text(
                "$_currency: $_exchangeRate",
                style: const TextStyle(color: Colors.white),
              ),
            );
          },
        ),
      ),
      backgroundColor: const Color.fromARGB(255, 19, 127, 146),
    );
  }
}
