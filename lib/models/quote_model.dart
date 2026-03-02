import 'package:flutter/material.dart';

class QuoteModel {
  final int id;
  final String content;
  final String author;
  final Color backgroundColor;

  QuoteModel({
    required this.id,
    required this.content,
    required this.author,
    required this.backgroundColor,
  });
}