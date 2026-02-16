import 'package:flutter/material.dart';
import 'detailscrean.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ProductGrid(),
    );
  }
}

// 🔴 Stateless → Stateful (search ku)
class ProductGrid extends StatefulWidget {
  const ProductGrid({super.key});

  @override
  State<ProductGrid> createState() => _ProductGridState();
}

class _ProductGridState extends State<ProductGrid> {
  late List<Map<String, dynamic>> products;
  late List<Map<String, dynamic>> filteredProducts;
  

  @override
  void initState() {
    super.initState();

    
    products = [
      {
        "name": "Shoes",
         "price": 1000,
    "qty": 1,
        "image":
            "https://images.unsplash.com/photo-1525966222134-fcfa99b8ae77?q=80&w=698&auto=format&fit=crop&ixlib=rb-4.1.0",
      },
      {
        "name": "Watch",
         "price": 1000,
    "qty": 1,
        "image":
            "https://images.unsplash.com/photo-1523170335258-f5ed11844a49?q=80&w=1180&auto=format&fit=crop&ixlib=rb-4.1.0",
      },
      {
        "name": "Bag",
         "price": 1000,
    "qty": 1,
        "image":
            "https://images.unsplash.com/photo-1584917865442-de89df76afd3?q=80&w=735&auto=format&fit=crop&ixlib=rb-4.1.0",
      },
      {
        "name": "Headphone",
         "price": 1000,
    "qty": 1,
        "image":
            "https://images.unsplash.com/photo-1545127398-14699f92334b?q=80&w=735&auto=format&fit=crop&ixlib=rb-4.1.0",
      },
      {
        "name": "Mobile",
         "price": 1000,
    "qty": 1,
        "image":
            "https://images.unsplash.com/photo-1592899677977-9c10ca588bbd?q=80&w=629&auto=format&fit=crop&ixlib=rb-4.1.0",
      },
      {
        "name": "Laptop",
         "price": 1000,
    "qty": 1,
        "image":
            "https://images.unsplash.com/photo-1541807084-5c52b6b3adef?q=80&w=687&auto=format&fit=crop&ixlib=rb-4.1.0",
      },
      {
        "name": "Camera",
   
        "image":
            "https://images.unsplash.com/photo-1510127034890-ba27508e9f1c?q=80&w=1170&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
                  "price": 1000,
    "qty": 1,
      },
      {
          "qty": 1,
           "price": 1000,
  
        "name": "Speaker",
      
        "image":
            "https://plus.unsplash.com/premium_photo-1681487739750-4d2c44fb1ede?q=80&w=1170&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
      },
      {
    
         "price": 1000,
    "qty": 1,
        "image":
            "https://images.unsplash.com/photo-1602143407151-7111542de6e8?q=80&w=687&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",

              "name": "Bottle",
      },
      {  
      
        "image":
            "https://images.unsplash.com/photo-1637437757614-6491c8e915b5?q=80&w=1170&auto=format&fit=crop&ixlib=rb-4.1.0",
         "name": "Shoes Pro",
         "price": 1000,
       "qty": 1,
      },
    ];

    filteredProducts = products;
  }

  // 🔍 SEARCH LOGIC
  void searchProduct(String value) {
    setState(() {
      filteredProducts = products
          .where((item) => item["name"]!
              .toLowerCase()
              .contains(value.toLowerCase()))
          .toList();
    });
  }
  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("meesho",style: TextStyle(color: Colors.purple,fontWeight: FontWeight.bold),)),

      // 🔵 SEARCH BOX BODY-LA
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(10),
            child: TextField(
              onChanged: searchProduct,
              decoration: InputDecoration(
                hintText: "Search product...",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),

          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(10),
              gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 0.75,
              ),
              itemCount: filteredProducts.length,
              itemBuilder: (context, index) {
                final product = filteredProducts[index];   

              final String name = product["name"]?.toString() ?? "";
             final int price = product["price"] ?? 0;
             final int qty = product["qty"] ?? 1;
             final String image = product["image"] ?? "";

                return InkWell(
                   onTap: () {
    Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => detailscrean(
        name: name,
        price: price,
        qty: qty,
        image: image,
      ),
    ),
  );
                   },

                  child: Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 4,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(
                          child: ClipRRect(
                            borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(12),
                            ),
                            child: Image.network(
                              filteredProducts[index]["image"]!,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        Padding(
                    padding: const EdgeInsets.all(8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                  
                        // 🔹 LEFT → Name + Price
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                             Text(
                            "₹$price",
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: Colors.green,
                              ),
                            ),
                            Text(
                              name,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                           
                            const SizedBox(height: 6),
                  
                            // 🔹 LEFT Qty text (like image)
                            Text(
                               "Qty $qty",
                              style: const TextStyle(fontSize: 13),
                            ),
                          ],
                        ),
                  
                        // 🔹 RIGHT → - 1 +
                        Row(
                          children: [
                            IconButton(
                              icon: const Icon(Icons.remove),
                              onPressed: () {
                                setState(() {
                    if ((product["qty"] as int) > 1) {
                        product["qty"] = (product["qty"] as int) - 1;
                  }
                                });
                              },
                            ),
                  
                            Text(
                              qty.toString(),
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                  
                            IconButton(
                              icon: const Icon(Icons.add),
                              onPressed: () {
                                setState(() {
                  product["qty"] = qty + 1;
                  
                                });
                              },
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  
                      ],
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

