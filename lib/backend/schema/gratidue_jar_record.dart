import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class GratidueJarRecord extends FirestoreRecord {
  GratidueJarRecord._(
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

  // "timestamp" field.
  DateTime? _timestamp;
  DateTime? get timestamp => _timestamp;
  bool hasTimestamp() => _timestamp != null;

  void _initializeFields() {
    _owner = snapshotData['owner'] as String?;
    _content = snapshotData['content'] as String?;
    _timestamp = snapshotData['timestamp'] as DateTime?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('Gratidue_Jar');

  static Stream<GratidueJarRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => GratidueJarRecord.fromSnapshot(s));

  static Future<GratidueJarRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => GratidueJarRecord.fromSnapshot(s));

  static GratidueJarRecord fromSnapshot(DocumentSnapshot snapshot) =>
      GratidueJarRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static GratidueJarRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      GratidueJarRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'GratidueJarRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is GratidueJarRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createGratidueJarRecordData({
  String? owner,
  String? content,
  DateTime? timestamp,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'owner': owner,
      'content': content,
      'timestamp': timestamp,
    }.withoutNulls,
  );

  return firestoreData;
}

class GratidueJarRecordDocumentEquality implements Equality<GratidueJarRecord> {
  const GratidueJarRecordDocumentEquality();

  @override
  bool equals(GratidueJarRecord? e1, GratidueJarRecord? e2) {
    return e1?.owner == e2?.owner &&
        e1?.content == e2?.content &&
        e1?.timestamp == e2?.timestamp;
  }

  @override
  int hash(GratidueJarRecord? e) =>
      const ListEquality().hash([e?.owner, e?.content, e?.timestamp]);

  @override
  bool isValidKey(Object? o) => o is GratidueJarRecord;
}
