import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class VeterinarioRecord extends FirestoreRecord {
  VeterinarioRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "nombre" field.
  String? _nombre;
  String get nombre => _nombre ?? '';
  bool hasNombre() => _nombre != null;

  // "clinica" field.
  String? _clinica;
  String get clinica => _clinica ?? '';
  bool hasClinica() => _clinica != null;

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
    _nombre = snapshotData['nombre'] as String?;
    _clinica = snapshotData['clinica'] as String?;
    _telefono = snapshotData['telefono'] as String?;
    _mascotaRef = snapshotData['mascotaRef'] as DocumentReference?;
    _propietarioUid = snapshotData['propietarioUid'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('veterinario');

  static Stream<VeterinarioRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => VeterinarioRecord.fromSnapshot(s));

  static Future<VeterinarioRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => VeterinarioRecord.fromSnapshot(s));

  static VeterinarioRecord fromSnapshot(DocumentSnapshot snapshot) =>
      VeterinarioRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static VeterinarioRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      VeterinarioRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'VeterinarioRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is VeterinarioRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createVeterinarioRecordData({
  String? nombre,
  String? clinica,
  String? telefono,
  DocumentReference? mascotaRef,
  String? propietarioUid,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'nombre': nombre,
      'clinica': clinica,
      'telefono': telefono,
      'mascotaRef': mascotaRef,
      'propietarioUid': propietarioUid,
    }.withoutNulls,
  );

  return firestoreData;
}

class VeterinarioRecordDocumentEquality implements Equality<VeterinarioRecord> {
  const VeterinarioRecordDocumentEquality();

  @override
  bool equals(VeterinarioRecord? e1, VeterinarioRecord? e2) {
    return e1?.nombre == e2?.nombre &&
        e1?.clinica == e2?.clinica &&
        e1?.telefono == e2?.telefono &&
        e1?.mascotaRef == e2?.mascotaRef &&
        e1?.propietarioUid == e2?.propietarioUid;
  }

  @override
  int hash(VeterinarioRecord? e) => const ListEquality().hash(
      [e?.nombre, e?.clinica, e?.telefono, e?.mascotaRef, e?.propietarioUid]);

  @override
  bool isValidKey(Object? o) => o is VeterinarioRecord;
}
