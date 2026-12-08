// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/widgets/index.dart'; // Imports other custom widgets
import 'package:flutter/material.dart' hide RepeatMode;
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'dart:async';
import 'dart:convert';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _months = [
  'enero',
  'febrero',
  'marzo',
  'abril',
  'mayo',
  'junio',
  'julio',
  'agosto',
  'septiembre',
  'octubre',
  'noviembre',
  'diciembre',
];
const _weekdays = ['L', 'M', 'X', 'J', 'V', 'S', 'D'];

DateTime _shiftDay(DateTime day, int offset) =>
    DateTime(day.year, day.month, day.day + offset);

String _dateLabel(DateTime day) => '${day.day} de ${_months[day.month - 1]}';

class AgendaCalendario extends StatefulWidget {
  const AgendaCalendario({super.key, this.width, this.height});

  final double? width;
  final double? height;

  @override
  State<AgendaCalendario> createState() => _AgendaCalendarioState();
}

class _AgendaCalendarioState extends State<AgendaCalendario> {
  DateTime _day = DateUtils.dateOnly(DateTime.now());
  List<_AgendaActivity> _activities = [];
  StreamSubscription<User?>? _auth;
  SharedPreferences? _preferences;
  String? _account;
  String? _petFilter;
  int _accountVersion = 0;
  bool _loading = false;
  bool _loadFailed = false;
  bool _saving = false;

  String? get _storageKey =>
      _account == null ? null : 'pawly.agenda.v1.$_account';

  @override
  void initState() {
    super.initState();
    if (Firebase.apps.isNotEmpty) {
      final auth = FirebaseAuth.instance;
      _changeAccount(auth.currentUser?.uid);
      _auth = auth.authStateChanges().listen((user) {
        if (mounted && user?.uid != _account) _changeAccount(user?.uid);
      });
    }
  }

  @override
  void dispose() {
    _auth?.cancel();
    super.dispose();
  }

  Future<void> _changeAccount(String? account) async {
    final version = ++_accountVersion;
    setState(() {
      _account = account;
      _preferences = null;
      _activities = [];
      _petFilter = null;
      _loadFailed = false;
      _saving = false;
      _loading = account != null;
    });
    final key = _storageKey;
    if (key == null) return;

    try {
      final preferences = await SharedPreferences.getInstance();
      await preferences.reload();
      final saved = preferences.getString(key);
      final activities = saved == null
          ? <_AgendaActivity>[]
          : (jsonDecode(saved) as List<dynamic>)
              .map((value) =>
                  _AgendaActivity.fromJson(value as Map<String, dynamic>))
              .toList();
      if (!mounted || version != _accountVersion) return;
      setState(() {
        _preferences = preferences;
        _activities = activities;
        _loading = false;
      });
    } catch (_) {
      if (!mounted || version != _accountVersion) return;
      setState(() {
        _loading = false;
        _loadFailed = true;
      });
    }
  }

  Future<void> _save(List<_AgendaActivity> updated) async {
    if (_saving || _loading || _loadFailed) return;
    final version = _accountVersion;
    final key = _storageKey;
    final preferences = _preferences;
    setState(() => _saving = true);
    try {
      if (key != null) {
        final encoded =
            jsonEncode(updated.map((item) => item.toJson()).toList());
        if (preferences == null || !await preferences.setString(key, encoded)) {
          throw StateError('No se pudo guardar la agenda.');
        }
      }
      if (!mounted || version != _accountVersion) return;
      setState(() => _activities = updated);
    } catch (_) {
      if (!mounted || version != _accountVersion) return;
      ScaffoldMessenger.maybeOf(context)?.showSnackBar(
        const SnackBar(
            content: Text('No se guardaron los cambios. Inténtalo de nuevo.')),
      );
    } finally {
      if (mounted && version == _accountVersion) {
        setState(() => _saving = false);
      }
    }
  }

