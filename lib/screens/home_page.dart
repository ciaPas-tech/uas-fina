import 'package:flutter/material.dart';

import '../model/product.dart';

import '../service/api_service.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ApiService api = ApiService();

  List<Product> products = [];

  List<Product> filter = [];

  bool loading = true;

  @override
  void initState() {
    super.initState();

    getData();
  }

  void getData() async {
    products = await api.getProducts();

    filter = products;

    setState(() {
      loading = false;
    });
  }

  void search(String keyword) {
    setState(() {
      filter = products.where((item) {
        return item.title.toLowerCase().contains(keyword.toLowerCase());
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Product App"), centerTitle: true),

      body: loading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: () async {
                getData();
              },

              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(10),

                    child: TextField(
                      onChanged: search,

                      decoration: InputDecoration(
                        hintText: "Cari Produk",

                        prefixIcon: Icon(Icons.search),

                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                    ),
                  ),

                  Expanded(
                    child: ListView.builder(
                      itemCount: filter.length,

                      itemBuilder: (context, index) {
                        Product p = filter[index];

                        return Card(
                          margin: const EdgeInsets.symmetric(
                            horizontal: 10,

                            vertical: 6,
                          ),

                          child: ListTile(
                            leading: CircleAvatar(child: Text(p.id.toString())),

                            title: Text(p.title),

                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,

                              children: [
                                Text("Kategori : ${p.category}"),

                                Text("Harga : \$${p.price}"),

                                Text("Rating : ⭐ ${p.rating}"),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
