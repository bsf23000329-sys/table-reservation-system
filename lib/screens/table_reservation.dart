import 'package:flutter/material.dart';

class TableReservation extends StatefulWidget {
  @override
  State<TableReservation> createState() => _TableReservationState();
}

class _TableReservationState extends State<TableReservation> {
  String selectedTime = "19:30";
  String selectedGuests = "2";

  int selectedHotelIndex = 0;

  List<Map<String, String>> hotels = [
    {
      "name": "Royal Palace Hotel",
      "location": "Main City Road",
      "image": "assets/images/royalpalace.png"
    },
    {
      "name": "Ocean View Resort",
      "location": "Beach Side",
      "image": "assets/images/oceanview.png"
    },
    {
      "name": "Mountain Breeze Hotel",
      "location": "Hill Area",
      "image": "assets/images/mountainfreez.png"
    },
  ];

  void bookTable() {
    String hotelName = hotels[selectedHotelIndex]['name']!;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: Colors.pinkAccent,
        content: Text(
          "Booked at $hotelName\nTime: $selectedTime | Guests: $selectedGuests ✅",
          style: TextStyle(fontSize: 16),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFFF1F3),
      appBar: AppBar(
        backgroundColor: Colors.pinkAccent,
        title: Text("Table Reservation"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🔹 Title
            Text(
              "Select Your Hotel 🏨",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),

            // 🔹 Hotel List (Horizontal Scroll)
            SizedBox(
              height: 270,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: hotels.length,
                itemBuilder: (context, index) {
                  bool isSelected = index == selectedHotelIndex;

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedHotelIndex = index;
                      });
                    },
                    child: AnimatedContainer(
                      duration: Duration(milliseconds: 300),
                      width: 400, // Updated width
                      margin: EdgeInsets.only(right: 20),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        border: isSelected
                            ? Border.all(color: Colors.pinkAccent, width: 3)
                            : null,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.2),
                            blurRadius: 8,
                          )
                        ],
                        color: Colors.white,
                      ),
                      child: Column(
                        children: [
                          // 🔹 Image
                          ClipRRect(
                            borderRadius:
                            BorderRadius.vertical(top: Radius.circular(20)),
                            child: Image.asset(
                              hotels[index]['image']!,
                              height: 180,
                              width: 400, // Updated image width
                              fit: BoxFit.cover,
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.all(10),
                            child: Column(
                              children: [
                                Text(
                                  hotels[index]['name']!,
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 18),
                                ),
                                SizedBox(height: 5),
                                Text(
                                  hotels[index]['location']!,
                                  style: TextStyle(color: Colors.grey),
                                ),
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            SizedBox(height: 30),

            // 🔹 Selected Hotel Info
            Text(
              "Booking for: ${hotels[selectedHotelIndex]['name']}",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
            ),
            SizedBox(height: 25),

            // 🔹 Time Selection
            Text("Select Time",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
            SizedBox(height: 12),
            Wrap(
              spacing: 15,
              children: ["18:00","19:30","20:00","20:30","21:00"]
                  .map((time) {
                bool isSelected = time == selectedTime;
                return ChoiceChip(
                  label: Text(time, style: TextStyle(fontSize: 16)),
                  selected: isSelected,
                  selectedColor: Colors.pinkAccent,
                  backgroundColor: Colors.grey[200],
                  labelStyle: TextStyle(
                      color: isSelected ? Colors.white : Colors.black),
                  onSelected: (_) {
                    setState(() {
                      selectedTime = time;
                    });
                  },
                );
              }).toList(),
            ),

            SizedBox(height: 25),

            // 🔹 Guests Dropdown
            Row(
              children: [
                Text("Guests:",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                SizedBox(width: 20),
                DropdownButton<String>(
                  value: selectedGuests,
                  items: List.generate(10, (index) => (index + 1).toString())
                      .map((value) => DropdownMenuItem(
                    value: value,
                    child: Text("$value Guest${value != '1' ? 's' : ''}",
                        style: TextStyle(fontSize: 16)),
                  ))
                      .toList(),
                  onChanged: (value) {
                    setState(() {
                      selectedGuests = value!;
                    });
                  },
                ),
              ],
            ),

            SizedBox(height: 35),

            // 🔹 Book Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: bookTable,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.pinkAccent,
                  padding: EdgeInsets.symmetric(vertical: 20),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
                child: Text("Book Now",
                    style: TextStyle(fontSize: 20)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}