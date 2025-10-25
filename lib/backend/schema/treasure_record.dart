import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class TreasureRecord extends FirestoreRecord {
  TreasureRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "owner" field.
  String? _owner;
  String get owner => _owner ?? '';
  bool hasOwner() => _owner != null;

  // "content" field.
  String? _content;
  String get content => _content ?? '';
  bool hasContent() => _content != null;

  // "Title" field.
  String? _title;
  String get title => _title ?? '';
  bool hasTitle() => _title != null;

  void _initializeFields() {
    _owner = snapshotData['owner'] as String?;
    _content = snapshotData['content'] as String?;
    _title = snapshotData['Title'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('Treasure');

  static Stream<TreasureRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => TreasureRecord.fromSnapshot(s));

  static Future<TreasureRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => TreasureRecord.fromSnapshot(s));

  static TreasureRecord fromSnapshot(DocumentSnapshot snapshot) =>
      TreasureRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static TreasureRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      TreasureRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'TreasureRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is TreasureRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createTreasureRecordData({
  String? owner,
  String? content,
  String? title,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'owner': owner,
      'content': content,
      'Title': title,
    }.withoutNulls,
  );

  return firestoreData;
}

class TreasureRecordDocumentEquality implements Equality<TreasureRecord> {
  const TreasureRecordDocumentEquality();

  @override
  bool equals(TreasureRecord? e1, TreasureRecord? e2) {
    return e1?.owner == e2?.owner &&
        e1?.content == e2?.content &&
        e1?.title == e2?.title;
  }

  @override
  int hash(TreasureRecord? e) =>
      const ListEquality().hash([e?.owner, e?.content, e?.title]);

  @override
  bool isValidKey(Object? o) => o is TreasureRecord;
}
