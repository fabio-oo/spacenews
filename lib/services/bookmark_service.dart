import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class BookmarkService {

static const key =
"bookmark";

static Future save(
Map data,
) async {

final pref =
await SharedPreferences
.getInstance();

List<String> list =
pref.getStringList(
key,
) ??
[];

list.add(
jsonEncode(
data,
),
);

await pref.setStringList(
key,
list,
);
}

static Future<List>
load()
async{

final pref=
await SharedPreferences
.getInstance();

List<String>
data=

pref.getStringList(
key,
) ??
[];

return data
.map(
(e)=>
jsonDecode(
e,
),
)
.toList();
}

}