class Questions {
  int? id;
  String? q;
  String? link;
  List<Answers>? answers;
  String? category;
  String? topic;

  Questions(
      {this.id, this.q, this.link, this.answers, this.category, this.topic});

  Questions.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    q = json['q'];
    link = json['link'];
    if (json['answers'] != null) {
      answers = <Answers>[];
      json['answers'].forEach((v) {
        answers!.add(new Answers.fromJson(v));
      });
    }
    category = json['category'];
    topic = json['topic'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['q'] = this.q;
    data['link'] = this.link;
    if (this.answers != null) {
      data['answers'] = this.answers!.map((v) => v.toJson()).toList();
    }
    data['category'] = this.category;
    data['topic'] = this.topic;
    return data;
  }
}

class Answers {
  String? answer;
  bool? isCorrect;  // غيرها من int? لـ bool?

  Answers({this.answer, this.isCorrect});

  Answers.fromJson(Map<String, dynamic> json) {
    answer = json['answer'];
    // هنا المشكلة - الـ t جاي int (0 أو 1) مش bool
    isCorrect = json['t'] == 1;  // ✅ حوّله لـ bool
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['answer'] = answer;
    data['t'] = isCorrect == true ? 1 : 0;  // ✅ ارجعه int تاني
    return data;
  }
}