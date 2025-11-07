import 'package:flutter/material.dart';
import 'package:searchorfilter/model/Product.dart';

class Homescreens extends StatefulWidget {
  const Homescreens({super.key});

  @override
  State<Homescreens> createState() => _HomescreensState();
}

class _HomescreensState extends State<Homescreens> {
  TextEditingController searchProductName =
      TextEditingController(); //jab text pel search

  List<Product> filterProduct = []; // oy vea ot domlai sin

  //yg override function pii stateFul
  @override
  //use vea pdol domlai dombong tv kan List
  void initState() {
    super.initState();
    //ber sin ot pass button search te oy filterProduct full UI sin
    filterProduct = productList;

    //user functionn nis oy vea show pel yg search text ey vea sujjestion oy
    searchProductName.addListener(
      () =>
          //pel search tv oy vea change UI pleam pleam jg hx trov use setState()
          setState(() {
            final userSearch = searchProductName.text.toLowerCase();
            //filter mk
            filterProduct = productList
                .where((item) => item.name.toLowerCase().contains(userSearch))
                .toList();
          }),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //Here is appBar
      appBar: AppBar(
        title: Text('Search or Filter data', style: TextStyle(fontSize: 30)),
        centerTitle: true,
      ),

      //Here is body
      body: SafeArea(
        //oy scroll dl jong kory
        child: SingleChildScrollView(
          child: Column(
            children: [
              //Search Something
              Center(
                child: Container(
                  width: 420,
                  height: 70,
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 206, 201, 201),
                    borderRadius: BorderRadius.circular(35),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(left: 15),
                    child: Center(
                      child: TextField(
                        controller: searchProductName,
                        //when i typing
                        style: TextStyle(
                          fontSize: 22,
                          color: const Color.fromARGB(255, 64, 63, 63),
                        ),
                        decoration: InputDecoration(
                          hint: Text(
                            'search something',
                            style: TextStyle(
                              fontSize: 22,
                              color: const Color.fromARGB(255, 64, 63, 63),
                            ),
                          ),
                          prefixIcon: Icon(Icons.search, size: 30),
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              //validate
              (filterProduct.isEmpty)
                  ? Text(
                      'No data Found',
                      style: TextStyle(
                        fontSize: 50,
                        color: const Color.fromARGB(255, 136, 132, 132),
                        fontWeight: FontWeight.w800,
                      ),
                    )
                  :
                    //ListView . builder
                    Container(
                      width: double.infinity,
                      height: 900,
                      child: ListView.builder(
                        itemCount: filterProduct.length,
                        itemBuilder: (context, index) {
                          return Card(
                            child: Row(
                              children: [
                                // Image
                                Container(
                                  width: 120,
                                  height: 120,
                                  decoration: BoxDecoration(
                                    //color: Colors.amber,
                                    image: DecorationImage(
                                      image: NetworkImage(
                                        '${filterProduct[index].image}',
                                      ),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                //Text
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        '${filterProduct[index].name}',
                                        style: TextStyle(
                                          fontSize: 25,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      Text(
                                        '\$${filterProduct[index].price}',
                                        style: TextStyle(
                                          fontSize: 20,
                                          color: Colors.redAccent,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                //Icoons
                                IconButton(
                                  onPressed: () {},
                                  icon: Icon(
                                    Icons.shopping_cart,
                                    size: 35,
                                    color: Colors.black,
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
            ],
          ),
        ),
      ),
    );
  }
}
