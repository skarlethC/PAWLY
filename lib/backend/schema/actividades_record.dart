import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ActividadesRecord extends FirestoreRecord {
  ActividadesRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "nombreActividad" field.
  String? _nombreActividad;
  String get nombreActividad => _nombreActividad ?? '';
  bool hasNombreActividad() => _nombreActividad != null;

  // "mascota" field.
  String? _mascota;
  String get mascota => _mascota ?? '';
  bool hasMascota() => _mascota != null;

  // "hora" field.
  String? _hora;
  String get hora => _hora ?? '';
  bool hasHora() => _hora != null;

  // "lugar" field.
  String? _lugar;
  String get lugar => _lugar ?? '';
  bool hasLugar() => _lugar != null;

  // "repeticion" field.
  String? _repeticion;
  String get repeticion => _repeticion ?? '';
  bool hasRepeticion() => _repeticion != null;

  // "estado" field.
  String? _estado;
  String get estado => _estado ?? '';
  bool hasEstado() => _estado != null;

  void _initializeFields() {
    _nombreActividad = snapshotData['nombreActividad'] as String?;
    _mascota = snapshotData['mascota'] as String?;
    _hora = snapshotData['hora'] as String?;
    _lugar = snapshotData['lugar'] as String?;
    _repeticion = snapshotData['repeticion'] as String?;
    _estado = snapshotData['estado'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('actividades');

  static Stream<ActividadesRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ActividadesRecord.fromSnapshot(s));

  static Future<ActividadesRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ActividadesRecord.fromSnapshot(s));

  static ActividadesRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ActividadesRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ActividadesRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ActividadesRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ActividadesRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ActividadesRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createActividadesRecordData({
  String? nombreActividad,
  String? mascota,
  String? hora,
  String? lugar,
  String? repeticion,
  String? estado,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'nombreActividad': nombreActividad,
      'mascota': mascota,
      'hora': hora,
      'lugar': lugar,
      'repeticion': repeticion,
      'estado': estado,
    }.withoutNulls,
  );

  return firestoreData;
}

class ActividadesRecordDocumentEquality implements Equality<ActividadesRecord> {
  const ActividadesRecordDocumentEquality();

  @override
  bool equals(ActividadesRecord? e1, ActividadesRecord? e2) {
    return e1?.nombreActividad == e2?.nombreActividad &&
        e1?.mascota == e2?.mascota &&
        e1?.hora == e2?.hora &&
        e1?.lugar == e2?.lugar &&
        e1?.repeticion == e2?.repeticion &&
        e1?.estado == e2?.estado;
  }

  @override
  int hash(ActividadesRecord? e) => const ListEquality().hash([
        e?.nombreActividad,
        e?.mascota,
        e?.hora,
        e?.lugar,
        e?.repeticion,
        e?.estado
      ]);

  @override
  bool isValidKey(Object? o) => o is ActividadesRecord;
}
