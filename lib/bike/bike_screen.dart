import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:isar_community/isar.dart';

import '../finance/finance_cloud.dart';
import 'bike_store.dart';
import 'bike_sync_sheet.dart';
import 'petrol_cycle.dart';

String bikeNumber(double? value) => value == null
    ? '—'
    : value.toStringAsFixed(2).replaceFirst(RegExp(r'\.?0+$'), '');

final _decimal = FilteringTextInputFormatter.allow(RegExp(r'[0-9.\-]'));

class BikeScreen extends StatefulWidget {
  const BikeScreen({super.key});

  @override
  State<BikeScreen> createState() => _BikeScreenState();
}

class _BikeScreenState extends State<BikeScreen> with WidgetsBindingObserver {
  late var _cycles = _load();
  StreamSubscription<void>? _updates;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    unawaited(_observe());
    _timer = Timer.periodic(const Duration(minutes: 1), (_) => _refresh());
  }

  @override
  void dispose() {
    _timer?.cancel();
    unawaited(_updates?.cancel());
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _refresh();
  }

  Future<void> _observe() async {
    try {
      final store = await BikeStore.open();
      if (mounted) _updates = store.watch().listen((_) => _refresh());
      FinanceCloud.instance.requestSync();
    } catch (_) {
      // Storage failures are displayed by the data loader.
    }
  }

  Future<List<PetrolCycle>> _load() async => (await BikeStore.open()).read();

  void _refresh() {
    if (mounted) {
      setState(() {
        _cycles = _load();
      });
    }
  }

  Future<void> _edit({PetrolCycle? cycle, bool isCurrent = true}) async {
    final saved = await showModalBottomSheet<bool>(
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
      isDismissible: false,
      enableDrag: false,
      builder: (_) => _CycleEditor(cycle: cycle, isCurrent: isCurrent),
    );
    if (saved == true) _refresh();
  }

  Future<void> _delete(PetrolCycle cycle) async {
    final confirmed = await showModalBottomSheet<bool>(
      context: context,
      useSafeArea: true,
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Delete latest filling?',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              const Text('The previous filling will become the current cycle.'),
              const SizedBox(height: 16),
              OverflowBar(
                spacing: 8,
                children: [
                  TextButton(
                    onPressed: () => Navigator.pop(context, false),
                    child: const Text('Cancel'),
                  ),
                  FilledButton(
                    onPressed: () => Navigator.pop(context, true),
                    child: const Text('Delete'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
    if (confirmed != true) return;
    try {
      await (await BikeStore.open()).deleteLatest(cycle.id);
      FinanceCloud.instance.requestSync();
      _refresh();
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Couldn’t delete this filling. Only the latest filling can be deleted.',
            ),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text('Fuel Monitor'),
      actions: [
        if (FinanceCloud.isAndroid)
          IconButton(
            tooltip: 'Bike sync',
            onPressed: () => showModalBottomSheet<void>(
              context: context,
              useSafeArea: true,
              isScrollControlled: true,
              showDragHandle: true,
              builder: (_) => const BikeSyncSheet(),
            ),
            icon: const Icon(Icons.cloud_sync_outlined),
          ),
        IconButton(
          tooltip: 'Add petrol cycle',
          onPressed: _edit,
          icon: const Icon(Icons.add),
        ),
      ],
    ),
    body: FutureBuilder<List<PetrolCycle>>(
      future: _cycles,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Center(
            child: TextButton(
              onPressed: _refresh,
              child: const Text('Retry loading petrol cycles'),
            ),
          );
        }
        final rows = snapshot.data;
        if (rows == null) {
          return const Center(child: CircularProgressIndicator());
        }
        if (rows.isEmpty) {
          return Center(
            child: FilledButton.icon(
              onPressed: _edit,
              icon: const Icon(Icons.local_gas_station_outlined),
              label: const Text('Add first fill-up'),
            ),
          );
        }
        final figures = <CycleFigures>[];
        for (var i = 0; i < rows.length; i++) {
          figures.add(
            CycleFigures(
              rows[i],
              i == 0 ? 45 : figures[i - 1].average ?? 45,
              i + 1 < rows.length ? rows[i + 1].fillingDate : DateTime.now(),
            ),
          );
        }
        return Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 680),
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: rows.length,
              itemBuilder: (context, reverseIndex) {
                final i = rows.length - 1 - reverseIndex;
                final row = rows[i];
                final stats = figures[i];
                final date = MaterialLocalizations.of(
                  context,
                ).formatMediumDate(row.fillingDate);
                final isCurrent = i == rows.length - 1;
                final colors = Theme.of(context).colorScheme;
                final foreground = isCurrent
                    ? const Color(0xFFFFF3EB)
                    : colors.onSurface;
                final muted = isCurrent
                    ? const Color(0xFFF0CBC5)
                    : colors.onSurfaceVariant;
                return Card.outlined(
                  key: ValueKey(row.id),
                  margin: const EdgeInsets.only(bottom: 12),
                  clipBehavior: Clip.antiAlias,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24),
                    side: BorderSide(
                      color: isCurrent
                          ? const Color(0xFF653347)
                          : colors.outlineVariant,
                    ),
                  ),
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: isCurrent ? null : colors.surfaceContainerLowest,
                      gradient: isCurrent
                          ? const LinearGradient(
                              colors: [Color(0xFF382331), Color(0xFF653347)],
                              begin: Alignment.bottomLeft,
                              end: Alignment.topRight,
                            )
                          : null,
                    ),
                    child: Theme(
                      data: Theme.of(context).copyWith(
                        dividerColor: isCurrent
                            ? const Color(0xFF805566)
                            : colors.outlineVariant,
                        textTheme: Theme.of(context).textTheme.apply(
                          bodyColor: foreground,
                          displayColor: foreground,
                        ),
                        listTileTheme: Theme.of(context).listTileTheme.copyWith(
                          titleAlignment: ListTileTitleAlignment.top,
                        ),
                        iconTheme: IconThemeData(color: muted),
                        textButtonTheme: TextButtonThemeData(
                          style: TextButton.styleFrom(
                            foregroundColor: isCurrent
                                ? const Color(0xFFFFAD98)
                                : colors.primary,
                          ),
                        ),
                      ),
                      child: ExpansionTile(
                        textColor: foreground,
                        collapsedTextColor: foreground,
                        iconColor: muted,
                        collapsedIconColor: muted,
                        key: PageStorageKey('filling-${row.id}'),
                        shape: const Border(),
                        collapsedShape: const Border(),
                        tilePadding: const EdgeInsets.fromLTRB(18, 8, 12, 16),
                        title: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(9),
                              decoration: BoxDecoration(
                                color: isCurrent
                                    ? const Color(0x26805566)
                                    : colors.primaryContainer,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Icon(
                                Icons.local_gas_station_outlined,
                                color: isCurrent
                                    ? const Color(0xFFFFAD98)
                                    : colors.primary,
                                size: 20,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  if (isCurrent)
                                    const Text(
                                      'CURRENT FILLING',
                                      style: TextStyle(
                                        color: Color(0xFFF0CBC5),
                                        fontSize: 10,
                                        letterSpacing: 1.5,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  Text(
                                    'Filling ${i + 1}',
                                    style: TextStyle(
                                      color: foreground,
                                      fontSize: isCurrent ? 22 : 18,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        subtitle: Padding(
                          padding: const EdgeInsets.only(top: 16),
                          child: _metricGrid([
                            _metric(
                              'Estimated end',
                              '${bikeNumber(stats.estimate)} km',
                              foreground: foreground,
                              muted: muted,
                            ),
                            _metric(
                              isCurrent
                                  ? 'Current Reading'
                                  : 'End Reading (KM)',
                              '${bikeNumber(row.actualEnd)} km',
                              foreground: foreground,
                              muted: muted,
                            ),
                            _metric(
                              'KMs travelled',
                              '${bikeNumber(stats.travelled)} km',
                              foreground: foreground,
                              muted: muted,
                            ),
                            _metric(
                              'KMs remaining',
                              '${bikeNumber(stats.remaining)} km',
                              foreground: foreground,
                              muted: muted,
                            ),
                            _metric(
                              'Average',
                              '${bikeNumber(stats.average)} km/l',
                              foreground: foreground,
                              muted: muted,
                            ),
                            _metric(
                              'Cost per km',
                              'Rs. ${bikeNumber(stats.costPerKm)}',
                              foreground: foreground,
                              muted: muted,
                            ),
                          ]),
                        ),
                        children: [
                          const Divider(height: 1),
                          Padding(
                            padding: const EdgeInsets.all(18),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Text(
                                  row.station,
                                  style: Theme.of(context).textTheme.titleSmall
                                      ?.copyWith(color: foreground),
                                ),
                                Text(date, style: TextStyle(color: muted)),
                                const SizedBox(height: 16),
                                _metricGrid([
                                  _metric(
                                    'Filling reading',
                                    '${bikeNumber(row.fillingKm)} km',
                                    foreground: foreground,
                                    muted: muted,
                                  ),
                                  _metric(
                                    'Litres filled',
                                    '${bikeNumber(row.litres)} L',
                                    foreground: foreground,
                                    muted: muted,
                                  ),
                                  _metric(
                                    'Petrol price',
                                    'Rs. ${bikeNumber(row.price)}/L',
                                    foreground: foreground,
                                    muted: muted,
                                  ),
                                  _metric(
                                    'Total cost',
                                    'Rs. ${bikeNumber(stats.cost)}',
                                    foreground: foreground,
                                    muted: muted,
                                  ),
                                  _metric(
                                    isCurrent ? 'Days so far' : 'Lasted',
                                    '${bikeNumber(stats.days)} days',
                                    foreground: foreground,
                                    muted: muted,
                                  ),
                                ]),
                                const SizedBox(height: 12),
                                Wrap(
                                  alignment: WrapAlignment.end,
                                  spacing: 8,
                                  children: [
                                    if (isCurrent)
                                      TextButton.icon(
                                        onPressed: () => _delete(row),
                                        icon: const Icon(Icons.delete_outline),
                                        label: const Text('Delete filling'),
                                      ),
                                    TextButton.icon(
                                      onPressed: () => _edit(
                                        cycle: row,
                                        isCurrent: isCurrent,
                                      ),
                                      icon: const Icon(Icons.edit_outlined),
                                      label: const Text('Edit filling'),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        );
      },
    ),
  );

  Widget _metricGrid(List<Widget> metrics) => Column(
    children: [
      for (var index = 0; index < metrics.length; index += 2)
        Padding(
          padding: EdgeInsets.only(bottom: index + 2 < metrics.length ? 14 : 0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: metrics[index]),
              const SizedBox(width: 12),
              Expanded(
                child: index + 1 < metrics.length
                    ? metrics[index + 1]
                    : const SizedBox.shrink(),
              ),
            ],
          ),
        ),
    ],
  );

  Widget _metric(
    String label,
    String value, {
    Color? foreground,
    Color? muted,
  }) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        label,
        style: Theme.of(context).textTheme.bodySmall?.copyWith(color: muted),
      ),
      Text(
        value,
        style: TextStyle(
          color: foreground,
          fontSize: 16,
          fontWeight: FontWeight.w700,
        ),
      ),
    ],
  );
}

class _CycleEditor extends StatefulWidget {
  const _CycleEditor({this.cycle, required this.isCurrent});
  final bool isCurrent;
  final PetrolCycle? cycle;

  @override
  State<_CycleEditor> createState() => _CycleEditorState();
}

class _CycleEditorState extends State<_CycleEditor> {
  final _form = GlobalKey<FormState>();
  late DateTime _date =
      widget.cycle?.fillingDate ?? DateUtils.dateOnly(DateTime.now());
  late final _station = TextEditingController(text: widget.cycle?.station);
  late final _fields = <String, TextEditingController>{
    'Filling KM reading': _controller(widget.cycle?.fillingKm),
    'Litres filled': _controller(widget.cycle?.litres),
    'Price per litre (Rs.)': _controller(widget.cycle?.price),
    'Actual end / current KM reading': _controller(widget.cycle?.actualEnd),
    'Total cost (Rs.)': _controller(widget.cycle?.costOverride),
    'Days lasted': _controller(widget.cycle?.daysOverride),
    'Estimated end KM reading': _controller(widget.cycle?.estimateOverride),
    'Travelled KMs': _controller(widget.cycle?.travelledOverride),
    'Average (km/l)': _controller(widget.cycle?.averageOverride),
    'Cost per KM (Rs.)': _controller(widget.cycle?.costPerKmOverride),
    'Estimated remaining KMs': _controller(widget.cycle?.remainingOverride),
  };
  bool _busy = false;
  String? _error;

  TextEditingController _controller(double? value) =>
      TextEditingController(text: value?.toString() ?? '');
  double? _value(String label) => double.tryParse(_fields[label]!.text.trim());

  @override
  void dispose() {
    _station.dispose();
    for (final field in _fields.values) {
      field.dispose();
    }
    super.dispose();
  }

  Future<void> _save() async {
    if (!_form.currentState!.validate()) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    final row = PetrolCycle()
      ..id = widget.cycle?.id ?? Isar.autoIncrement
      ..fillingDate = _date
      ..station = _station.text.trim()
      ..fillingKm = _value('Filling KM reading')!
      ..litres = _value('Litres filled')!
      ..price = _value('Price per litre (Rs.)')!
      ..actualEnd = _value('Actual end / current KM reading')
      ..costOverride = _value('Total cost (Rs.)')
      ..daysOverride = _value('Days lasted')
      ..estimateOverride = _value('Estimated end KM reading')
      ..travelledOverride = _value('Travelled KMs')
      ..averageOverride = _value('Average (km/l)')
      ..costPerKmOverride = _value('Cost per KM (Rs.)')
      ..remainingOverride = _value('Estimated remaining KMs');
    try {
      await (await BikeStore.open()).save(row);
      FinanceCloud.instance.requestSync();
      if (mounted) Navigator.pop(context, true);
    } catch (_) {
      if (mounted) {
        setState(() {
          _busy = false;
          _error = 'Couldn’t save this petrol cycle.';
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) => PopScope(
    canPop: !_busy,
    child: Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _form,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  widget.cycle == null
                      ? 'Add petrol cycle'
                      : 'Edit petrol cycle',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _station,
                  enabled: !_busy,
                  decoration: const InputDecoration(
                    labelText: 'Petrol station',
                  ),
                  validator: (value) =>
                      value!.trim().isEmpty ? 'Enter the station.' : null,
                ),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Filling date'),
                  subtitle: Text(
                    MaterialLocalizations.of(context).formatMediumDate(_date),
                  ),
                  trailing: const Icon(Icons.calendar_today_outlined),
                  onTap: _busy
                      ? null
                      : () async {
                          final date = await showDatePicker(
                            context: context,
                            initialDate: _date,
                            firstDate: DateTime(1900),
                            lastDate: DateUtils.dateOnly(DateTime.now()),
                          );
                          if (date != null && mounted) {
                            setState(() => _date = date);
                          }
                        },
                ),
                for (final label in _fields.keys.take(4)) _field(label),
                const SizedBox(height: 16),
                ExpansionTile(
                  title: const Text('Override calculations'),
                  subtitle: const Text(
                    'Leave blank to calculate automatically',
                  ),
                  children: [
                    for (final label in _fields.keys.skip(4)) _field(label),
                  ],
                ),
                if (_error case final error?) Text(error),
                const SizedBox(height: 16),
                OverflowBar(
                  spacing: 8,
                  children: [
                    TextButton(
                      onPressed: _busy ? null : () => Navigator.pop(context),
                      child: const Text('Cancel'),
                    ),
                    FilledButton(
                      onPressed: _busy ? null : _save,
                      child: Text(_busy ? 'Saving…' : 'Save'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );

  Widget _field(String label) {
    final optional = _fields.keys.toList().indexOf(label) >= 3;
    final allowNegative = label == 'Estimated remaining KMs';
    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: TextFormField(
        controller: _fields[label],
        enabled: !_busy,
        keyboardType: TextInputType.numberWithOptions(
          decimal: true,
          signed: allowNegative,
        ),
        inputFormatters: [_decimal],
        decoration: InputDecoration(
          labelText: label == 'Actual end / current KM reading'
              ? widget.isCurrent
                    ? 'Current Reading'
                    : 'End Reading (KM)'
              : label,
        ),
        validator: (text) {
          if (optional && text!.trim().isEmpty) return null;
          final value = _value(label);
          if (value == null ||
              !value.isFinite ||
              value.abs() > 1e12 ||
              (!allowNegative && value < 0)) {
            return 'Enter a valid number.';
          }
          if ((label == 'Litres filled' || label == 'Price per litre (Rs.)') &&
              value <= 0) {
            return 'Enter a positive amount.';
          }
          if (label == 'Actual end / current KM reading' &&
              value < (_value('Filling KM reading') ?? 0)) {
            return 'Reading must be at least the filling reading.';
          }
          return null;
        },
      ),
    );
  }
}
