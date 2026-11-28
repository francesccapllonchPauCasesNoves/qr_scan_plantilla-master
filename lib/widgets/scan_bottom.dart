import 'package:flutter/material.dart';
import 'package:flutter_barcode_scanner/flutter_barcode_scanner.dart';
import 'package:provider/provider.dart';
import 'package:qr_scan/models/scan_model.dart';
import 'package:qr_scan/providers/scan_list_provider.dart';
import 'package:qr_scan/utils/utils.dart';

class ScanButton extends StatelessWidget {
  const ScanButton({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      elevation: 0,
      child: const Icon(
        Icons.filter_center_focus,
      ),
      onPressed: () async{
        print('Botó polsat!');
        //String barcodeScanRes1 = 'https://paucasesnovescifp.cat/';
        String barcodeScanRes = 'geo:39.9131828,3.0542862';

        // String barcodeScanRes = await FlutterBarcodeScanner.scanBarcode(
        //   '#3D8BEF','Cancellar',false,ScanMode.QR
        // );


        final scansListProvider =
            Provider.of<ScanListProvider>(context, listen: false);
        scansListProvider.nouScan(barcodeScanRes);        
        ScanModel nouScan = ScanModel(valor: barcodeScanRes);
        scansListProvider.nouScan(barcodeScanRes);
        launchURL(context, nouScan);
      },
    );
  }
}
