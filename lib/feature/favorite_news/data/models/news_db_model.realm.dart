// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'news_db_model.dart';

// **************************************************************************
// RealmObjectGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
class NewsDbModel extends _NewsDbModel
    with RealmEntity, RealmObjectBase, RealmObject {
  NewsDbModel(
    String id, {
    String? author,
    String? content,
    String? description,
    DateTime? publishedAt,
    String? title,
    String? url,
    String? urlToImage,
    bool? isFavorite,
  }) {
    RealmObjectBase.set(this, 'id', id);
    RealmObjectBase.set(this, 'author', author);
    RealmObjectBase.set(this, 'content', content);
    RealmObjectBase.set(this, 'description', description);
    RealmObjectBase.set(this, 'publishedAt', publishedAt);
    RealmObjectBase.set(this, 'title', title);
    RealmObjectBase.set(this, 'url', url);
    RealmObjectBase.set(this, 'urlToImage', urlToImage);
    RealmObjectBase.set(this, 'isFavorite', isFavorite);
  }

  NewsDbModel._();

  @override
  String get id => RealmObjectBase.get<String>(this, 'id') as String;
  @override
  set id(String value) => RealmObjectBase.set(this, 'id', value);

  @override
  String? get author => RealmObjectBase.get<String>(this, 'author') as String?;
  @override
  set author(String? value) => RealmObjectBase.set(this, 'author', value);

  @override
  String? get content =>
      RealmObjectBase.get<String>(this, 'content') as String?;
  @override
  set content(String? value) => RealmObjectBase.set(this, 'content', value);

  @override
  String? get description =>
      RealmObjectBase.get<String>(this, 'description') as String?;
  @override
  set description(String? value) =>
      RealmObjectBase.set(this, 'description', value);

  @override
  DateTime? get publishedAt =>
      RealmObjectBase.get<DateTime>(this, 'publishedAt') as DateTime?;
  @override
  set publishedAt(DateTime? value) =>
      RealmObjectBase.set(this, 'publishedAt', value);

  @override
  String? get title => RealmObjectBase.get<String>(this, 'title') as String?;
  @override
  set title(String? value) => RealmObjectBase.set(this, 'title', value);

  @override
  String? get url => RealmObjectBase.get<String>(this, 'url') as String?;
  @override
  set url(String? value) => RealmObjectBase.set(this, 'url', value);

  @override
  String? get urlToImage =>
      RealmObjectBase.get<String>(this, 'urlToImage') as String?;
  @override
  set urlToImage(String? value) =>
      RealmObjectBase.set(this, 'urlToImage', value);

  @override
  bool? get isFavorite =>
      RealmObjectBase.get<bool>(this, 'isFavorite') as bool?;
  @override
  set isFavorite(bool? value) => RealmObjectBase.set(this, 'isFavorite', value);

  @override
  Stream<RealmObjectChanges<NewsDbModel>> get changes =>
      RealmObjectBase.getChanges<NewsDbModel>(this);

  @override
  Stream<RealmObjectChanges<NewsDbModel>> changesFor([
    List<String>? keyPaths,
  ]) => RealmObjectBase.getChangesFor<NewsDbModel>(this, keyPaths);

  @override
  NewsDbModel freeze() => RealmObjectBase.freezeObject<NewsDbModel>(this);

  EJsonValue toEJson() {
    return <String, dynamic>{
      'id': id.toEJson(),
      'author': author.toEJson(),
      'content': content.toEJson(),
      'description': description.toEJson(),
      'publishedAt': publishedAt.toEJson(),
      'title': title.toEJson(),
      'url': url.toEJson(),
      'urlToImage': urlToImage.toEJson(),
      'isFavorite': isFavorite.toEJson(),
    };
  }

  static EJsonValue _toEJson(NewsDbModel value) => value.toEJson();
  static NewsDbModel _fromEJson(EJsonValue ejson) {
    if (ejson is! Map<String, dynamic>) return raiseInvalidEJson(ejson);
    return switch (ejson) {
      {'id': EJsonValue id} => NewsDbModel(
        fromEJson(id),
        author: fromEJson(ejson['author']),
        content: fromEJson(ejson['content']),
        description: fromEJson(ejson['description']),
        publishedAt: fromEJson(ejson['publishedAt']),
        title: fromEJson(ejson['title']),
        url: fromEJson(ejson['url']),
        urlToImage: fromEJson(ejson['urlToImage']),
        isFavorite: fromEJson(ejson['isFavorite']),
      ),
      _ => raiseInvalidEJson(ejson),
    };
  }

  static final schema = () {
    RealmObjectBase.registerFactory(NewsDbModel._);
    register(_toEJson, _fromEJson);
    return const SchemaObject(
      ObjectType.realmObject,
      NewsDbModel,
      'NewsDbModel',
      [
        SchemaProperty('id', RealmPropertyType.string, primaryKey: true),
        SchemaProperty('author', RealmPropertyType.string, optional: true),
        SchemaProperty('content', RealmPropertyType.string, optional: true),
        SchemaProperty('description', RealmPropertyType.string, optional: true),
        SchemaProperty(
          'publishedAt',
          RealmPropertyType.timestamp,
          optional: true,
        ),
        SchemaProperty('title', RealmPropertyType.string, optional: true),
        SchemaProperty('url', RealmPropertyType.string, optional: true),
        SchemaProperty('urlToImage', RealmPropertyType.string, optional: true),
        SchemaProperty('isFavorite', RealmPropertyType.bool, optional: true),
      ],
    );
  }();

  @override
  SchemaObject get objectSchema => RealmObjectBase.getSchema(this) ?? schema;
}
