import 'dart:io';

import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DbProvider {

  static Database? _database; 

  static final DbProvider db = DbProvider._();

  DbProvider._();

  Future<Database> get database async {
    if(_database != null) _database = await initDB();
    _database = await initDB();

    return _database!;
  }


  Future<Database> initDB()async{

    Directory documentsDirectory = await getApplicationCacheDirectory();
    final path = join(documentsDirectory.path, "Scans.db");
    print(path);
    
    return await openDatabase(
      path, 
      version: 1,
      onOpen: (db) {},
      onCreate: (Database db, int version) async{
        await db.execute('''
        CREATE TABLE SCANS(
          id INTEGER PRIMARY KEY,
          tipus TEXT,
          valor TEXT
        )
        ''');
      }
    );
  }
}