  void _selectDay(DateTime day) => setState(() => _day = day);

  Future<void> _edit([_AgendaActivity? activity]) async {
    final version = _accountVersion;
    final draft = await showDialog<_AgendaActivity>(
      context: context,
      builder: (_) => _AgendaActivityForm(
        day: activity?.day ?? _day,
        activity: activity,
        pet: _petFilter,
      ),
    );
    if (!mounted || draft == null || version != _accountVersion) return;
    final updated = [
      for (final item in _activities)
        if (item.id != draft.id) item,
      draft,
    ];
    await _save(updated);
    if (!mounted || version != _accountVersion) return;
    if (_petFilter != null && _petFilter != draft.pet) {
      setState(() => _petFilter = null);
    }
  }

  Future<void> _details(_AgendaActivity activity) async {
    final version = _accountVersion;
    final choice = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(activity.name),
        content: Text([
          activity.pet,
          '${_dateLabel(activity.day)} · ${activity.timeLabel}',
          if (activity.place.isNotEmpty) activity.place,
          activity.done ? 'Completada' : 'Pendiente',
        ].join('\n')),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, 'delete'),
            child: Text('Eliminar',
                style: TextStyle(color: FlutterFlowTheme.of(context).error)),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, 'edit'),
            child: const Text('Editar'),
          ),
          TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cerrar')),
        ],
      ),
    );
    if (!mounted || version != _accountVersion) return;
    if (choice == 'edit') {
      await _edit(activity);
    } else if (choice == 'delete') {
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: const Text('Eliminar actividad'),
          content: Text('¿Eliminar «${activity.name}» de la agenda?'),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(dialogContext),
                child: const Text('Cancelar')),
            TextButton(
                onPressed: () => Navigator.pop(dialogContext, true),
                child: const Text('Eliminar')),
          ],
        ),
      );
      if (!mounted || confirmed != true || version != _accountVersion) return;
      await _save(_activities.where((item) => item.id != activity.id).toList());
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = FlutterFlowTheme.of(context);
    final today = DateUtils.dateOnly(DateTime.now());
    final isToday = DateUtils.isSameDay(_day, today);
    final weekStart = _shiftDay(_day, 1 - _day.weekday);
    final pets = _activities.map((item) => item.pet).toSet().toList()..sort();
    final selectedPet = pets.contains(_petFilter) ? _petFilter : null;
    final daily = _activities.where((item) {
      return DateUtils.isSameDay(item.day, _day) &&
          (selectedPet == null || item.pet == selectedPet);
    }).toList()
      ..sort((a, b) => a.minutes.compareTo(b.minutes));
    final canEdit = !_loading && !_saving && !_loadFailed;
    final month = _months[_day.month - 1];
    return SizedBox(
      width: widget.width,
      height: widget.height,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 18, 16, 16),
        children: [
          Row(children: [
            Expanded(
                child: Text('Agenda',
                    style: theme.headlineMedium
                        .copyWith(fontWeight: FontWeight.bold))),
            IconButton.filledTonal(
              tooltip: 'Agregar actividad',
              onPressed: canEdit ? () => _edit() : null,
              icon: const Icon(Icons.add),
              style: IconButton.styleFrom(
                  backgroundColor: theme.primary,
                  foregroundColor: theme.primaryText),
            ),
          ]),
          if (pets.isNotEmpty)
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Row(children: [
                for (final pet in <String?>[null, ...pets])
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(pet ?? 'Todas'),
                      selected: pet == selectedPet,
                      selectedColor: theme.primary.withOpacity(0.35),
                      onSelected: (_) => setState(() => _petFilter = pet),
                    ),
                  ),
              ]),
            ),
          const SizedBox(height: 6),
          Row(children: [
            Expanded(
                child: Text(
                    '${month[0].toUpperCase()}${month.substring(1)} ${_day.year}',
                    style: theme.titleMedium)),
            IconButton(
              tooltip: 'Semana anterior',
              onPressed: () => _selectDay(_shiftDay(_day, -7)),
              icon: const Icon(Icons.chevron_left),
            ),
            IconButton(
              tooltip: 'Semana siguiente',
              onPressed: () => _selectDay(_shiftDay(_day, 7)),
              icon: const Icon(Icons.chevron_right),
            ),
          ]),
          Row(
              children: List.generate(7, (index) {
            final day = _shiftDay(weekStart, index);
            final selected = DateUtils.isSameDay(day, _day);
            final hasActivities = _activities.any((item) =>
                DateUtils.isSameDay(day, item.day) &&
                (selectedPet == null || item.pet == selectedPet));
            return Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 2),
                child: Semantics(
                  selected: selected,
                  child: Tooltip(
                    message: _dateLabel(day),
                    child: InkWell(
                      onTap: () => _selectDay(day),
                      borderRadius: BorderRadius.circular(14),
                      child: Ink(
                        height: 62,
                        decoration: BoxDecoration(
                          color: selected ? theme.primary : Colors.transparent,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(_weekdays[index], style: theme.labelSmall),
                              Text('${day.day}',
                                  style: theme.bodyLarge.copyWith(
                                      fontWeight: selected
                                          ? FontWeight.bold
                                          : FontWeight.normal)),
                              const SizedBox(height: 3),
                              Container(
                                width: 5,
                                height: 5,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: hasActivities
                                      ? theme.primaryText
                                      : Colors.transparent,
                                ),
                              ),
                            ]),
                      ),
                    ),
                  ),
                ),
              ),
            );
          })),
          const SizedBox(height: 12),
          Row(children: [
            Expanded(
                child: Text(isToday ? 'Hoy' : _dateLabel(_day),
                    style: theme.titleLarge)),
            if (!isToday)
              TextButton(
                  onPressed: () => _selectDay(today),
                  child: const Text('Ir a hoy')),
          ]),
          const SizedBox(height: 8),
          if (_loading)
            const Center(child: CircularProgressIndicator())
          else if (_loadFailed)
            Column(children: [
              const Text('No se pudo cargar la agenda.'),
              TextButton(
                  onPressed: () => _changeAccount(_account),
                  child: const Text('Reintentar')),
            ])
          else if (daily.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 22),
              child: Text('No hay actividades para este día.',
                  textAlign: TextAlign.center,
                  style: theme.bodyMedium.copyWith(color: theme.secondaryText)),
            )
          else
            for (final item in daily)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Material(
                  color: theme.primary.withOpacity(0.24),
                  borderRadius: BorderRadius.circular(16),
                  clipBehavior: Clip.antiAlias,
                  child: ListTile(
                    onTap: canEdit ? () => _details(item) : null,
                    leading: CircleAvatar(
                        backgroundColor: theme.primary.withOpacity(0.55),
                        child: Icon(Icons.pets, color: theme.primaryText)),
                    title: Text(item.name, style: theme.bodyLarge),
                    subtitle: Text('${item.timeLabel} · ${item.pet}',
                        style: theme.labelMedium),
                    trailing: IconButton(
                      tooltip: item.done
                          ? 'Marcar como pendiente'
                          : 'Marcar como completada',
                      icon: Icon(item.done
                          ? Icons.check_circle
                          : Icons.radio_button_unchecked),
                      color:
                          item.done ? theme.primaryText : theme.secondaryText,
                      onPressed: canEdit
                          ? () => _save([
                                for (final entry in _activities)
                                  if (entry.id == item.id)
                                    entry.toggle()
                                  else
                                    entry,
                              ])
                          : null,
                    ),
                  ),
                ),
              ),
        ],
      ),
    );
  }
}

