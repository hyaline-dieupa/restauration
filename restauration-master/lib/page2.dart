import 'package:flutter/material.dart';
import 'package:p0/services/api_service.dart';
import 'package:p0/page3.dart';

class Page2 extends StatefulWidget {
  const Page2({super.key});

  @override
  State<Page2> createState() => _Page2State();
}

class _Page2State extends State<Page2> with WidgetsBindingObserver {
  final ApiService apiService = ApiService();

  String selectedCategory = 'Salad';
  List<Map<String, dynamic>> filteredDishes = [];
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    loadDishes();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    print('État de l\'application : $state');

    if (state == AppLifecycleState.paused) {
      print('➡️ Application en arrière-plan');
    } else if (state == AppLifecycleState.resumed) {
      print('➡️ Application de retour au premier plan');
      loadDishes();
    } else if (state == AppLifecycleState.inactive) {
      print('⚠️ Application inactive (ex. : appel entrant)');
    } else if (state == AppLifecycleState.detached) {
      print('🛑 Application terminée ou détachée');
    }
  }


  Future<void> loadDishes() async {
    setState(() => isLoading = true);

    try {
      final dishes = await apiService.fetchDishesByCategory(selectedCategory);
      setState(() {
        filteredDishes = dishes;
      });
    } catch (e) {
      print('Erreur lors du chargement : $e');
    } finally {
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: Padding(
          padding: const EdgeInsets.only(left: 16, top: 12, bottom: 5),
          child: IconButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            icon: const Icon(Icons.chevron_left_outlined),
            style: IconButton.styleFrom(
              backgroundColor: Colors.grey[200],
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.search_outlined),
            style: IconButton.styleFrom(
              backgroundColor: Colors.grey[200],
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: IconButton(
              onPressed: () {},
              icon: const Icon(Icons.category_outlined, size: 20, color: Colors.white),
              style: IconButton.styleFrom(
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(Radius.circular(12)),
                ),
                backgroundColor: const Color.fromARGB(255, 210, 107, 3),
              ),
            ),
          )
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Featured', style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),
                Row(
                  children: [
                    const Expanded(child: Text("Lolem ipsum is simply dummy text of the")),
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.black87),
                      child: const Text("View All", style: TextStyle(color: Colors.white)),
                    )
                  ],
                ),
                const SizedBox(height: 30),

                // Image bannière
                Container(
                  height: 200,
                  decoration: BoxDecoration(
                    color: Colors.black87,
                    borderRadius: BorderRadius.circular(30),
                    image: const DecorationImage(
                      image: AssetImage("assets/log.png"),
                      fit: BoxFit.cover,
                    ),
                  ),
                  child: Stack(
                    children: [
                      const Positioned(
                        top: 40,
                        left: 20,
                        child: Text(
                          'Best BBQ',
                          style: TextStyle(color: Colors.white, fontSize: 25, fontWeight: FontWeight.bold),
                        ),
                      ),
                      Positioned(
                        bottom: 20,
                        left: 20,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color.fromARGB(255, 210, 107, 3),
                            elevation: 20,
                          ),
                          onPressed: () {},
                          child: const Text('View All', style: TextStyle(color: Colors.white)),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                // Liste des catégories
                const Row(
                  children: [
                    Expanded(
                      child: Text('List of Foods', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    ),
                    Text("View All", style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
                  ],
                ),
                const SizedBox(height: 20),
                SizedBox(
                  height: 130,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      listPlat('Salad', 'assets/salad.png', selectedCategory == 'Salad' ? Colors.orange : null, () {
                        setState(() {
                          selectedCategory = 'Salad';
                          loadDishes();
                        });
                      }),
                      listPlat('Marine', 'mar.png', selectedCategory == 'Marine' ? Colors.orange : null, () {
                        setState(() {
                          selectedCategory = 'Marine';
                          loadDishes();
                        });
                      }),
                      listPlat('Burger', 'assets/burg.jpeg', selectedCategory == 'Burger' ? Colors.orange : null, () {
                        setState(() {
                          selectedCategory = 'Burger';
                          loadDishes();
                        });
                      }),
                      listPlat('Meat', 'meat5.png', selectedCategory == 'Meat' ? Colors.orange : null, () {
                        setState(() {
                          selectedCategory = 'Meat';
                          loadDishes();
                        });
                      }),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // Hotest items
                const Row(
                  children: [
                    Text('Hotest items', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    SizedBox(width: 10),
                    Badge(
                      label: Text("42"),
                      backgroundColor: Color.fromARGB(255, 210, 107, 3),
                    )
                  ],
                ),
                const SizedBox(height: 20),

                // Liste horizontale des plats
                isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : SizedBox(
                  height: 70,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: filteredDishes.length,
                    itemBuilder: (context, index) {
                      final plat = filteredDishes[index];
                      final imageUrl = plat['image'];
                      final hasImage = imageUrl != null && imageUrl is String && imageUrl.isNotEmpty;

                      return GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => Page3(dish: plat)),
                          );
                        },
                        child: Container(
                          margin: const EdgeInsets.symmetric(horizontal: 10),
                          width: 70,
                          height: 70,
                          decoration: BoxDecoration(
                            image: hasImage
                                ? DecorationImage(
                              image: NetworkImage(imageUrl),
                              fit: BoxFit.cover,
                            )
                                : null,
                            color: Colors.grey[300],
                            borderRadius: BorderRadius.circular(100),
                          ),
                          child: !hasImage
                              ? const Icon(Icons.image_not_supported, color: Colors.white)
                              : null,
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget listPlat(String title, String imageUrl, Color? couleur, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 65,
            height: 65,
            decoration: BoxDecoration(
              color: couleur ?? Colors.white,
              boxShadow: const [BoxShadow(blurRadius: 5, color: Colors.grey)],
              borderRadius: const BorderRadius.all(Radius.circular(15)),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.asset(
                imageUrl,
                height: 45,
                width: 30,
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(title,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500))
        ],
      ),
    );
  }
}
