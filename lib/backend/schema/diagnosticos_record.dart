import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class DiagnosticosRecord extends FirestoreRecord {
  DiagnosticosRecord._(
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

  // "descripcion" field.
  String? _descripcion;
  String get descripcion => _descripcion ?? '';
  bool hasDescripcion() => _descripcion != null;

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
    _descripcion = snapshotData['descripcion'] as String?;
    _veterinario = snapshotData['veterinario'] as String?;
    _mascotaRef = snapshotData['mascotaRef'] as DocumentReference?;
    _propietarioUid = snapshotData['propietarioUid'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('diagnosticos');

  static Stream<DiagnosticosRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => DiagnosticosRecord.fromSnapshot(s));

  static Future<DiagnosticosRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => DiagnosticosRecord.fromSnapshot(s));

  static DiagnosticosRecord fromSnapshot(DocumentSnapshot snapshot) =>
      DiagnosticosRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static DiagnosticosRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      DiagnosticosRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'DiagnosticosRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is DiagnosticosRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createDiagnosticosRecordData({
  String? nombre,
  DateTime? fecha,
  String? descripcion,
  String? veterinario,
  DocumentReference? mascotaRef,
  String? propietarioUid,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'nombre': nombre,
      'fecha': fecha,
      'descripcion': descripcion,
      'veterinario': veterinario,
      'mascotaRef': mascotaRef,
      'propietarioUid': propietarioUid,
    }.withoutNulls,
  );

  return firestoreData;
}

class DiagnosticosRecordDocumentEquality
    implements Equality<DiagnosticosRecord> {
  const DiagnosticosRecordDocumentEquality();

  @override
  bool equals(DiagnosticosRecord? e1, DiagnosticosRecord? e2) {
    return e1?.nombre == e2?.nombre &&
        e1?.fecha == e2?.fecha &&
        e1?.descripcion == e2?.descripcion &&
        e1?.veterinario == e2?.veterinario &&
        e1?.mascotaRef == e2?.mascotaRef &&
        e1?.propietarioUid == e2?.propietarioUid;
  }

  @override
  int hash(DiagnosticosRecord? e) => const ListEquality().hash([
        e?.nombre,
        e?.fecha,
        e?.descripcion,
        e?.veterinario,
        e?.mascotaRef,
        e?.propietarioUid
      ]);

  @override
  bool isValidKey(Object? o) => o is DiagnosticosRecord;
}
