class User {

     String? name;
     String? age;
     String? address;

    User();

    User.fromJson(Map<String, dynamic>json) 
          : name = json['name'],
            age = json['age'],
            address = json['location'];

    Map<String, dynamic> toJson() => {
      'name' : name,
      'age'  :age,
      'address' : address,
    };
  }
