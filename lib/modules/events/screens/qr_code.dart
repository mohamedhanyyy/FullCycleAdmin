import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:newflutter/modules/events/cubit/chechin_cubit.dart';
import 'package:newflutter/services/navigation/navigation.dart';
import 'package:qr_code_scanner_plus/qr_code_scanner_plus.dart';

class QRScreen extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => _QRScreenState();
}

class _QRScreenState extends State<QRScreen> {
  final qrKey = GlobalKey(debugLabel: 'QR');
  QRViewController? controller;
  String? scannedData;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(' QR قم بمسح رمز ال '), centerTitle: true),
      body: Column(
        children: [
          Expanded(
            flex: 4,
            child: QRView(
              key: qrKey,
              onQRViewCreated: _onQRViewCreated,
            ),
          ),
          if (scannedData != null)
            Expanded(
              child: Center(child: Text('Scanned: $scannedData')),
            ),
        ],
      ),
    );
  }

  void _onQRViewCreated(QRViewController controller) {
    this.controller = controller;
    controller.scannedDataStream.listen((scanData) {
      setState(() {
        scannedData = scanData.code;
      });

      controller.pauseCamera();
      AppNavigation.pop();
      context.read<CheckinCubit>().checkIn(id: scanData.code!);
    });
  }
}
