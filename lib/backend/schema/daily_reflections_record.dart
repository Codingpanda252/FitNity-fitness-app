import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class DailyReflectionsRecord extends FirestoreRecord {
  DailyReflectionsRecord._(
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

  // "createdAt" field.
  DateTime? _createdAt;
  DateTime? get createdAt => _createdAt;
  bool hasCreatedAt() => _createdAt != null;

  void _initializeFields() {
    _owner = snapshotData['owner'] as String?;
    _content = snapshotData['content'] as String?;
    _createdAt = snapshotData['createdAt'] as DateTime?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('Daily_reflections');

  static Stream<DailyReflectionsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => DailyReflectionsRecord.fromSnapshot(s));

  static Future<DailyReflectionsRecord> getDocumentOnce(
          DocumentReference ref) =>
      ref.get().then((s) => DailyReflectionsRecord.fromSnapshot(s));

  static DailyReflectionsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      DailyReflectionsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static DailyReflectionsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      DailyReflectionsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'DailyReflectionsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is DailyReflectionsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createDailyReflectionsRecordData({
  String? owner,
  String? content,
  DateTime? createdAt,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'owner': owner,
      'content': content,
      'createdAt': createdAt,
    }.withoutNulls,
  );

  return firestoreData;
}

class DailyReflectionsRecordDocumentEquality
    implements Equality<DailyReflectionsRecord> {
  const DailyReflectionsRecordDocumentEquality();

  @override
  bool equals(DailyReflectionsRecord? e1, DailyReflectionsRecord? e2) {
    return e1?.owner == e2?.owner &&
        e1?.content == e2?.content &&
        e1?.createdAt == e2?.createdAt;
  }

  @override
  int hash(DailyReflectionsRecord? e) =>
      const ListEquality().hash([e?.owner, e?.content, e?.createdAt]);

  @override
  bool isValidKey(Object? o) => o is DailyReflectionsRecord;
}
