import 'package:flutter/material.dart';

class NewsView extends StatelessWidget {
  NewsView({Key? key}) : super(key: key);
  final List<Map<String, String>> newsData = [
    {
      "title": "Machine Breakdown Raises Urgent Maintenance",
      "date": "10 January 2024",
      "image": "https://picsum.photos/200",
    },
    {
      "title": "New Safety Regulations for Building A",
      "date": "8 January 2024",
      "image": "https://picsum.photos/210",
    },
    {
      "title": "Upcoming Preventive Schedule Released",
      "date": "5 January 2024",
      "image": "https://picsum.photos/220",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("News"), elevation: 1),
      body: ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: newsData.length,
        itemBuilder: (context, index) {
          return Container(
            margin: EdgeInsets.only(bottom: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 4,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(12),
                    bottomLeft: Radius.circular(12),
                  ),
                  child: Image.network(
                    newsData[index]["image"]!,
                    width: 110,
                    height: 90,
                    fit: BoxFit.cover,
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          newsData[index]["title"]!,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                        SizedBox(height: 6),
                        Text(
                          newsData[index]["date"]!,
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
