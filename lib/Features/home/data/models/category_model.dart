class CategoryModel {
  int? id;
  String? arabicName;
  String? englishName;
  String? description;
  List<Topic>? topics;

  CategoryModel({
    this.id,
    this.arabicName,
    this.englishName,
    this.description,
    this.topics,
  });

  CategoryModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    arabicName = json['arabicName'];
    englishName = json['englishName'];
    description = json['description'];
    if (json['topics'] != Topic) {
      topics = <Topic>[];
      json['topics'].forEach((v) {
        topics!.add(new Topic.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['arabicName'] = this.arabicName;
    data['englishName'] = this.englishName;
    data['description'] = this.description;
    if (this.topics != Topic) {
      data['topics'] = this.topics!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Topic {
  int? id;
  String? name;
  String? slug;

  Topic({
    this.id,
    this.name,
    this.slug,
  });

  Topic.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    slug = json['slug'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['slug'] = this.slug;
    return data;
  }

}
