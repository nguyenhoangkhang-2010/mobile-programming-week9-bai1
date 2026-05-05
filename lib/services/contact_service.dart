import 'package:flutter_contacts_service/flutter_contacts_service.dart';

class ContactService {
  Future<List<ContactInfo>> getContacts() async {
    return await FlutterContactsService.getContacts();
  }
}