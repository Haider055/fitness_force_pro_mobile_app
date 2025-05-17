import 'package:flutter/material.dart';

class SendtoWA extends StatefulWidget {
  const SendtoWA({super.key});

  @override
  State<SendtoWA> createState() => _SendtoWAState();
}

class _SendtoWAState extends State<SendtoWA> {
  // static Future<void> sendMessage(String phone, String message) async {
  //   final uri =
  //       Uri.parse("https://wa.me/$phone?text=${Uri.encodeFull(message)}");

  //   if (await canLaunchUrl(uri)) {
  //     await launchUrl(uri, mode: LaunchMode.externalApplication);
  //   } else {
  //     throw 'Could not launch WhatsApp';
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: GestureDetector(
            onTap: () async {
              // sendMessage("923147569736", "Please Call ME");
              // final link = WhatsAppUnilink(
              //   phoneNumber: '+923147569736',
              //   text: "Hello from Flutter using whatsapp_unilink!",
              // );

              // await launchUrl(
              //   Uri.parse('$link'),
              //   mode: LaunchMode.externalApplication,
              // );
              // FlutterOpenWhatsapp.sendSingleMessage("923147569736", "Hello");
            },
            child: Padding(
              padding: const EdgeInsets.all(18.0),
              child: Text("click me"),
            )),
      ),
    );
  }
}
