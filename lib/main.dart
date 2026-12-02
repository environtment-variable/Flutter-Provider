import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'cart_model.dart';
import 'cart_page.dart';
import 'user_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CartModel()),
        ChangeNotifierProvider(create: (_) => UserProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Toko Pak',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const ProductPage(),
    );
  }
}

class ProductPage extends StatefulWidget {
  const ProductPage({super.key});

  @override
  State<ProductPage> createState() => _ProductPageState();
}

class _ProductPageState extends State<ProductPage> {
  final TextEditingController _nameController = TextEditingController();
  bool _isInitializedText = false;

  final List<Product> products = [
    Product(
      nama: 'Tepung Terigu',
      harga: 12000,
      imageUrl:
          'https://imgs.search.brave.com/pE_LGX9OrGaomfQWxTh3CB-tlITq5iHh8liEEAE_Tog/rs:fit:500:0:1:0/g:ce/aHR0cHM6Ly93d3cu/cGFzdGlzYW5pYS5j/b20vc3RvcmFnZS9h/cHAvbWVkaWEvcG9z/dHMvSmVuaXMtSmVu/aXMtVGVwdW5nLVRl/cmlndS1kYW4tUGVu/Z2d1bmFhbnlhLTEw/MjR4NjgyLndlYnA',
    ),
    Product(
      nama: 'Minyak Nyawit',
      harga: 18000,
      imageUrl:
          'https://imgs.search.brave.com/TDqZEY7veb7MPHRcRLVa5lj09_2aJtGuJqsGzc0GqPc/rs:fit:500:0:1:0/g:ce/aHR0cHM6Ly9nYXBr/aS5pZC9pZC93aWtp/c2F3aXQvd3AtY29u/dGVudC91cGxvYWRz/LzIwMjUvMDQvc2F3/aXRfcGFsbW9pbF9t/aW55YWtfc2F3aXRf/Z2Fwa2kuaWRfLmpw/Zw',
    ),
    Product(
      nama: 'Gula Pasir',
      harga: 15000,
      imageUrl:
          'https://imgs.search.brave.com/G7zI3NJO2Q2EICKjG0vwNbmgd3cDRC9TeO6unZLO5ms/rs:fit:500:0:1:0/g:ce/aHR0cHM6Ly9jZG4u/aGVsbG9zZWhhdC5j/b20vd3AtY29udGVu/dC91cGxvYWRzLzIw/MjMvMDcvYTM4NTBm/YjUtbWVyay1ndWxh/LXBhc2lyLmpwZz93/PTM4NDAmcT03NQ',
    ),
  ];

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _submitName() async {
    final input = _nameController.text.trim();
    if (input.isEmpty) {
      ScaffoldMessenger.of(context).hideCurrentSnackBar();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Nama pengguna tidak boleh kosong')),
      );
      return;
    }

    await context.read<UserProvider>().saveUserName(input);
    if (!mounted) return;
    FocusScope.of(context).unfocus();
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Nama "$input" disimpan ke SharedPreferences')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final savedName = context.watch<UserProvider>().userName;
    if (!_isInitializedText && savedName.isNotEmpty) {
      _nameController.text = savedName;
      _isInitializedText = true;
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Toko'),
        backgroundColor: Colors.cyanAccent.shade100,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Consumer<CartModel>(
              builder: (context, cart, child) {
                return Badge(
                  label: Text('${cart.totalItems}'),
                  isLabelVisible: cart.totalItems > 0,
                  child: IconButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const CartPage(),
                        ),
                      );
                    },
                    icon: const Icon(Icons.shopping_cart),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            margin: const EdgeInsets.fromLTRB(12, 12, 12, 4),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.teal.shade50,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.teal.shade100),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  savedName.isNotEmpty
                      ? 'Halo, $savedName!'
                      : 'Masukkan nama pengguna:',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _nameController,
                        textInputAction: TextInputAction.done,
                        onSubmitted: (_) => _submitName(),
                        decoration: const InputDecoration(
                          hintText: 'Contoh: Budi',
                          isDense: true,
                          filled: true,
                          fillColor: Colors.white,
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    FilledButton(
                      onPressed: _submitName,
                      child: const Text('Submit'),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: products.length,
              itemBuilder: (context, index) {
                final product = products[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 8,
                    ),
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        product.imageUrl,
                        width: 56,
                        height: 56,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => Container(
                          width: 56,
                          height: 56,
                          color: Colors.teal.shade50,
                          child: const Icon(
                            Icons.shopping_bag,
                            color: Colors.teal,
                          ),
                        ),
                      ),
                    ),
                    title: Text(
                      product.nama,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text('Rp ${product.harga}'),
                    trailing: FilledButton.icon(
                      onPressed: () {
                        context.read<CartModel>().add(product);
                        ScaffoldMessenger.of(context).hideCurrentSnackBar();
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              '${product.nama} ditambahkan ke keranjang',
                            ),
                            duration: const Duration(seconds: 1),
                          ),
                        );
                      },
                      icon: const Icon(Icons.add_shopping_cart, size: 18),
                      label: const Text('Tambah'),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}