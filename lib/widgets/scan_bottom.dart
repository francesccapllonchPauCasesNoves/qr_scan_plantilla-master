import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:qr_scan/providers/scan_list_provider.dart';

class ScanButton extends StatelessWidget {
  const ScanButton({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      elevation: 0,
      child: const Icon(
        Icons.filter_center_focus,
      ),
      onPressed: () {
        print('Botó polsat!');
        String barcodeScanRes = 'geo:wef';
        final scansListProvider = 
          Provider.of<ScanListProvider>(context, listen: false);
        scansListProvider.nouScan(barcodeScanRes);
        String barcodeScanRes1 = 'https:\\wefwe';
        scansListProvider.nouScan(barcodeScanRes1);

      },
    );
  }
}
