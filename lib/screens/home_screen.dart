import 'package:flutter/material.dart';
import '../widgets/product_card.dart';
import '../widgets/custom_button.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Lojinha de Bairro',
          style: TextStyle(
            color: Colors.amber,
            fontSize: 24,
            fontWeight: FontWeight.bold,
            shadows: [
              Shadow(
                blurRadius: 10.0,
                color: Colors.amberAccent,
                offset: Offset(2.0, 2.0),
              ),
            ],
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Lista de produtos
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 0.8,
                ),
                itemCount: 6, // Exemplo com 6 produtos
                itemBuilder: (context, index) {
                  return ProductCard(
                    productName: 'Produto ${index + 1}',
                    productPrice: (index + 1) * 10.0,
                    imageUrl: 'assets/images/placeholder.png',
                  );
                },
              ),
            ),
          ),

          // Botões na parte inferior
          Container(
            padding: const EdgeInsets.all(16.0),
            color: const Color(0xFF0D47A1),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    CustomButton(
                      text: 'Comprador',
                      onPressed: () {
                        // Navegar para tela de cadastro de comprador
                      },
                    ),
                    CustomButton(
                      text: 'Vendedor',
                      onPressed: () {
                        // Navegar para tela de cadastro de vendedor
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    CustomButton(
                      text: 'Botão 3',
                      onPressed: () {
                        // Função para o terceiro botão
                      },
                    ),
                    CustomButton(
                      text: 'Botão 4',
                      onPressed: () {
                        // Função para o quarto botão
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
