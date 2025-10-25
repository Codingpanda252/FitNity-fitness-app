import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class DiariesRecord extends FirestoreRecord {
  DiariesRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "owner" field.
  String? _owner;
  String get owner => _owner ?? '';
  bool hasOwner() => _owner != null;

  // "title" field.
  String? _title;
  String get title => _title ?? '';
  bool hasTitle() => _title != null;

  // "createdAt" field.
  DateTime? _createdAt;
  DateTime? get createdAt => _createdAt;
  bool hasCreatedAt() => _createdAt != null;

  // "lastModified" field.
  DateTime? _lastModified;
  DateTime? get lastModified => _lastModified;
  bool hasLastModified() => _lastModified != null;

  // "content" field.
  String? _content;
  String get content => _content ?? '';
  bool hasContent() => _content != null;

  void _initializeFields() {
    _owner = snapshotData['owner'] as String?;
    _title = snapshotData['title'] as String?;
    _createdAt = snapshotData['createdAt'] as DateTime?;
    _lastModified = snapshotData['lastModified'] as DateTime?;
    _content = snapshotData['content'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('diaries');

  static Stream<DiariesRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => DiariesRecord.fromSnapshot(s));

  static Future<DiariesRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => DiariesRecord.fromSnapshot(s));

  static DiariesRecord fromSnapshot(DocumentSnapshot snapshot) =>
      DiariesRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static DiariesRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      DiariesRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'DiariesRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is DiariesRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createDiariesRecordData({
  String? owner,
  String? title,
  DateTime? createdAt,
  DateTime? lastModified,
  String? content,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'owner': owner,
      'title': title,
      'createdAt': createdAt,
      'lastModified': lastModified,
      'content': content,
    }.withoutNulls,
  );

  return firestoreData;
}

class DiariesRecordDocumentEquality implements Equality<DiariesRecord> {
  const DiariesRecordDocumentEquality();

  @override
  bool equals(DiariesRecord? e1, DiariesRecord? e2) {
    return e1?.owner == e2?.owner &&
        e1?.title == e2?.title &&
        e1?.createdAt == e2?.createdAt &&
        e1?.lastModified == e2?.lastModified &&
        e1?.content == e2?.content;
  }

  @override
  int hash(DiariesRecord? e) => const ListEquality()
      .hash([e?.owner, e?.title, e?.createdAt, e?.lastModified, e?.content]);

  @override
  bool isValidKey(Object? o) => o is DiariesRecord;
}
