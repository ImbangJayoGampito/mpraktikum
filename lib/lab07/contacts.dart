import 'package:flutter/material.dart';

class Contact {
  String name;
  String phoneNumber;
  String email;
  String address;
  DateTime birthday;
  bool isFavorite;

  Contact({
    required this.name,
    required this.phoneNumber,
    required this.email,
    required this.address,
    required this.birthday,
    this.isFavorite = false,
  });
}

class ContactListView extends StatelessWidget {
  final List<Contact> contacts = [
    Contact(
      name: 'Aisha Rahma',
      phoneNumber: '081234567890',
      email: 'aisha.rahma@example.com',
      address: 'Jl. Merdeka No. 10, Padang',
      birthday: DateTime(1995, 4, 12),
      isFavorite: true,
    ),
    Contact(
      name: 'Budi Santoso',
      phoneNumber: '082345678901',
      email: 'budi.santoso@example.com',
      address: 'Jl. Sudirman No. 25, Jakarta',
      birthday: DateTime(1990, 7, 23),
    ),
    Contact(
      name: 'Citra Dewi',
      phoneNumber: '083456789012',
      email: 'citra.dewi@example.com',
      address: 'Jl. Diponegoro No. 5, Bandung',
      birthday: DateTime(1998, 11, 5),
      isFavorite: true,
    ),
    Contact(
      name: 'Dedi Pratama',
      phoneNumber: '084567890123',
      email: 'dedi.pratama@example.com',
      address: 'Jl. Gajah Mada No. 8, Surabaya',
      birthday: DateTime(1988, 2, 17),
    ),
    Contact(
      name: 'Eka Lestari',
      phoneNumber: '085678901234',
      email: 'eka.lestari@example.com',
      address: 'Jl. Ahmad Yani No. 3, Yogyakarta',
      birthday: DateTime(1993, 9, 30),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Kontak')),
      body: ListView.builder(
        itemCount: contacts.length,
        itemBuilder: (context, index) {
          final contact = contacts[index];
          return ListTile(
            leading: CircleAvatar(child: Text(contact.name[0])),
            title: Text(contact.name),
            subtitle: Text('${contact.phoneNumber}\n${contact.email}'),
            isThreeLine: true,
            trailing: Icon(Icons.phone),
            onTap: () {},
          );
        },
      ),
    );
  }
}
