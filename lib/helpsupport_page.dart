import 'package:flutter/material.dart';

class FAQPage extends StatefulWidget {
  @override
  _FAQPageState createState() => _FAQPageState();
}

class _FAQPageState extends State<FAQPage> {
  int _expandedIndex = 0;

  final List<Map<String, String>> faqList = [
    {
      "question": "Unable to login in and how to reset password?",
      "answer": "Details about Unable to login in and how to reset password"
    },
    {
      "question": "How to upload the prescription?",
      "answer": "Instructions on uploading the prescription"
    },
    {
      "question": "Status of my order?",
      "answer": "Check order status in 'My Orders' section"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Stack(
            children: [
              Positioned.fill(
                child: Image.asset(
                  'assets/images/stakeimg1.jpg',
                  fit: BoxFit.cover,
                ),
              ),
              Column(
                children: [
                  AppBar(
                    title: Text("FAQ", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black87)), // Changed title
                    backgroundColor: Colors.transparent,
                    elevation: 0,
                    leading: IconButton(
                      icon: Icon(Icons.arrow_back_ios_rounded, color: Colors.white),
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                    ),
                  ),
                  Expanded(
                    child: ListView.builder(
                      itemCount: faqList.length,
                      itemBuilder: (context, index) {
                        return Card(
                          margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 2,
                          child: Theme(
                            data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
                            child: ExpansionTile(
                              key: Key(index.toString()), // Important for state
                              initiallyExpanded: _expandedIndex == index,
                              onExpansionChanged: (expanded) {
                                setState(() {
                                  _expandedIndex = expanded ? index : -1;
                                });
                              },
                              title: Text(
                                faqList[index]["question"]!,
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(16.0),
                                  child: Text(
                                    faqList[index]["answer"]!,
                                    style: TextStyle(color: Colors.grey[700]),
                                  ),
                                )
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ],
            ),
        );
    }
}