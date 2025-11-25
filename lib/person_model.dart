import 'package:xml/xml.dart';

class Person {
  final String firstName, email;
  final String? lastName;
  final List<String> skills;

  Person({
    required this.firstName,
    this.lastName,
    required this.email,
    this.skills = const <String>[],
  });

  @override
  String toString() {
    return "Person(firstName: $firstName, lastName: $lastName, email: $email, skills: ${skills.join(", ")})";
  }

  /// json serialization/deserialization operation
  /// Convert from JSON to a Dart object
  factory Person.fromJson(Map<String, dynamic> json) => Person(
      firstName: json['firstName'],
      lastName: json['lastName'],
      email: json['email'],
      skills: List.castFrom(json['skills']));

  /// Convert from a Dart object to JSON
  Map<String, dynamic> toJson() => {
        "firstName": firstName,
        "lastName": lastName,
        "email": email,
        "skills": skills.join(", "),
      };

  // xml serialization/deserialization operation
  factory Person.fromXml(XmlDocument xml) {
    final person = xml.getElement('Person');
    return Person(
      firstName: person!.getElement('FirstName')!.innerText,
      lastName: person.getElement('LastName')?.innerText,
      email: person.getElement("Email")!.innerText,
      skills: person
              .getElement('Skills')
              ?.findAllElements("Skill")
              .map((skill) => skill.innerText)
              .toList() ??
          [],
    );
  }

  XmlDocument toXml() {
    final builder = XmlBuilder();

    builder.element("Person", nest: () {
      builder.xml("<FirstName>$firstName</FirstName>");
      builder.xml("<LastName>$lastName</LastName>");
      builder.xml("<Email>$email</Email>");
      builder.element("Skills", nest: () {
        for (String skill in skills) {
          builder.xml("<Skill>$skill</Skill>");
        }
      });
    });
    
    return builder.buildDocument();
  }
}
