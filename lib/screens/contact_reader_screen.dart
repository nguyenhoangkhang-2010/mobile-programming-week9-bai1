import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:flutter_contacts_service/flutter_contacts_service.dart';
import '../services/contact_service.dart';

class ContactReaderScreen extends StatefulWidget {
  const ContactReaderScreen({super.key});

  @override
  State<ContactReaderScreen> createState() => _ContactReaderScreenState();
}

class _ContactReaderScreenState extends State<ContactReaderScreen> {
  final ContactService _contactService = ContactService();
  List<ContactInfo> _contacts = [];

  @override
  void initState() {
    super.initState();
    _loadContacts();
  }

  void _loadContacts() async {
    if (await Permission.contacts.request().isGranted) {
      final data = await _contactService.getContacts();
      setState(() => _contacts = data);
    }
  }

  @override
Widget build(BuildContext context) {
  return Scaffold(
    appBar: AppBar(title: const Text('Contacts Reader')),
    body: _contacts.isEmpty
        ? const Center(child: CircularProgressIndicator())
        : ListView.builder(
            itemCount: _contacts.length,
            itemBuilder: (context, index) {
              final contact = _contacts[index];
              String phone = (contact.phones != null && contact.phones!.isNotEmpty)
                  ? contact.phones!.first.value ?? ""
                  : "Không có số";
                return ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Colors.deepPurple.withOpacity(0.1),
                    child: const Icon(
                      Icons.person,
                      color: Colors.deepPurple,
                    ),
                  ),
                  title: Text(
                    contact.displayName ?? "Không tên",
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(phone),
                  trailing: const Icon(Icons.phone, color: Colors.green, size: 20),
                  onTap: () {
                  },
                );
              },
            ),
          );
        }
      }