class _AgendaActivity {
  const _AgendaActivity(
      {required this.id,
      required this.day,
      required this.minutes,
      required this.name,
      required this.pet,
      required this.place,
      this.done = false});

  final String id;
  final DateTime day;
  final int minutes;
  final String name;
  final String pet;
  final String place;
  final bool done;

  String get timeLabel => '${(minutes ~/ 60).toString().padLeft(2, '0')}:'
      '${(minutes % 60).toString().padLeft(2, '0')}';

  factory _AgendaActivity.fromJson(Map<String, dynamic> value) =>
      _AgendaActivity(
        id: value['id'] as String,
        day: DateTime.parse(value['day'] as String),
        minutes: value['minutes'] as int,
        name: value['name'] as String,
        pet: value['pet'] as String,
        place: value['place'] as String? ?? '',
        done: value['done'] as bool? ?? false,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'day': day.toIso8601String(),
        'minutes': minutes,
        'name': name,
        'pet': pet,
        'place': place,
        'done': done,
      };

  _AgendaActivity toggle() => _AgendaActivity(
      id: id,
      day: day,
      minutes: minutes,
      name: name,
      pet: pet,
      place: place,
      done: !done);
}

class _AgendaActivityForm extends StatefulWidget {
  const _AgendaActivityForm({required this.day, this.activity, this.pet});

