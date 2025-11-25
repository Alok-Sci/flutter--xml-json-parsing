import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:xml/xml.dart';
import 'package:xml_json_parsing/person_model.dart';

class JsonXmlResponseScreen extends StatefulWidget {
  const JsonXmlResponseScreen({super.key});

  @override
  State<JsonXmlResponseScreen> createState() => _JsonXmlResponseScreenState();
}

class _JsonXmlResponseScreenState extends State<JsonXmlResponseScreen> {
  late final Future<String> _xmlFuture;
  late final Future<String> _jsonFuture;

  @override
  void initState() {
    super.initState();

    /// load XML and JSON futures
    _xmlFuture = loadXML();
    _jsonFuture = loadJSON();
  }

  /// Load XML String from Asset file
  Future<String> loadXML() async {
    return await DefaultAssetBundle.of(context).loadString("assets/person.xml");
  }

  /// Load JSON String form Asset file
  Future<String> loadJSON() async {
    return await DefaultAssetBundle.of(context)
        .loadString("assets/person.json");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Parsing JSON & XML Data"),
        backgroundColor: ColorScheme.of(context).primary,
        foregroundColor: ColorScheme.of(context).onPrimary,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// listen to the xml string loading asynchronous task and rebuild the UI accordingly
              FutureBuilder(
                future: _xmlFuture,
                initialData: "...loading xml",
                builder: (context, data) {
                  if (data.connectionState == ConnectionState.done) {
                    // parse data from xml
                    final personXml = XmlDocument.parse(data.data!);
                    final person = Person.fromXml(personXml);
                    return Center(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Divider(),
                          Text("XML", style: TextTheme.of(context).titleLarge),
                          Divider(),
                          Text("Raw Data: ${data.data!}"),
                          Divider(),
                          Text("Xml Data: $personXml"),
                          Divider(),
                          Text("Person Object (toXml): ${person.toXml()}"),
                          Divider(),
                          Text("Person Object: ${person.toString()}"),
                        ],
                      ),
                    );
                  }
                  return SizedBox.shrink();
                },
              ),

              Divider(),

              /// listen to the json string loading asynchronous task and rebuild the UI accordingly
              FutureBuilder(
                future: _jsonFuture,
                initialData: "...loading json",
                builder: (context, data) {
                  if (data.connectionState == ConnectionState.done) {
                    // parse string into json object
                    final personJson = jsonDecode(data.data!);

                    // parse json into Dart Object
                    final person = Person.fromJson(personJson);

                    return Center(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("JSON", style: TextTheme.of(context).titleLarge),
                          Divider(),
                          Text("Raw Data: ${data.data!}"),
                          Divider(),
                          Text("Json Data: $personJson"),
                          Divider(),
                          Text("Person Object (toJson): ${person.toJson()}"),
                          Divider(),
                          Text("Person Object: ${person.toString()}"),
                        ],
                      ),
                    );
                  }
                  return SizedBox.shrink();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
