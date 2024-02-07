import 'dart:convert' as convert;

toList(data) {
  List<Map<String, dynamic>> outcome = [];
  data = convert.jsonDecode(data);
  for(var dat in data) {
    outcome.add(dat);
  }
  return outcome;
}