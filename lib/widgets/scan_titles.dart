import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:qr_scan/providers/scan_list_provider.dart';
import 'package:qr_scan/utils/utils.dart';

class ScanTitles extends StatelessWidget {
  final String tipus;
  const ScanTitles({Key? key, required this.tipus}) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    final scansListProvider = Provider.of<ScanListProvider>(context);
    final scans = scansListProvider.scans;
    final scanListProvider = Provider.of<ScanListProvider>(context);
    return ListView.builder(
      
      itemCount: scans.length,
      itemBuilder: (_, index) => Dismissible(
        key: UniqueKey(),
        background: Container(color: Colors.red,
        child: Align(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Icon(Icons.delete_forever),
            ),
            alignment: Alignment.centerRight,
          ),
        ),
        onDismissed: (DismissDirection direccio){
          Provider.of<ScanListProvider>(context,listen: false)
          .esborrarPerId(scans[index].id!);
        },
        child: ListTile(
          leading: const Icon(Icons.home_outlined),
          title: Text(scans[index].valor),
          subtitle: Text(scans[index].id.toString()),
          trailing: const Icon(Icons.keyboard_arrow_right_outlined),
          onTap: () {
            launchURL(context, scans[index]);
          },  
        ),
      ),
    );

  }
}