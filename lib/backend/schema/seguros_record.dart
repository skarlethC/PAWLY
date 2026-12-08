import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class SegurosRecord extends FirestoreRecord {
  SegurosRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "aseguradora" field.
  String? _aseguradora;
  String get aseguradora => _aseguradora ?? '';
  bool hasAseguradora() => _aseguradora != null;

  // "poliza" field.
  String? _poliza;
  String get poliza => _poliza ?? '';
  bool hasPoliza() => _poliza != null;

  // "cobertura" field.
  String? _cobertura;
  String get cobertura => _cobertura ?? '';
  bool hasCobertura() => _cobertura != null;

  // "fechaVencimiento" field.
  DateTime? _fechaVencimiento;
  DateTime? get fechaVencimiento => _fechaVencimiento;
  bool hasFechaVencimiento() => _fechaVencimiento != null;

  // "telefono" field.
  String? _telefono;
  String get telefono => _telefono ?? '';
  bool hasTelefono() => _telefono != null;

  // "mascotaRef" field.
  DocumentReference? _mascotaRef;
  DocumentReference? get mascotaRef => _mascotaRef;
  bool hasMascotaRef() => _mascotaRef != null;

  // "propietarioUid" field.
  String? _propietarioUid;
  String get propietarioUid => _propietarioUid ?? '';
  bool hasPropietarioUid() => _propietarioUid != null;

  void _initializeFields() {
    _aseguradora = snapshotData['aseguradora'] as String?;
    _poliza = snapshotData['poliza'] as String?;
    _cobertura = snapshotData['cobertura'] as String?;
    _fechaVencimiento = snapshotData['fechaVencimiento'] as DateTime?;
    _telefono = snapshotData['telefono'] as String?;
    _mascotaRef = snapshotData['mascotaRef'] as DocumentReference?;
    _propietarioUid = snapshotData['propietarioUid'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('seguros');

  static Stream<SegurosRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => SegurosRecord.fromSnapshot(s));

  static Future<SegurosRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => SegurosRecord.fromSnapshot(s));

  static SegurosRecord fromSnapshot(DocumentSnapshot snapshot) =>
      SegurosRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static SegurosRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      SegurosRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'SegurosRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is SegurosRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createSegurosRecordData({
  String? aseguradora,
  String? poliza,
  String? cobertura,
  DateTime? fechaVencimiento,
  String? telefono,
  DocumentReference? mascotaRef,
  String? propietarioUid,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'aseguradora': aseguradora,
      'poliza': poliza,
      'cobertura': cobertura,
      'fechaVencimiento': fechaVencimiento,
      'telefono': telefono,
      'mascotaRef': mascotaRef,
      'propietarioUid': propietarioUid,
    }.withoutNulls,
  );

  return firestoreData;
}

class SegurosRecordDocumentEquality implements Equality<SegurosRecord> {
  const SegurosRecordDocumentEquality();

  @override
  bool equals(SegurosRecord? e1, SegurosRecord? e2) {
    return e1?.aseguradora == e2?.aseguradora &&
        e1?.poliza == e2?.poliza &&
        e1?.cobertura == e2?.cobertura &&
        e1?.fechaVencimiento == e2?.fechaVencimiento &&
        e1?.telefono == e2?.telefono &&
        e1?.mascotaRef == e2?.mascotaRef &&
        e1?.propietarioUid == e2?.propietarioUid;
  }

  @override
  int hash(SegurosRecord? e) => const ListEquality().hash([
        e?.aseguradora,
        e?.poliza,
        e?.cobertura,
        e?.fechaVencimiento,
        e?.telefono,
        e?.mascotaRef,
        e?.propietarioUid
      ]);

  @override
  bool isValidKey(Object? o) => o is SegurosRecord;
}
