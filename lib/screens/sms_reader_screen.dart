import 'package:another_telephony/telephony.dart';
import 'package:app_week_9_bai_1/services/sms_service.dart';
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';

class SmsReaderScreen extends StatefulWidget {
  const SmsReaderScreen({super.key});

  @override
  State<SmsReaderScreen> createState() => _SmsReaderScreenState();
}

class _SmsReaderScreenState extends State<SmsReaderScreen> {
  final SmsService _smsService = SmsService();
  List<SmsMessage> _messages = [];

  @override
  void initState() {
    super.initState();
    _loadSms();
  }

  void _loadSms() async {
    if (await Permission.sms.request().isGranted) {
      final data = await _smsService.getSms();
      setState(() => _messages = data);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('SMS Reader')),
      body: ListView.builder(
        itemCount: _messages.length,
        itemBuilder: (context, index) {
          final sms = _messages[index];
          return ListTile(
            title: Text(sms.body ?? ""),
            subtitle: Text("Từ: ${sms.address ?? ""}"),
          );
        },
      ),
    );
  }
}