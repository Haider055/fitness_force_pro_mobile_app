// import 'package:flutter/material.dart';
// import 'package:mobile_scanner/mobile_scanner.dart';

// void main() {
//   runApp(
//     const MaterialApp(title: 'Mobile Scanner Example', home: _ExampleHome()),
//   );
// }

// class MobileScannerSimple extends StatefulWidget {
//   /// Constructor for simple Mobile Scanner example
//   const MobileScannerSimple({super.key});

//   @override
//   State<MobileScannerSimple> createState() => _MobileScannerSimpleState();
// }

// class _MobileScannerSimpleState extends State<MobileScannerSimple> {
//   Barcode? _barcode;

//   Widget _barcodePreview(Barcode? value) {
//     if (value == null) {
//       return const Text(
//         'Scan something!',
//         overflow: TextOverflow.fade,
//         style: TextStyle(color: Colors.white),
//       );
//     }

//     return Text(
//       value.displayValue ?? 'No display value.',
//       overflow: TextOverflow.fade,
//       style: const TextStyle(color: Colors.white),
//     );
//   }

//   void _handleBarcode(BarcodeCapture barcodes) {
//     if (mounted) {
//       setState(() {
//         _barcode = barcodes.barcodes.firstOrNull;
//       });
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Simple Mobile Scanner')),
//       backgroundColor: Colors.black,
//       body: Stack(
//         children: [
//           MobileScanner(onDetect: _handleBarcode),
//           Align(
//             alignment: Alignment.bottomCenter,
//             child: Container(
//               alignment: Alignment.bottomCenter,
//               height: 100,
//               color: const Color.fromRGBO(0, 0, 0, 0.4),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                 children: [
//                   Expanded(child: Center(child: _barcodePreview(_barcode))),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// /// Homepage for example app with selection between basic and advanced screen.
// class _ExampleHome extends StatelessWidget {
//   const _ExampleHome();

//   Widget _buildItem(
//     BuildContext context,
//     String label,
//     String subtitle,
//     Widget page,
//     IconData icon,
//   ) {
//     return GestureDetector(
//       onTap: () {
//         Navigator.of(
//           context,
//         ).push(MaterialPageRoute<void>(builder: (context) => page));
//       },
//       child: Card(
//         elevation: 5,
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
//         margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
//         child: Padding(
//           padding: const EdgeInsets.all(16),
//           child: Row(
//             children: [
//               Icon(icon, size: 40, color: Colors.blueAccent),
//               const SizedBox(width: 20),
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       label,
//                       style: const TextStyle(
//                         fontSize: 18,
//                         fontWeight: FontWeight.w600,
//                       ),
//                     ),
//                     const SizedBox(height: 5),
//                     Text(
//                       subtitle,
//                       style: const TextStyle(fontSize: 14, color: Colors.grey),
//                     ),
//                   ],
//                 ),
//               ),
//               const Icon(Icons.arrow_forward_ios, color: Colors.grey),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text(
//           'Mobile Scanner Example',
//           style: TextStyle(fontWeight: FontWeight.bold),
//         ),
//         centerTitle: true,
//         backgroundColor: Colors.blueAccent,
//         elevation: 0,
//       ),
//       body: Container(
//         decoration: const BoxDecoration(
//           gradient: LinearGradient(
//             colors: [Colors.blueAccent, Colors.lightBlue],
//             begin: Alignment.topCenter,
//             end: Alignment.bottomCenter,
//           ),
//         ),
//         child: Center(
//           child: ListView(
//             physics: const BouncingScrollPhysics(),
//             children: [
//               const SizedBox(height: 20),
//               _buildItem(
//                 context,
//                 'Simple Mobile Scanner',
//                 'Example of a simple mobile scanner instance without defining '
//                     'a controller.',
//                 const MobileScannerSimple(),
//                 Icons.qr_code_scanner,
//               ),
//               _buildItem(
//                 context,
//                 'Advanced Mobile Scanner',
//                 'Example of an advanced mobile scanner instance with a '
//                     'controller, and multiple control widgets.',
//                 const MobileScannerSimple(),
//                 Icons.settings_remote,
//               ),
//               // TODO(juliansteenbakker): Fix picklist example
//               // _buildItem(
//               //   context,
//               //   'Mobile Scanner with Crosshair',
//               //  'Example of a mobile scanner instance with a crosshair, that '
//               //       'only detects barcodes which the crosshair hits.',
//               //   const BarcodeScannerPicklist(),
//               //   Icons.list,
//               // ),
//               const SizedBox(height: 20),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'dart:io';

