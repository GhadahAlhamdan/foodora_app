import 'package:flutter/material.dart';
import 'package:fodoora_app/feature/auth/screens/auth_screen.dart';
import 'package:fodoora_app/feature/auth/widget/food_details_bottomsheet.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int selectedIndex = 0;
  PageController pageController = PageController();

  late List<PageController> itemPageControllers;
  late List<int> currentItemIndex;

  final List<Map<String, dynamic>> categories = [
    {
      "icon": Icons.fastfood,
      "title": "Burger",
      "items": [
        {
          "name": "Chicken Burger",
          "image": "assets/Group 26.png",
          "price": 5.99,
          "stars": 4,
        },
        {
          "name": "Zinger Burger",
          "image": "assets/Checken Burger.png",
          "price": 6.49,
          "stars": 5,
        },
        {
          "name": "Beef Burger",
          "image": "assets/beef-burger.png",
          "price": 7.00,
          "stars": 4,
        },
        {
          "name": "Smash Burger",
          "image": "assets/juicy-cheeseburger.jpg",
          "price": 6.50,
          "stars": 4,
        },
      ],
    },
    {
      "icon": Icons.local_pizza,
      "title": "Pizza",
      "items": [
        {
          "name": "Pepperoni",
          "image": "assets/pepperoni.png",
          "price": 8.99,
          "stars": 5,
        },
        {
          "name": "Margeretta",
          "image": "assets/margeretta.png",
          "price": 7.99,
          "stars": 4,
        },
        {
          "name": "Vegetables",
          "image": "assets/vegetables.png",
          "price": 7.50,
          "stars": 4,
        },
        {
          "name": "Ranch",
          "image": "assets/ranch.png",
          "price": 8.50,
          "stars": 5,
        },
      ],
    },
    {
      "icon": Icons.ramen_dining,
      "title": "Sushi",
      "items": [
        {
          "name": "California Roll",
          "image": "assets/pngtree-california-roll-png-image_13061174.png",
          "price": 8.99,
          "stars": 5,
        },
        {
          "name": "Salmon Sushi",
          "image":
              "assets/pngtree-japanese-cuisine-flavorful-salmon-sushi-rolls-with-authentic-ingredients-png-image_13513600.png",
          "price": 8.99,
          "stars": 5,
        },
        {
          "name": "Tuna Sushi",
          "image": "assets/ai-generated-tuna-sushi-free-png.png",
          "price": 8.99,
          "stars": 5,
        },
        {
          "name": "Shrimp Sushi",
          "image": "assets/pngtree-shrimp-tempura-roll-png-image_13116069.png",
          "price": 8.99,
          "stars": 5,
        },
      ],
    },
    {
      "icon": Icons.icecream,
      "title": "Dessert",
      "items": [
        {
          "name": "Ice cream",
          "image": "assets/icecream.jpg",
          "price": 8.99,
          "stars": 5,
        },
        {
          "name": "Cheesecake",
          "image": "assets/cake.jpg",
          "price": 8.99,
          "stars": 5,
        },
        {
          "name": "Doughnut",
          "image": "assets/doghnut.png",
          "price": 8.99,
          "stars": 5,
        },
        {
          "name": "Cookies",
          "image": "assets/cookies.webp",
          "price": 8.99,
          "stars": 5,
        },
      ],
    },
  ];

  @override
  void initState() {
    super.initState();
    itemPageControllers = List.generate(
      categories.length,
      (index) => PageController(),
    );
    currentItemIndex = List.generate(categories.length, (index) => 0);
  }

  @override
  void dispose() {
    pageController.dispose();
    for (var controller in itemPageControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        toolbarHeight: 50,
        iconTheme: const IconThemeData(color: Colors.black, size: 40),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 20),
            child: CircleAvatar(
              radius: 20,
              backgroundImage: AssetImage('assets/Mask group-2.png'),
            ),
          ),
        ],
      ),
      drawer: Drawer(
        backgroundColor: Colors.white,
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              child: Text('Menu', style: TextStyle(fontSize: 24)),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('Home'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text('Settings'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text('Logout'),
              onTap: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const AuthScreen()),
                );
              },
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.only(left: 30),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    "Choose the",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w400,
                      fontFamily: "Poppins",
                    ),
                  ),
                  Text(
                    "Food you love",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      fontFamily: "Poppins",
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            //==================================================================
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: TextField(
                decoration: InputDecoration(
                  hintText: "Search for a food item",
                  hintStyle: const TextStyle(color: Color(0xFFBEBEBE)),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(
                    vertical: 0,
                    horizontal: 16,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: const BorderSide(color: Color(0xFFBEBEBE)),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 40),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: const Text(
                "Categories",
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  fontFamily: "Poppins",
                ),
              ),
            ),
            const SizedBox(height: 20),

            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: List.generate(categories.length, (index) {
                  bool isActive = selectedIndex == index;
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedIndex = index;
                        pageController.jumpToPage(index);
                      });
                    },
                    child: Container(
                      width: 110,
                      height: 70,
                      margin: const EdgeInsets.only(right: 12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: isActive ? Colors.red : Colors.grey.shade300,
                          width: 2,
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            categories[index]["icon"],
                            size: 28,
                            color: isActive ? Colors.red : Colors.black,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            categories[index]["title"],
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: isActive ? Colors.red : Colors.black,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ),
            ),

            const SizedBox(height: 90),

            //==============================================================================
            SizedBox(
              height: 280,
              child: PageView.builder(
                controller: pageController,
                onPageChanged: (categoryIndex) {
                  setState(() {
                    selectedIndex = categoryIndex;
                  });
                },
                itemCount: categories.length,
                itemBuilder: (context, categoryIndex) {
                  final category = categories[categoryIndex];
                  final items = category["items"] as List;

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Text(
                          category["title"],
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),

                      SizedBox(
                        height: 220,
                        child: PageView.builder(
                          controller: itemPageControllers[categoryIndex],
                          onPageChanged: (itemIndex) {
                            setState(() {
                              currentItemIndex[categoryIndex] = itemIndex;
                            });
                          },
                          itemCount: items.length,
                          itemBuilder: (context, itemIndex) {
                            final item = items[itemIndex];

                            return Stack(
                              children: [
                                Container(
                                  width: 160,
                                  margin: const EdgeInsets.symmetric(
                                    horizontal: 120,
                                  ),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(16),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black12,
                                        blurRadius: 6,
                                        offset: Offset(0, 3),
                                      ),
                                    ],
                                    gradient:
                                        itemIndex ==
                                            currentItemIndex[categoryIndex]
                                        ? const LinearGradient(
                                            colors: [
                                              Color(0xFFFF0036),
                                              Color(0xFFFF6787),
                                            ],
                                            begin: Alignment.topLeft,
                                            end: Alignment.bottomRight,
                                          )
                                        : null,
                                    color:
                                        itemIndex ==
                                            currentItemIndex[categoryIndex]
                                        ? null
                                        : Colors.white,
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      ClipRRect(
                                        borderRadius:
                                            const BorderRadius.vertical(
                                              top: Radius.circular(16),
                                            ),
                                        child: Image.asset(
                                          item["image"],
                                          height: 100,
                                          width: double.infinity,
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(8),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              item["name"],
                                              style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                color:
                                                    itemIndex ==
                                                        currentItemIndex[categoryIndex]
                                                    ? Colors.white
                                                    : Colors.black,
                                              ),
                                            ),
                                            Row(
                                              children: List.generate(5, (
                                                starIndex,
                                              ) {
                                                return Icon(
                                                  Icons.star,
                                                  size: 16,
                                                  color:
                                                      starIndex < item["stars"]
                                                      ? (itemIndex ==
                                                                currentItemIndex[categoryIndex]
                                                            ? Colors.yellow
                                                            : Colors.orange)
                                                      : Colors.grey.shade300,
                                                );
                                              }),
                                            ),
                                            const SizedBox(height: 6),
                                            Text(
                                              "\$${item["price"].toStringAsFixed(2)}",
                                              style: TextStyle(
                                                fontWeight: FontWeight.w600,
                                                color:
                                                    itemIndex ==
                                                        currentItemIndex[categoryIndex]
                                                    ? Colors.white
                                                    : Colors.red,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                Positioned(
                                  bottom: 10,
                                  right: 7,
                                  child: Container(
                                    width: 50,
                                    height: 50,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: const Color(0xFFFF0036),
                                      border: Border.all(
                                        color: Colors.white,
                                        width: 5,
                                      ),
                                    ),
                                    child: IconButton(
                                      padding: EdgeInsets.zero,
                                      icon: const Icon(
                                        Icons.add_shopping_cart,
                                        color: Colors.white,
                                        size: 22,
                                      ),
                                      onPressed: () {
                                        showModalBottomSheet(
                                          context: context,
                                          shape: const RoundedRectangleBorder(
                                            borderRadius: BorderRadius.vertical(
                                              top: Radius.circular(25),
                                            ),
                                          ),
                                          backgroundColor: Colors.white,
                                          builder: (context) {
                                            return FoodDetailsBottomSheet(
                                              item: item,
                                              onAddToCart: () {
                                                Navigator.pop(context);
                                                showDialog(
                                                  context: context,
                                                  builder: (context) => AlertDialog(
                                                    title: const Text(
                                                      "Add to Cart",
                                                    ),
                                                    content: Text(
                                                      "${item["name"]} added to your cart!",
                                                    ),
                                                    actions: [
                                                      TextButton(
                                                        onPressed: () =>
                                                            Navigator.pop(
                                                              context,
                                                            ),
                                                        child: const Text("OK"),
                                                      ),
                                                    ],
                                                  ),
                                                );
                                              },
                                            );
                                          },
                                        );
                                      },
                                    ),
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 10),
                      // Dots indicator
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(
                          items.length,
                          (dotIndex) => Container(
                            margin: const EdgeInsets.symmetric(horizontal: 3),
                            width: currentItemIndex[categoryIndex] == dotIndex
                                ? 6
                                : 6,
                            height: 6,
                            decoration: BoxDecoration(
                              color: currentItemIndex[categoryIndex] == dotIndex
                                  ? Colors.red
                                  : Colors.grey.shade400,
                              borderRadius: BorderRadius.circular(3),
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
