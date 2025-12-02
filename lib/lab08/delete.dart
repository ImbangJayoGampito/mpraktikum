import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:toastification/toastification.dart';
Future<void> deletePost(int id) async {
  final response = await http.delete(
    Uri.parse('https://dummyjson.com/users/$id'),
  );
  if (response.statusCode == 200) {
    
    print('Data berhasil dihapus');
  } else {
    throw Exception('Gagal menghapus data');
  }
}
