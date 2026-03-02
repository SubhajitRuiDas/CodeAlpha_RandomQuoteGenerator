import 'package:flutter/material.dart';
import 'package:random_quote_showing_app/data/quotes_data.dart';
import 'package:random_quote_showing_app/models/quote_model.dart';

class NewQuoteAddScreen extends StatefulWidget {
  const NewQuoteAddScreen({super.key});

  @override
  State<NewQuoteAddScreen> createState() => _NewQuoteAddScreenState();
}

class _NewQuoteAddScreenState extends State<NewQuoteAddScreen> {
  final quoteTextController = TextEditingController();

  void addNewQuote(String quoteContent) {
    quotesList.add(
      QuoteModel(id: quotesList.length+1, content: quoteContent, author: "Subhajit", backgroundColor: Colors.greenAccent),
    );
    Navigator.pop(context, true);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF7B2CBF),
      appBar: AppBar(
        title: const Text("Add New Quote"),
        centerTitle: true,
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        elevation: 1,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: double.infinity,
                height: 200,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: Colors.black,
                    width: 1.5,
                  ),
                ),
                child: TextField(
                  maxLines: null,
                  expands: true,
                  controller: quoteTextController,
                  textAlignVertical: TextAlignVertical.top,
                  decoration: InputDecoration(
                    hintText: "Write your quote here...",
                    border: InputBorder.none,
                  ),
                  style: TextStyle(
                    fontSize: 16,
                  ),
                ),
              ),

              const SizedBox(height: 28),

              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    addNewQuote(quoteTextController.text);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    "Add Quote",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}