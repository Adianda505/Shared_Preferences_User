import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class UserProvider {
  read (String key) async{
    final prefs = await SharedPreferences.getInstance();
    String? data = prefs.getString(key);
    if (data == null) return null;
    return json.decode(data);
  }

  save( String key, value) async{
    final prefs = await SharedPreferences.getInstance();
    
    prefs.setString(key, json.encode( value));
  }


}