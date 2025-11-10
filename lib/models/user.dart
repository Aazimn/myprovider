
class User {
  String? refresh;
  String? access;
  int? id;
  String? name;
  String? place;
  String? email;

  User({this.refresh, this.access, this.id, this.name, this.place, this.email});

  User.fromJson(Map<String, dynamic> json) {
    if(json["refresh"] is String) {
      refresh = json["refresh"];
    }
    if(json["access"] is String) {
      access = json["access"];
    }
    if(json["id"] is int) {
      id = json["id"];
    }
    if(json["name"] is String) {
      name = json["name"];
    }
    if(json["place"] is String) {
      place = json["place"];
    }
    if(json["email"] is String) {
      email = json["email"];
    }
  }

  static List<User> fromList(List<Map<String, dynamic>> list) {
    return list.map(User.fromJson).toList();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["refresh"] = refresh;
    _data["access"] = access;
    _data["id"] = id;
    _data["name"] = name;
    _data["place"] = place;
    _data["email"] = email;
    return _data;
  }
}