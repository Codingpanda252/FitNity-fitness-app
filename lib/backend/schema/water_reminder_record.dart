import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class WaterReminderRecord extends FirestoreRecord {
  WaterReminderRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "owner" field.
  String? _owner;
  String get owner => _owner ?? '';
  bool hasOwner() => _owner != null;

  // "timestamp" field.
  DateTime? _timestamp;
  DateTime? get timestamp => _timestamp;
  bool hasTimestamp() => _timestamp != null;

  // "amount" field.
  int? _amount;
  int get amount => _amount ?? 0;
  bool hasAmount() => _amount != null;

  void _initializeFields() {
    _owner = snapshotData['owner'] as String?;
    _timestamp = snapshotData['timestamp'] as DateTime?;
    _amount = castToType<int>(snapshotData['amount']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('waterReminder');

  static Stream<WaterReminderRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => WaterReminderRecord.fromSnapshot(s));

  static Future<WaterReminderRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => WaterReminderRecord.fromSnapshot(s));

  static WaterReminderRecord fromSnapshot(DocumentSnapshot snapshot) =>
      WaterReminderRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static WaterReminderRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      WaterReminderRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'WaterReminderRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is WaterReminderRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createWaterReminderRecordData({
  String? owner,
  DateTime? timestamp,
  int? amount,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'owner': owner,
      'timestamp': timestamp,
      'amount': amount,
    }.withoutNulls,
  );

  return firestoreData;
}

class WaterReminderRecordDocumentEquality
    implements Equality<WaterReminderRecord> {
  const WaterReminderRecordDocumentEquality();

  @override
  bool equals(WaterReminderRecord? e1, WaterReminderRecord? e2) {
    return e1?.owner == e2?.owner &&
        e1?.timestamp == e2?.timestamp &&
        e1?.amount == e2?.amount;
  }

  @override
  int hash(WaterReminderRecord? e) =>
      const ListEquality().hash([e?.owner, e?.timestamp, e?.amount]);

  @override
  bool isValidKey(Object? o) => o is WaterReminderRecord;
}
