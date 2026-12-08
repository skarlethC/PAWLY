import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class CitasRecord extends FirestoreRecord {
  CitasRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "nombre" field.
  String? _nombre;
  String get nombre => _nombre ?? '';
  bool hasNombre() => _nombre != null;

  // "fecha" field.
  DateTime? _fecha;
  DateTime? get fecha => _fecha;
  bool hasFecha() => _fecha != null;

  // "hora" field.
  String? _hora;
  String get hora => _hora ?? '';
  bool hasHora() => _hora != null;

  // "motivo" field.
  String? _motivo;
  String get motivo => _motivo ?? '';
  bool hasMotivo() => _motivo != null;

  // "veterinario" field.
  String? _veterinario;
  String get veterinario => _veterinario ?? '';
  bool hasVeterinario() => _veterinario != null;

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
    _fecha = snapshotData['fecha'] as DateTime?;
    _hora = snapshotData['hora'] as String?;
    _motivo = snapshotData['motivo'] as String?;
    _veterinario = snapshotData['veterinario'] as String?;
    _mascotaRef = snapshotData['mascotaRef'] as DocumentReference?;
    _propietarioUid = snapshotData['propietarioUid'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('citas');

  static Stream<CitasRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => CitasRecord.fromSnapshot(s));

  static Future<CitasRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => CitasRecord.fromSnapshot(s));

  static CitasRecord fromSnapshot(DocumentSnapshot snapshot) => CitasRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static CitasRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      CitasRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'CitasRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is CitasRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createCitasRecordData({
  String? nombre,
  DateTime? fecha,
  String? hora,
  String? motivo,
  String? veterinario,
  DocumentReference? mascotaRef,
  String? propietarioUid,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'nombre': nombre,
      'fecha': fecha,
      'hora': hora,
      'motivo': motivo,
      'veterinario': veterinario,
      'mascotaRef': mascotaRef,
      'propietarioUid': propietarioUid,
    }.withoutNulls,
  );

  return firestoreData;
}

class CitasRecordDocumentEquality implements Equality<CitasRecord> {
  const CitasRecordDocumentEquality();

  @override
  bool equals(CitasRecord? e1, CitasRecord? e2) {
    return e1?.nombre == e2?.nombre &&
        e1?.fecha == e2?.fecha &&
        e1?.hora == e2?.hora &&
        e1?.motivo == e2?.motivo &&
        e1?.veterinario == e2?.veterinario &&
        e1?.mascotaRef == e2?.mascotaRef &&
        e1?.propietarioUid == e2?.propietarioUid;
  }

  @override
  int hash(CitasRecord? e) => const ListEquality().hash([
        e?.nombre,
        e?.fecha,
        e?.hora,
        e?.motivo,
        e?.veterinario,
        e?.mascotaRef,
        e?.propietarioUid
      ]);

  @override
  bool isValidKey(Object? o) => o is CitasRecord;
}
