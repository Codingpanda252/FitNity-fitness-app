import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class MoodRecord extends FirestoreRecord {
  MoodRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "owner" field.
  String? _owner;
  String get owner => _owner ?? '';
  bool hasOwner() => _owner != null;

  // "emoji" field.
  String? _emoji;
  String get emoji => _emoji ?? '';
  bool hasEmoji() => _emoji != null;

  // "thought" field.
  String? _thought;
  String get thought => _thought ?? '';
  bool hasThought() => _thought != null;

  // "timestamp" field.
  DateTime? _timestamp;
  DateTime? get timestamp => _timestamp;
  bool hasTimestamp() => _timestamp != null;

  void _initializeFields() {
    _owner = snapshotData['owner'] as String?;
    _emoji = snapshotData['emoji'] as String?;
    _thought = snapshotData['thought'] as String?;
    _timestamp = snapshotData['timestamp'] as DateTime?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('Mood');

  static Stream<MoodRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => MoodRecord.fromSnapshot(s));

  static Future<MoodRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => MoodRecord.fromSnapshot(s));

  static MoodRecord fromSnapshot(DocumentSnapshot snapshot) => MoodRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static MoodRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      MoodRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'MoodRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is MoodRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createMoodRecordData({
  String? owner,
  String? emoji,
  String? thought,
  DateTime? timestamp,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'owner': owner,
      'emoji': emoji,
      'thought': thought,
      'timestamp': timestamp,
    }.withoutNulls,
  );

  return firestoreData;
}

class MoodRecordDocumentEquality implements Equality<MoodRecord> {
  const MoodRecordDocumentEquality();

  @override
  bool equals(MoodRecord? e1, MoodRecord? e2) {
    return e1?.owner == e2?.owner &&
        e1?.emoji == e2?.emoji &&
        e1?.thought == e2?.thought &&
        e1?.timestamp == e2?.timestamp;
  }

  @override
  int hash(MoodRecord? e) =>
      const ListEquality().hash([e?.owner, e?.emoji, e?.thought, e?.timestamp]);

  @override
  bool isValidKey(Object? o) => o is MoodRecord;
}
