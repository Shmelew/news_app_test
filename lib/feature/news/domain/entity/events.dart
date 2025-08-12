sealed class NewsEvents {}

class FetchData extends NewsEvents {
  FetchData({this.keywords, this.category});

  final String? category;
  final String? keywords;
}

class NextPage extends NewsEvents {}

class UpdateList extends NewsEvents {}
