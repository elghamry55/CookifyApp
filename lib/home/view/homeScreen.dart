import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:untitled3/home/view/Description.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  List itmes = [];

  Future<dynamic> getData() async {
    final Dio dio = Dio();
    var response = await dio.get("https://dummyjson.com/recipes");
    var data = response.data["recipes"];
    itmes = data;
    return itmes;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepOrange,
        title: Text("git init" ,style: TextStyle(fontSize: 35,color: Colors.white ,fontWeight: FontWeight.w500),),
      ),
      body: FutureBuilder(
        future: getData(),
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            return Padding(
              padding: const EdgeInsets.all(15),
              child: Column(
                children: [
                  Card(
                    elevation: 5,
                    child: Container(
                      height: 50,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Center(
                        child: Padding(
                          padding: const EdgeInsets.all(10),
                          child: TextField(
                            onChanged: (value) {
                              setState(() {
                                itmes = itmes.where((item) =>
                                    item["name"].toString().toLowerCase().contains(value.toLowerCase())
                                ).toList();
                              });
                            },
                            decoration: InputDecoration(
                              prefixIcon: Icon(Icons.search_rounded, color: Colors.grey, size: 35),
                              hintText: "Search for your favorite food",
                              border: InputBorder.none,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 15),
                  Expanded(
                    child: GridView.count(
                      crossAxisCount: 2,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                      children: List.generate(itmes.length, (index) {
                        return InkWell(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => Description(
                                  name: itmes[index]["name"],
                                  image: itmes[index]["image"],
                                  ingredients: itmes[index]["ingredients"].toString(),
                                  instructions: itmes[index]["instructions"].toString(),
                                  rating: itmes[index]["rating"].toString(),
                                  prepTimeMinutes: itmes[index]["prepTimeMinutes"].toString(),
                                  caloriesPerServing: itmes[index]["caloriesPerServing"].toString(),
                                ),
                              ),
                            );
                          },

                          child: Card(
                            elevation: 10,
                            child: Column(
                              children: [
                                Expanded(
                                  child: Image.network(
                                    itmes[index]["image"],
                                    fit: BoxFit.cover,
                                    width: double.infinity,
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Text(
                                    itmes[index]["name"],
                                    style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }),
                    ),
                  ),
                ],
              ),
            );
          }
          if (snapshot.connectionState == ConnectionState.waiting) {
            return SpinKitDancingSquare(color: Colors.deepOrange, size: 100);
          }
          if (snapshot.hasError) {
            return Center(child: Text(snapshot.error.toString()));
          } else {
            return Text("Error");
          }
        },
      ),
    );
  }
}
