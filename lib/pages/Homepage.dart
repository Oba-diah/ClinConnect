// ignore_for_file: use_key_in_widget_constructors, non_constant_identifier_names, unused_import
import 'package:cliniconnect_app/Pages/Emergency.dart';
import 'package:cliniconnect_app/Pages/homepage.dart';
import 'package:cliniconnect_app/pages/Pharmacy.dart' hide Pharmacy;
import 'package:flutter/material.dart';
import 'package:cliniconnect_app/Pages/Home.dart';
import 'package:cliniconnect_app/Pages/Repository.dart';
import 'package:cliniconnect_app/Pages/Nutrition.dart';
import 'package:cliniconnect_app/Pages/Pharmacy.dart';




class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int currentIndex = 0; // to keep track of the current page index
  final List<Widget> pages = [HomeContent(), Nutrition(), Emergency(), Repository(), Pharmacy()]; // list of pages to display

  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          // Sidebar
          Container(
            width: 220,
            color: Colors.teal.shade50,
            child: Column(
              children: [
                const SizedBox(height: 40),
                const Text("FAUGET", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 30),
                buildMenuItem(Icons.dashboard, "Dashboard", true),
                buildMenuItem(Icons.calendar_today, "Appointment", false),
                buildMenuItem(Icons.person, "Doctor", false),
                buildMenuItem(Icons.message, "Message", false),
                buildMenuItem(Icons.payment, "Payment", false),
              ],
            ),
          ),

          // Main Content
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  // Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("Search here...",
                          style: TextStyle(color: Colors.grey)),
                      Row(
                        children: const [
                          CircleAvatar(),
                          SizedBox(width: 10),
                          Text("Yael Amari")
                        ],
                      )
                    ],
                  ),

                  const SizedBox(height: 20),

                  // Banner
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.teal,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                "Comprehensive Health Service Offered Here",
                                style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold),
                              ),
                              const SizedBox(height: 10),
                              Row(
                                children: [
                                  ElevatedButton(
                                    onPressed: () {},
                                    child: const Text("Get Started"),
                                  ),
                                  const SizedBox(width: 10),
                                  OutlinedButton(
                                    onPressed: () {},
                                    child: const Text("Learn More"),
                                  )
                                ],
                              )
                            ],
                          ),
                        ),
                        const Icon(Icons.medical_services,
                            size: 80, color: Colors.white)
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Features
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      buildFeature("Hospital", Icons.local_hospital),
                      buildFeature("Doctor", Icons.person),
                      buildFeature("Lab", Icons.science),
                      buildFeature("Pharmacy", Icons.local_pharmacy),
                      buildFeature("Insurance", Icons.shield),
                    ],
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget buildMenuItem(IconData icon, String title, bool active) {
   // ignore: prefer_typing_uninitialized_variables
    return ListTile(
      leading: Icon(icon, color: active ? Colors.teal : Colors.grey),
      title: Text(title),
      selected: active,
    );
  }

  Widget buildFeature(String title, IconData icon) {
    return Container(
      width: 100,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 5)
        ],
      ),
      child: Column(
        children: [
          Icon(icon, size: 30, color: Colors.teal),
          const SizedBox(height: 5),
          Text(title)
        ],
      ),
    );
  }
}
class HomeContent extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.all(8),
      children: [
        Image.asset('assets/images/officers.jpg'),
        Image.asset('assets/images/doctors.jpg'),
        // add more images as needed
      ],
    );
  }
}