import 'package:cfc_student_app/Controllers/MarkAttendanceController.dart';
import 'package:cfc_student_app/Others/HeadingText.dart';
import 'package:cfc_student_app/Others/MyButton.dart';
import 'package:cfc_student_app/Others/Commons.dart';
import 'package:cfc_student_app/assets/MyColors.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:qr_code_scanner_plus/qr_code_scanner_plus.dart';

class QRViewExample extends StatefulWidget {
  const QRViewExample({Key? key}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _QRViewExampleState();
}

class _QRViewExampleState extends State<QRViewExample> {
  final GlobalKey qrKey = GlobalKey(debugLabel: 'QR');
  Barcode? result;
  QRViewController? controller;
  MarkAttendanceController attendanceController =
      Get.put(MarkAttendanceController());
  late String userId;
  late String comingFeeDate;
  @override
  void initState() {
    super.initState();
    getSavedData();
  }

  void getSavedData() async {
    userId = Commons.member.id;
    comingFeeDate = Commons.member.comingFeeDate;
  }

  // In order to get hot reload to work we need to pause the camera if the platform
  // is android, or resume the camera if the platform is iOS.
  @override
  void reassemble() {
    super.reassemble();
    if (Platform.isAndroid) {
      controller!.pauseCamera();
    } else if (Platform.isIOS) {
      controller!.resumeCamera();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: <Widget>[
          Expanded(
            flex: 6,
            child: Stack(
              children: [
                QRView(
                  key: qrKey,
                  onQRViewCreated: _onQRViewCreated,
                ),
                Center(
                  child: SvgPicture.asset("lib/assets/icons/scanIcon.svg"),
                ),
                Positioned(
                    top: 0,
                    child: SizedBox(
                      width: MediaQuery.of(context).size.width,
                      height: 60,
                      child: Container(
                        color: Colors.black.withOpacity(0.3),
                      ),
                    )),
                Positioned(
                    bottom: 0,
                    child: SizedBox(
                      width: MediaQuery.of(context).size.width,
                      height: 60,
                      child: Container(
                        color: Colors.black.withOpacity(0.3),
                      ),
                    )),
                Positioned(
                    left: 0,
                    child: SizedBox(
                      width: 40,
                      height: MediaQuery.of(context).size.height,
                      child: Container(
                        color: Colors.black.withOpacity(0.3),
                      ),
                    )),
                Positioned(
                    right: 0,
                    height: MediaQuery.of(context).size.height,
                    child: SizedBox(
                      width: 40,
                      child: Container(
                        color: Colors.black.withOpacity(0.3),
                      ),
                    ))
              ],
            ),
          ),
          Expanded(
            flex: 1,
            child: Card(
              elevation: 0,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(2)),
              color: Colors.white,
              child: Center(
                child: Text("Scan QR-Code to Mark Attendance",
                    textAlign: TextAlign.start,
                    style: TextStyle(
                        color: Colors.black,
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        fontFamily: 'Poppins')),
              ),
            ),
          )
        ],
      ),
    );
  }

  void _onQRViewCreated(QRViewController controller) {
    this.controller = controller;
    controller.scannedDataStream.listen((scanData) async {
      // Fluttertoast.showToast(msg: scanData.code.toString());
      if (scanData.code != null) {
        controller.pauseCamera();
        await attendanceController.pleaseMarkAttendance(
            userId, scanData.code.toString(), comingFeeDate);
      }
    });
  }
}