  final DateTime day;
  final _AgendaActivity? activity;
  final String? pet;

  @override
  State<_AgendaActivityForm> createState() => _AgendaActivityFormState();
}

class _AgendaActivityFormState extends State<_AgendaActivityForm> {
  final _form = GlobalKey<FormState>();
  late final _name = TextEditingController(text: widget.activity?.name);
  late final _pet =
      TextEditingController(text: widget.activity?.pet ?? widget.pet);
  late final _place = TextEditingController(text: widget.activity?.place);
  late TimeOfDay _time = widget.activity == null
      ? TimeOfDay.now()
      : TimeOfDay(
          hour: widget.activity!.minutes ~/ 60,
          minute: widget.activity!.minutes % 60);

  @override
  void dispose() {
    _name.dispose();
    _pet.dispose();
    _place.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_form.currentState!.validate()) return;
    Navigator.pop(
        context,
        _AgendaActivity(
          id: widget.activity?.id ??
              DateTime.now().microsecondsSinceEpoch.toString(),
          day: widget.day,
          minutes: _time.hour * 60 + _time.minute,
          name: _name.text.trim(),
          pet: _pet.text.trim(),
          place: _place.text.trim(),
          done: widget.activity?.done ?? false,
        ));
  }

  String? _required(String? value) =>
      (value ?? '').trim().isEmpty ? 'Completa este campo.' : null;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      scrollable: true,
      title: Text(
          widget.activity == null ? 'Agregar actividad' : 'Editar actividad'),
      content: Form(
        key: _form,
        child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(_dateLabel(widget.day)),
              TextFormField(
                  controller: _name,
                  decoration: const InputDecoration(
                      labelText: 'Nombre de la actividad'),
                  validator: _required,
                  textInputAction: TextInputAction.next),
              TextFormField(
                  controller: _pet,
                  decoration: const InputDecoration(labelText: 'Mascota'),
                  validator: _required,
                  textInputAction: TextInputAction.next),
              TextFormField(
                  controller: _place,
                  decoration:
                      const InputDecoration(labelText: 'Lugar (opcional)')),
              const SizedBox(height: 10),
              TextButton.icon(
                icon: const Icon(Icons.schedule),
                label: Text('Hora · ${_time.format(context)}'),
                onPressed: () async {
                  final time = await showTimePicker(
                      context: context,
                      initialTime: _time,
                      helpText: 'Seleccionar hora',
                      cancelText: 'Cancelar',
                      confirmText: 'Aceptar');
                  if (mounted && time != null) setState(() => _time = time);
                },
              ),
            ]),
      ),
      actions: [
        TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar')),
        FilledButton(onPressed: _submit, child: const Text('Guardar')),
      ],
    );
  }
}
