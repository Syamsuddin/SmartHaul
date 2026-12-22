// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $AntreanKejadianTable extends AntreanKejadian
    with TableInfo<$AntreanKejadianTable, AntreanKejadianData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AntreanKejadianTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _clientUuidMeta = const VerificationMeta(
    'clientUuid',
  );
  @override
  late final GeneratedColumn<String> clientUuid = GeneratedColumn<String>(
    'client_uuid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _jenisMeta = const VerificationMeta('jenis');
  @override
  late final GeneratedColumn<String> jenis = GeneratedColumn<String>(
    'jenis',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _targetIdMeta = const VerificationMeta(
    'targetId',
  );
  @override
  late final GeneratedColumn<String> targetId = GeneratedColumn<String>(
    'target_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _payloadMeta = const VerificationMeta(
    'payload',
  );
  @override
  late final GeneratedColumn<String> payload = GeneratedColumn<String>(
    'payload',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _waktuMeta = const VerificationMeta('waktu');
  @override
  late final GeneratedColumn<String> waktu = GeneratedColumn<String>(
    'waktu',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('antre'),
  );
  static const VerificationMeta _kodeErrorMeta = const VerificationMeta(
    'kodeError',
  );
  @override
  late final GeneratedColumn<String> kodeError = GeneratedColumn<String>(
    'kode_error',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pesanErrorMeta = const VerificationMeta(
    'pesanError',
  );
  @override
  late final GeneratedColumn<String> pesanError = GeneratedColumn<String>(
    'pesan_error',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _percobaanMeta = const VerificationMeta(
    'percobaan',
  );
  @override
  late final GeneratedColumn<int> percobaan = GeneratedColumn<int>(
    'percobaan',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _kirimBerikutnyaAtMeta = const VerificationMeta(
    'kirimBerikutnyaAt',
  );
  @override
  late final GeneratedColumn<String> kirimBerikutnyaAt =
      GeneratedColumn<String>(
        'kirim_berikutnya_at',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  @override
  List<GeneratedColumn> get $columns => [
    clientUuid,
    jenis,
    targetId,
    payload,
    waktu,
    status,
    kodeError,
    pesanError,
    percobaan,
    kirimBerikutnyaAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'antrean_kejadian';
  @override
  VerificationContext validateIntegrity(
    Insertable<AntreanKejadianData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('client_uuid')) {
      context.handle(
        _clientUuidMeta,
        clientUuid.isAcceptableOrUnknown(data['client_uuid']!, _clientUuidMeta),
      );
    } else if (isInserting) {
      context.missing(_clientUuidMeta);
    }
    if (data.containsKey('jenis')) {
      context.handle(
        _jenisMeta,
        jenis.isAcceptableOrUnknown(data['jenis']!, _jenisMeta),
      );
    } else if (isInserting) {
      context.missing(_jenisMeta);
    }
    if (data.containsKey('target_id')) {
      context.handle(
        _targetIdMeta,
        targetId.isAcceptableOrUnknown(data['target_id']!, _targetIdMeta),
      );
    }
    if (data.containsKey('payload')) {
      context.handle(
        _payloadMeta,
        payload.isAcceptableOrUnknown(data['payload']!, _payloadMeta),
      );
    } else if (isInserting) {
      context.missing(_payloadMeta);
    }
    if (data.containsKey('waktu')) {
      context.handle(
        _waktuMeta,
        waktu.isAcceptableOrUnknown(data['waktu']!, _waktuMeta),
      );
    } else if (isInserting) {
      context.missing(_waktuMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('kode_error')) {
      context.handle(
        _kodeErrorMeta,
        kodeError.isAcceptableOrUnknown(data['kode_error']!, _kodeErrorMeta),
      );
    }
    if (data.containsKey('pesan_error')) {
      context.handle(
        _pesanErrorMeta,
        pesanError.isAcceptableOrUnknown(data['pesan_error']!, _pesanErrorMeta),
      );
    }
    if (data.containsKey('percobaan')) {
      context.handle(
        _percobaanMeta,
        percobaan.isAcceptableOrUnknown(data['percobaan']!, _percobaanMeta),
      );
    }
    if (data.containsKey('kirim_berikutnya_at')) {
      context.handle(
        _kirimBerikutnyaAtMeta,
        kirimBerikutnyaAt.isAcceptableOrUnknown(
          data['kirim_berikutnya_at']!,
          _kirimBerikutnyaAtMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {clientUuid};
  @override
  AntreanKejadianData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AntreanKejadianData(
      clientUuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}client_uuid'],
      )!,
      jenis: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}jenis'],
      )!,
      targetId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}target_id'],
      ),
      payload: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload'],
      )!,
      waktu: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}waktu'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      kodeError: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kode_error'],
      ),
      pesanError: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pesan_error'],
      ),
      percobaan: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}percobaan'],
      )!,
      kirimBerikutnyaAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kirim_berikutnya_at'],
      ),
    );
  }

  @override
  $AntreanKejadianTable createAlias(String alias) {
    return $AntreanKejadianTable(attachedDatabase, alias);
  }
}

class AntreanKejadianData extends DataClass
    implements Insertable<AntreanKejadianData> {
  final String clientUuid;
  final String jenis;
  final String? targetId;
  final String payload;
  final String waktu;
  final String status;
  final String? kodeError;
  final String? pesanError;
  final int percobaan;
  final String? kirimBerikutnyaAt;
  const AntreanKejadianData({
    required this.clientUuid,
    required this.jenis,
    this.targetId,
    required this.payload,
    required this.waktu,
    required this.status,
    this.kodeError,
    this.pesanError,
    required this.percobaan,
    this.kirimBerikutnyaAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['client_uuid'] = Variable<String>(clientUuid);
    map['jenis'] = Variable<String>(jenis);
    if (!nullToAbsent || targetId != null) {
      map['target_id'] = Variable<String>(targetId);
    }
    map['payload'] = Variable<String>(payload);
    map['waktu'] = Variable<String>(waktu);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || kodeError != null) {
      map['kode_error'] = Variable<String>(kodeError);
    }
    if (!nullToAbsent || pesanError != null) {
      map['pesan_error'] = Variable<String>(pesanError);
    }
    map['percobaan'] = Variable<int>(percobaan);
    if (!nullToAbsent || kirimBerikutnyaAt != null) {
      map['kirim_berikutnya_at'] = Variable<String>(kirimBerikutnyaAt);
    }
    return map;
  }

  AntreanKejadianCompanion toCompanion(bool nullToAbsent) {
    return AntreanKejadianCompanion(
      clientUuid: Value(clientUuid),
      jenis: Value(jenis),
      targetId: targetId == null && nullToAbsent
          ? const Value.absent()
          : Value(targetId),
      payload: Value(payload),
      waktu: Value(waktu),
      status: Value(status),
      kodeError: kodeError == null && nullToAbsent
          ? const Value.absent()
          : Value(kodeError),
      pesanError: pesanError == null && nullToAbsent
          ? const Value.absent()
          : Value(pesanError),
      percobaan: Value(percobaan),
      kirimBerikutnyaAt: kirimBerikutnyaAt == null && nullToAbsent
          ? const Value.absent()
          : Value(kirimBerikutnyaAt),
    );
  }

  factory AntreanKejadianData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AntreanKejadianData(
      clientUuid: serializer.fromJson<String>(json['clientUuid']),
      jenis: serializer.fromJson<String>(json['jenis']),
      targetId: serializer.fromJson<String?>(json['targetId']),
      payload: serializer.fromJson<String>(json['payload']),
      waktu: serializer.fromJson<String>(json['waktu']),
      status: serializer.fromJson<String>(json['status']),
      kodeError: serializer.fromJson<String?>(json['kodeError']),
      pesanError: serializer.fromJson<String?>(json['pesanError']),
      percobaan: serializer.fromJson<int>(json['percobaan']),
      kirimBerikutnyaAt: serializer.fromJson<String?>(
        json['kirimBerikutnyaAt'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'clientUuid': serializer.toJson<String>(clientUuid),
      'jenis': serializer.toJson<String>(jenis),
      'targetId': serializer.toJson<String?>(targetId),
      'payload': serializer.toJson<String>(payload),
      'waktu': serializer.toJson<String>(waktu),
      'status': serializer.toJson<String>(status),
      'kodeError': serializer.toJson<String?>(kodeError),
      'pesanError': serializer.toJson<String?>(pesanError),
      'percobaan': serializer.toJson<int>(percobaan),
      'kirimBerikutnyaAt': serializer.toJson<String?>(kirimBerikutnyaAt),
    };
  }

  AntreanKejadianData copyWith({
    String? clientUuid,
    String? jenis,
    Value<String?> targetId = const Value.absent(),
    String? payload,
    String? waktu,
    String? status,
    Value<String?> kodeError = const Value.absent(),
    Value<String?> pesanError = const Value.absent(),
    int? percobaan,
    Value<String?> kirimBerikutnyaAt = const Value.absent(),
  }) => AntreanKejadianData(
    clientUuid: clientUuid ?? this.clientUuid,
    jenis: jenis ?? this.jenis,
    targetId: targetId.present ? targetId.value : this.targetId,
    payload: payload ?? this.payload,
    waktu: waktu ?? this.waktu,
    status: status ?? this.status,
    kodeError: kodeError.present ? kodeError.value : this.kodeError,
    pesanError: pesanError.present ? pesanError.value : this.pesanError,
    percobaan: percobaan ?? this.percobaan,
    kirimBerikutnyaAt: kirimBerikutnyaAt.present
        ? kirimBerikutnyaAt.value
        : this.kirimBerikutnyaAt,
  );
  AntreanKejadianData copyWithCompanion(AntreanKejadianCompanion data) {
    return AntreanKejadianData(
      clientUuid: data.clientUuid.present
          ? data.clientUuid.value
          : this.clientUuid,
      jenis: data.jenis.present ? data.jenis.value : this.jenis,
      targetId: data.targetId.present ? data.targetId.value : this.targetId,
      payload: data.payload.present ? data.payload.value : this.payload,
      waktu: data.waktu.present ? data.waktu.value : this.waktu,
      status: data.status.present ? data.status.value : this.status,
      kodeError: data.kodeError.present ? data.kodeError.value : this.kodeError,
      pesanError: data.pesanError.present
          ? data.pesanError.value
          : this.pesanError,
      percobaan: data.percobaan.present ? data.percobaan.value : this.percobaan,
      kirimBerikutnyaAt: data.kirimBerikutnyaAt.present
          ? data.kirimBerikutnyaAt.value
          : this.kirimBerikutnyaAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AntreanKejadianData(')
          ..write('clientUuid: $clientUuid, ')
          ..write('jenis: $jenis, ')
          ..write('targetId: $targetId, ')
          ..write('payload: $payload, ')
          ..write('waktu: $waktu, ')
          ..write('status: $status, ')
          ..write('kodeError: $kodeError, ')
          ..write('pesanError: $pesanError, ')
          ..write('percobaan: $percobaan, ')
          ..write('kirimBerikutnyaAt: $kirimBerikutnyaAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    clientUuid,
    jenis,
    targetId,
    payload,
    waktu,
    status,
    kodeError,
    pesanError,
    percobaan,
    kirimBerikutnyaAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AntreanKejadianData &&
          other.clientUuid == this.clientUuid &&
          other.jenis == this.jenis &&
          other.targetId == this.targetId &&
          other.payload == this.payload &&
          other.waktu == this.waktu &&
          other.status == this.status &&
          other.kodeError == this.kodeError &&
          other.pesanError == this.pesanError &&
          other.percobaan == this.percobaan &&
          other.kirimBerikutnyaAt == this.kirimBerikutnyaAt);
}

class AntreanKejadianCompanion extends UpdateCompanion<AntreanKejadianData> {
  final Value<String> clientUuid;
  final Value<String> jenis;
  final Value<String?> targetId;
  final Value<String> payload;
  final Value<String> waktu;
  final Value<String> status;
  final Value<String?> kodeError;
  final Value<String?> pesanError;
  final Value<int> percobaan;
  final Value<String?> kirimBerikutnyaAt;
  final Value<int> rowid;
  const AntreanKejadianCompanion({
    this.clientUuid = const Value.absent(),
    this.jenis = const Value.absent(),
    this.targetId = const Value.absent(),
    this.payload = const Value.absent(),
    this.waktu = const Value.absent(),
    this.status = const Value.absent(),
    this.kodeError = const Value.absent(),
    this.pesanError = const Value.absent(),
    this.percobaan = const Value.absent(),
    this.kirimBerikutnyaAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AntreanKejadianCompanion.insert({
    required String clientUuid,
    required String jenis,
    this.targetId = const Value.absent(),
    required String payload,
    required String waktu,
    this.status = const Value.absent(),
    this.kodeError = const Value.absent(),
    this.pesanError = const Value.absent(),
    this.percobaan = const Value.absent(),
    this.kirimBerikutnyaAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : clientUuid = Value(clientUuid),
       jenis = Value(jenis),
       payload = Value(payload),
       waktu = Value(waktu);
  static Insertable<AntreanKejadianData> custom({
    Expression<String>? clientUuid,
    Expression<String>? jenis,
    Expression<String>? targetId,
    Expression<String>? payload,
    Expression<String>? waktu,
    Expression<String>? status,
    Expression<String>? kodeError,
    Expression<String>? pesanError,
    Expression<int>? percobaan,
    Expression<String>? kirimBerikutnyaAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (clientUuid != null) 'client_uuid': clientUuid,
      if (jenis != null) 'jenis': jenis,
      if (targetId != null) 'target_id': targetId,
      if (payload != null) 'payload': payload,
      if (waktu != null) 'waktu': waktu,
      if (status != null) 'status': status,
      if (kodeError != null) 'kode_error': kodeError,
      if (pesanError != null) 'pesan_error': pesanError,
      if (percobaan != null) 'percobaan': percobaan,
      if (kirimBerikutnyaAt != null) 'kirim_berikutnya_at': kirimBerikutnyaAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AntreanKejadianCompanion copyWith({
    Value<String>? clientUuid,
    Value<String>? jenis,
    Value<String?>? targetId,
    Value<String>? payload,
    Value<String>? waktu,
    Value<String>? status,
    Value<String?>? kodeError,
    Value<String?>? pesanError,
    Value<int>? percobaan,
    Value<String?>? kirimBerikutnyaAt,
    Value<int>? rowid,
  }) {
    return AntreanKejadianCompanion(
      clientUuid: clientUuid ?? this.clientUuid,
      jenis: jenis ?? this.jenis,
      targetId: targetId ?? this.targetId,
      payload: payload ?? this.payload,
      waktu: waktu ?? this.waktu,
      status: status ?? this.status,
      kodeError: kodeError ?? this.kodeError,
      pesanError: pesanError ?? this.pesanError,
      percobaan: percobaan ?? this.percobaan,
      kirimBerikutnyaAt: kirimBerikutnyaAt ?? this.kirimBerikutnyaAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (clientUuid.present) {
      map['client_uuid'] = Variable<String>(clientUuid.value);
    }
    if (jenis.present) {
      map['jenis'] = Variable<String>(jenis.value);
    }
    if (targetId.present) {
      map['target_id'] = Variable<String>(targetId.value);
    }
    if (payload.present) {
      map['payload'] = Variable<String>(payload.value);
    }
    if (waktu.present) {
      map['waktu'] = Variable<String>(waktu.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (kodeError.present) {
      map['kode_error'] = Variable<String>(kodeError.value);
    }
    if (pesanError.present) {
      map['pesan_error'] = Variable<String>(pesanError.value);
    }
    if (percobaan.present) {
      map['percobaan'] = Variable<int>(percobaan.value);
    }
    if (kirimBerikutnyaAt.present) {
      map['kirim_berikutnya_at'] = Variable<String>(kirimBerikutnyaAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AntreanKejadianCompanion(')
          ..write('clientUuid: $clientUuid, ')
          ..write('jenis: $jenis, ')
          ..write('targetId: $targetId, ')
          ..write('payload: $payload, ')
          ..write('waktu: $waktu, ')
          ..write('status: $status, ')
          ..write('kodeError: $kodeError, ')
          ..write('pesanError: $pesanError, ')
          ..write('percobaan: $percobaan, ')
          ..write('kirimBerikutnyaAt: $kirimBerikutnyaAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MetaSyncTable extends MetaSync
    with TableInfo<$MetaSyncTable, MetaSyncData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MetaSyncTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _terakhirPullAtMeta = const VerificationMeta(
    'terakhirPullAt',
  );
  @override
  late final GeneratedColumn<String> terakhirPullAt = GeneratedColumn<String>(
    'terakhir_pull_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _haulIdMeta = const VerificationMeta('haulId');
  @override
  late final GeneratedColumn<String> haulId = GeneratedColumn<String>(
    'haul_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _perangkatIdMeta = const VerificationMeta(
    'perangkatId',
  );
  @override
  late final GeneratedColumn<String> perangkatId = GeneratedColumn<String>(
    'perangkat_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    terakhirPullAt,
    haulId,
    perangkatId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'meta_sync';
  @override
  VerificationContext validateIntegrity(
    Insertable<MetaSyncData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('terakhir_pull_at')) {
      context.handle(
        _terakhirPullAtMeta,
        terakhirPullAt.isAcceptableOrUnknown(
          data['terakhir_pull_at']!,
          _terakhirPullAtMeta,
        ),
      );
    }
    if (data.containsKey('haul_id')) {
      context.handle(
        _haulIdMeta,
        haulId.isAcceptableOrUnknown(data['haul_id']!, _haulIdMeta),
      );
    }
    if (data.containsKey('perangkat_id')) {
      context.handle(
        _perangkatIdMeta,
        perangkatId.isAcceptableOrUnknown(
          data['perangkat_id']!,
          _perangkatIdMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MetaSyncData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MetaSyncData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      terakhirPullAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}terakhir_pull_at'],
      ),
      haulId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}haul_id'],
      ),
      perangkatId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}perangkat_id'],
      ),
    );
  }

  @override
  $MetaSyncTable createAlias(String alias) {
    return $MetaSyncTable(attachedDatabase, alias);
  }
}

class MetaSyncData extends DataClass implements Insertable<MetaSyncData> {
  final int id;
  final String? terakhirPullAt;
  final String? haulId;
  final String? perangkatId;
  const MetaSyncData({
    required this.id,
    this.terakhirPullAt,
    this.haulId,
    this.perangkatId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || terakhirPullAt != null) {
      map['terakhir_pull_at'] = Variable<String>(terakhirPullAt);
    }
    if (!nullToAbsent || haulId != null) {
      map['haul_id'] = Variable<String>(haulId);
    }
    if (!nullToAbsent || perangkatId != null) {
      map['perangkat_id'] = Variable<String>(perangkatId);
    }
    return map;
  }

  MetaSyncCompanion toCompanion(bool nullToAbsent) {
    return MetaSyncCompanion(
      id: Value(id),
      terakhirPullAt: terakhirPullAt == null && nullToAbsent
          ? const Value.absent()
          : Value(terakhirPullAt),
      haulId: haulId == null && nullToAbsent
          ? const Value.absent()
          : Value(haulId),
      perangkatId: perangkatId == null && nullToAbsent
          ? const Value.absent()
          : Value(perangkatId),
    );
  }

  factory MetaSyncData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MetaSyncData(
      id: serializer.fromJson<int>(json['id']),
      terakhirPullAt: serializer.fromJson<String?>(json['terakhirPullAt']),
      haulId: serializer.fromJson<String?>(json['haulId']),
      perangkatId: serializer.fromJson<String?>(json['perangkatId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'terakhirPullAt': serializer.toJson<String?>(terakhirPullAt),
      'haulId': serializer.toJson<String?>(haulId),
      'perangkatId': serializer.toJson<String?>(perangkatId),
    };
  }

  MetaSyncData copyWith({
    int? id,
    Value<String?> terakhirPullAt = const Value.absent(),
    Value<String?> haulId = const Value.absent(),
    Value<String?> perangkatId = const Value.absent(),
  }) => MetaSyncData(
    id: id ?? this.id,
    terakhirPullAt: terakhirPullAt.present
        ? terakhirPullAt.value
        : this.terakhirPullAt,
    haulId: haulId.present ? haulId.value : this.haulId,
    perangkatId: perangkatId.present ? perangkatId.value : this.perangkatId,
  );
  MetaSyncData copyWithCompanion(MetaSyncCompanion data) {
    return MetaSyncData(
      id: data.id.present ? data.id.value : this.id,
      terakhirPullAt: data.terakhirPullAt.present
          ? data.terakhirPullAt.value
          : this.terakhirPullAt,
      haulId: data.haulId.present ? data.haulId.value : this.haulId,
      perangkatId: data.perangkatId.present
          ? data.perangkatId.value
          : this.perangkatId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MetaSyncData(')
          ..write('id: $id, ')
          ..write('terakhirPullAt: $terakhirPullAt, ')
          ..write('haulId: $haulId, ')
          ..write('perangkatId: $perangkatId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, terakhirPullAt, haulId, perangkatId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MetaSyncData &&
          other.id == this.id &&
          other.terakhirPullAt == this.terakhirPullAt &&
          other.haulId == this.haulId &&
          other.perangkatId == this.perangkatId);
}

class MetaSyncCompanion extends UpdateCompanion<MetaSyncData> {
  final Value<int> id;
  final Value<String?> terakhirPullAt;
  final Value<String?> haulId;
  final Value<String?> perangkatId;
  const MetaSyncCompanion({
    this.id = const Value.absent(),
    this.terakhirPullAt = const Value.absent(),
    this.haulId = const Value.absent(),
    this.perangkatId = const Value.absent(),
  });
  MetaSyncCompanion.insert({
    this.id = const Value.absent(),
    this.terakhirPullAt = const Value.absent(),
    this.haulId = const Value.absent(),
    this.perangkatId = const Value.absent(),
  });
  static Insertable<MetaSyncData> custom({
    Expression<int>? id,
    Expression<String>? terakhirPullAt,
    Expression<String>? haulId,
    Expression<String>? perangkatId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (terakhirPullAt != null) 'terakhir_pull_at': terakhirPullAt,
      if (haulId != null) 'haul_id': haulId,
      if (perangkatId != null) 'perangkat_id': perangkatId,
    });
  }

  MetaSyncCompanion copyWith({
    Value<int>? id,
    Value<String?>? terakhirPullAt,
    Value<String?>? haulId,
    Value<String?>? perangkatId,
  }) {
    return MetaSyncCompanion(
      id: id ?? this.id,
      terakhirPullAt: terakhirPullAt ?? this.terakhirPullAt,
      haulId: haulId ?? this.haulId,
      perangkatId: perangkatId ?? this.perangkatId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (terakhirPullAt.present) {
      map['terakhir_pull_at'] = Variable<String>(terakhirPullAt.value);
    }
    if (haulId.present) {
      map['haul_id'] = Variable<String>(haulId.value);
    }
    if (perangkatId.present) {
      map['perangkat_id'] = Variable<String>(perangkatId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MetaSyncCompanion(')
          ..write('id: $id, ')
          ..write('terakhirPullAt: $terakhirPullAt, ')
          ..write('haulId: $haulId, ')
          ..write('perangkatId: $perangkatId')
          ..write(')'))
        .toString();
  }
}

class $AcuanHaulTable extends AcuanHaul
    with TableInfo<$AcuanHaulTable, AcuanHaulData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AcuanHaulTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _payloadMeta = const VerificationMeta(
    'payload',
  );
  @override
  late final GeneratedColumn<String> payload = GeneratedColumn<String>(
    'payload',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, payload, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'acuan_haul';
  @override
  VerificationContext validateIntegrity(
    Insertable<AcuanHaulData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('payload')) {
      context.handle(
        _payloadMeta,
        payload.isAcceptableOrUnknown(data['payload']!, _payloadMeta),
      );
    } else if (isInserting) {
      context.missing(_payloadMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AcuanHaulData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AcuanHaulData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      payload: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $AcuanHaulTable createAlias(String alias) {
    return $AcuanHaulTable(attachedDatabase, alias);
  }
}

class AcuanHaulData extends DataClass implements Insertable<AcuanHaulData> {
  final String id;
  final String payload;
  final String updatedAt;
  const AcuanHaulData({
    required this.id,
    required this.payload,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['payload'] = Variable<String>(payload);
    map['updated_at'] = Variable<String>(updatedAt);
    return map;
  }

  AcuanHaulCompanion toCompanion(bool nullToAbsent) {
    return AcuanHaulCompanion(
      id: Value(id),
      payload: Value(payload),
      updatedAt: Value(updatedAt),
    );
  }

  factory AcuanHaulData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AcuanHaulData(
      id: serializer.fromJson<String>(json['id']),
      payload: serializer.fromJson<String>(json['payload']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'payload': serializer.toJson<String>(payload),
      'updatedAt': serializer.toJson<String>(updatedAt),
    };
  }

  AcuanHaulData copyWith({String? id, String? payload, String? updatedAt}) =>
      AcuanHaulData(
        id: id ?? this.id,
        payload: payload ?? this.payload,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  AcuanHaulData copyWithCompanion(AcuanHaulCompanion data) {
    return AcuanHaulData(
      id: data.id.present ? data.id.value : this.id,
      payload: data.payload.present ? data.payload.value : this.payload,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AcuanHaulData(')
          ..write('id: $id, ')
          ..write('payload: $payload, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, payload, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AcuanHaulData &&
          other.id == this.id &&
          other.payload == this.payload &&
          other.updatedAt == this.updatedAt);
}

class AcuanHaulCompanion extends UpdateCompanion<AcuanHaulData> {
  final Value<String> id;
  final Value<String> payload;
  final Value<String> updatedAt;
  final Value<int> rowid;
  const AcuanHaulCompanion({
    this.id = const Value.absent(),
    this.payload = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AcuanHaulCompanion.insert({
    required String id,
    required String payload,
    required String updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       payload = Value(payload),
       updatedAt = Value(updatedAt);
  static Insertable<AcuanHaulData> custom({
    Expression<String>? id,
    Expression<String>? payload,
    Expression<String>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (payload != null) 'payload': payload,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AcuanHaulCompanion copyWith({
    Value<String>? id,
    Value<String>? payload,
    Value<String>? updatedAt,
    Value<int>? rowid,
  }) {
    return AcuanHaulCompanion(
      id: id ?? this.id,
      payload: payload ?? this.payload,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (payload.present) {
      map['payload'] = Variable<String>(payload.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AcuanHaulCompanion(')
          ..write('id: $id, ')
          ..write('payload: $payload, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AcuanPenugasanTable extends AcuanPenugasan
    with TableInfo<$AcuanPenugasanTable, AcuanPenugasanData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AcuanPenugasanTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _payloadMeta = const VerificationMeta(
    'payload',
  );
  @override
  late final GeneratedColumn<String> payload = GeneratedColumn<String>(
    'payload',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, payload, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'acuan_penugasan';
  @override
  VerificationContext validateIntegrity(
    Insertable<AcuanPenugasanData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('payload')) {
      context.handle(
        _payloadMeta,
        payload.isAcceptableOrUnknown(data['payload']!, _payloadMeta),
      );
    } else if (isInserting) {
      context.missing(_payloadMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AcuanPenugasanData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AcuanPenugasanData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      payload: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $AcuanPenugasanTable createAlias(String alias) {
    return $AcuanPenugasanTable(attachedDatabase, alias);
  }
}

class AcuanPenugasanData extends DataClass
    implements Insertable<AcuanPenugasanData> {
  final String id;
  final String payload;
  final String updatedAt;
  const AcuanPenugasanData({
    required this.id,
    required this.payload,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['payload'] = Variable<String>(payload);
    map['updated_at'] = Variable<String>(updatedAt);
    return map;
  }

  AcuanPenugasanCompanion toCompanion(bool nullToAbsent) {
    return AcuanPenugasanCompanion(
      id: Value(id),
      payload: Value(payload),
      updatedAt: Value(updatedAt),
    );
  }

  factory AcuanPenugasanData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AcuanPenugasanData(
      id: serializer.fromJson<String>(json['id']),
      payload: serializer.fromJson<String>(json['payload']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'payload': serializer.toJson<String>(payload),
      'updatedAt': serializer.toJson<String>(updatedAt),
    };
  }

  AcuanPenugasanData copyWith({
    String? id,
    String? payload,
    String? updatedAt,
  }) => AcuanPenugasanData(
    id: id ?? this.id,
    payload: payload ?? this.payload,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  AcuanPenugasanData copyWithCompanion(AcuanPenugasanCompanion data) {
    return AcuanPenugasanData(
      id: data.id.present ? data.id.value : this.id,
      payload: data.payload.present ? data.payload.value : this.payload,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AcuanPenugasanData(')
          ..write('id: $id, ')
          ..write('payload: $payload, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, payload, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AcuanPenugasanData &&
          other.id == this.id &&
          other.payload == this.payload &&
          other.updatedAt == this.updatedAt);
}

class AcuanPenugasanCompanion extends UpdateCompanion<AcuanPenugasanData> {
  final Value<String> id;
  final Value<String> payload;
  final Value<String> updatedAt;
  final Value<int> rowid;
  const AcuanPenugasanCompanion({
    this.id = const Value.absent(),
    this.payload = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AcuanPenugasanCompanion.insert({
    required String id,
    required String payload,
    required String updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       payload = Value(payload),
       updatedAt = Value(updatedAt);
  static Insertable<AcuanPenugasanData> custom({
    Expression<String>? id,
    Expression<String>? payload,
    Expression<String>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (payload != null) 'payload': payload,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AcuanPenugasanCompanion copyWith({
    Value<String>? id,
    Value<String>? payload,
    Value<String>? updatedAt,
    Value<int>? rowid,
  }) {
    return AcuanPenugasanCompanion(
      id: id ?? this.id,
      payload: payload ?? this.payload,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (payload.present) {
      map['payload'] = Variable<String>(payload.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AcuanPenugasanCompanion(')
          ..write('id: $id, ')
          ..write('payload: $payload, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AcuanKantongParkirTable extends AcuanKantongParkir
    with TableInfo<$AcuanKantongParkirTable, AcuanKantongParkirData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AcuanKantongParkirTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _payloadMeta = const VerificationMeta(
    'payload',
  );
  @override
  late final GeneratedColumn<String> payload = GeneratedColumn<String>(
    'payload',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, payload, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'acuan_kantong_parkir';
  @override
  VerificationContext validateIntegrity(
    Insertable<AcuanKantongParkirData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('payload')) {
      context.handle(
        _payloadMeta,
        payload.isAcceptableOrUnknown(data['payload']!, _payloadMeta),
      );
    } else if (isInserting) {
      context.missing(_payloadMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AcuanKantongParkirData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AcuanKantongParkirData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      payload: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $AcuanKantongParkirTable createAlias(String alias) {
    return $AcuanKantongParkirTable(attachedDatabase, alias);
  }
}

class AcuanKantongParkirData extends DataClass
    implements Insertable<AcuanKantongParkirData> {
  final String id;
  final String payload;
  final String updatedAt;
  const AcuanKantongParkirData({
    required this.id,
    required this.payload,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['payload'] = Variable<String>(payload);
    map['updated_at'] = Variable<String>(updatedAt);
    return map;
  }

  AcuanKantongParkirCompanion toCompanion(bool nullToAbsent) {
    return AcuanKantongParkirCompanion(
      id: Value(id),
      payload: Value(payload),
      updatedAt: Value(updatedAt),
    );
  }

  factory AcuanKantongParkirData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AcuanKantongParkirData(
      id: serializer.fromJson<String>(json['id']),
      payload: serializer.fromJson<String>(json['payload']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'payload': serializer.toJson<String>(payload),
      'updatedAt': serializer.toJson<String>(updatedAt),
    };
  }

  AcuanKantongParkirData copyWith({
    String? id,
    String? payload,
    String? updatedAt,
  }) => AcuanKantongParkirData(
    id: id ?? this.id,
    payload: payload ?? this.payload,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  AcuanKantongParkirData copyWithCompanion(AcuanKantongParkirCompanion data) {
    return AcuanKantongParkirData(
      id: data.id.present ? data.id.value : this.id,
      payload: data.payload.present ? data.payload.value : this.payload,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AcuanKantongParkirData(')
          ..write('id: $id, ')
          ..write('payload: $payload, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, payload, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AcuanKantongParkirData &&
          other.id == this.id &&
          other.payload == this.payload &&
          other.updatedAt == this.updatedAt);
}

class AcuanKantongParkirCompanion
    extends UpdateCompanion<AcuanKantongParkirData> {
  final Value<String> id;
  final Value<String> payload;
  final Value<String> updatedAt;
  final Value<int> rowid;
  const AcuanKantongParkirCompanion({
    this.id = const Value.absent(),
    this.payload = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AcuanKantongParkirCompanion.insert({
    required String id,
    required String payload,
    required String updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       payload = Value(payload),
       updatedAt = Value(updatedAt);
  static Insertable<AcuanKantongParkirData> custom({
    Expression<String>? id,
    Expression<String>? payload,
    Expression<String>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (payload != null) 'payload': payload,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AcuanKantongParkirCompanion copyWith({
    Value<String>? id,
    Value<String>? payload,
    Value<String>? updatedAt,
    Value<int>? rowid,
  }) {
    return AcuanKantongParkirCompanion(
      id: id ?? this.id,
      payload: payload ?? this.payload,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (payload.present) {
      map['payload'] = Variable<String>(payload.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AcuanKantongParkirCompanion(')
          ..write('id: $id, ')
          ..write('payload: $payload, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AcuanZonaStikerTable extends AcuanZonaStiker
    with TableInfo<$AcuanZonaStikerTable, AcuanZonaStikerData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AcuanZonaStikerTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _payloadMeta = const VerificationMeta(
    'payload',
  );
  @override
  late final GeneratedColumn<String> payload = GeneratedColumn<String>(
    'payload',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, payload, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'acuan_zona_stiker';
  @override
  VerificationContext validateIntegrity(
    Insertable<AcuanZonaStikerData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('payload')) {
      context.handle(
        _payloadMeta,
        payload.isAcceptableOrUnknown(data['payload']!, _payloadMeta),
      );
    } else if (isInserting) {
      context.missing(_payloadMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AcuanZonaStikerData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AcuanZonaStikerData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      payload: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $AcuanZonaStikerTable createAlias(String alias) {
    return $AcuanZonaStikerTable(attachedDatabase, alias);
  }
}

class AcuanZonaStikerData extends DataClass
    implements Insertable<AcuanZonaStikerData> {
  final String id;
  final String payload;
  final String updatedAt;
  const AcuanZonaStikerData({
    required this.id,
    required this.payload,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['payload'] = Variable<String>(payload);
    map['updated_at'] = Variable<String>(updatedAt);
    return map;
  }

  AcuanZonaStikerCompanion toCompanion(bool nullToAbsent) {
    return AcuanZonaStikerCompanion(
      id: Value(id),
      payload: Value(payload),
      updatedAt: Value(updatedAt),
    );
  }

  factory AcuanZonaStikerData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AcuanZonaStikerData(
      id: serializer.fromJson<String>(json['id']),
      payload: serializer.fromJson<String>(json['payload']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'payload': serializer.toJson<String>(payload),
      'updatedAt': serializer.toJson<String>(updatedAt),
    };
  }

  AcuanZonaStikerData copyWith({
    String? id,
    String? payload,
    String? updatedAt,
  }) => AcuanZonaStikerData(
    id: id ?? this.id,
    payload: payload ?? this.payload,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  AcuanZonaStikerData copyWithCompanion(AcuanZonaStikerCompanion data) {
    return AcuanZonaStikerData(
      id: data.id.present ? data.id.value : this.id,
      payload: data.payload.present ? data.payload.value : this.payload,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AcuanZonaStikerData(')
          ..write('id: $id, ')
          ..write('payload: $payload, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, payload, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AcuanZonaStikerData &&
          other.id == this.id &&
          other.payload == this.payload &&
          other.updatedAt == this.updatedAt);
}

class AcuanZonaStikerCompanion extends UpdateCompanion<AcuanZonaStikerData> {
  final Value<String> id;
  final Value<String> payload;
  final Value<String> updatedAt;
  final Value<int> rowid;
  const AcuanZonaStikerCompanion({
    this.id = const Value.absent(),
    this.payload = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AcuanZonaStikerCompanion.insert({
    required String id,
    required String payload,
    required String updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       payload = Value(payload),
       updatedAt = Value(updatedAt);
  static Insertable<AcuanZonaStikerData> custom({
    Expression<String>? id,
    Expression<String>? payload,
    Expression<String>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (payload != null) 'payload': payload,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AcuanZonaStikerCompanion copyWith({
    Value<String>? id,
    Value<String>? payload,
    Value<String>? updatedAt,
    Value<int>? rowid,
  }) {
    return AcuanZonaStikerCompanion(
      id: id ?? this.id,
      payload: payload ?? this.payload,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (payload.present) {
      map['payload'] = Variable<String>(payload.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AcuanZonaStikerCompanion(')
          ..write('id: $id, ')
          ..write('payload: $payload, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AcuanBarangTable extends AcuanBarang
    with TableInfo<$AcuanBarangTable, AcuanBarangData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AcuanBarangTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _payloadMeta = const VerificationMeta(
    'payload',
  );
  @override
  late final GeneratedColumn<String> payload = GeneratedColumn<String>(
    'payload',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, payload, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'acuan_barang';
  @override
  VerificationContext validateIntegrity(
    Insertable<AcuanBarangData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('payload')) {
      context.handle(
        _payloadMeta,
        payload.isAcceptableOrUnknown(data['payload']!, _payloadMeta),
      );
    } else if (isInserting) {
      context.missing(_payloadMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AcuanBarangData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AcuanBarangData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      payload: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $AcuanBarangTable createAlias(String alias) {
    return $AcuanBarangTable(attachedDatabase, alias);
  }
}

class AcuanBarangData extends DataClass implements Insertable<AcuanBarangData> {
  final String id;
  final String payload;
  final String updatedAt;
  const AcuanBarangData({
    required this.id,
    required this.payload,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['payload'] = Variable<String>(payload);
    map['updated_at'] = Variable<String>(updatedAt);
    return map;
  }

  AcuanBarangCompanion toCompanion(bool nullToAbsent) {
    return AcuanBarangCompanion(
      id: Value(id),
      payload: Value(payload),
      updatedAt: Value(updatedAt),
    );
  }

  factory AcuanBarangData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AcuanBarangData(
      id: serializer.fromJson<String>(json['id']),
      payload: serializer.fromJson<String>(json['payload']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'payload': serializer.toJson<String>(payload),
      'updatedAt': serializer.toJson<String>(updatedAt),
    };
  }

  AcuanBarangData copyWith({String? id, String? payload, String? updatedAt}) =>
      AcuanBarangData(
        id: id ?? this.id,
        payload: payload ?? this.payload,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  AcuanBarangData copyWithCompanion(AcuanBarangCompanion data) {
    return AcuanBarangData(
      id: data.id.present ? data.id.value : this.id,
      payload: data.payload.present ? data.payload.value : this.payload,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AcuanBarangData(')
          ..write('id: $id, ')
          ..write('payload: $payload, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, payload, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AcuanBarangData &&
          other.id == this.id &&
          other.payload == this.payload &&
          other.updatedAt == this.updatedAt);
}

class AcuanBarangCompanion extends UpdateCompanion<AcuanBarangData> {
  final Value<String> id;
  final Value<String> payload;
  final Value<String> updatedAt;
  final Value<int> rowid;
  const AcuanBarangCompanion({
    this.id = const Value.absent(),
    this.payload = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AcuanBarangCompanion.insert({
    required String id,
    required String payload,
    required String updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       payload = Value(payload),
       updatedAt = Value(updatedAt);
  static Insertable<AcuanBarangData> custom({
    Expression<String>? id,
    Expression<String>? payload,
    Expression<String>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (payload != null) 'payload': payload,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AcuanBarangCompanion copyWith({
    Value<String>? id,
    Value<String>? payload,
    Value<String>? updatedAt,
    Value<int>? rowid,
  }) {
    return AcuanBarangCompanion(
      id: id ?? this.id,
      payload: payload ?? this.payload,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (payload.present) {
      map['payload'] = Variable<String>(payload.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AcuanBarangCompanion(')
          ..write('id: $id, ')
          ..write('payload: $payload, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AcuanDapurTable extends AcuanDapur
    with TableInfo<$AcuanDapurTable, AcuanDapurData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AcuanDapurTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _payloadMeta = const VerificationMeta(
    'payload',
  );
  @override
  late final GeneratedColumn<String> payload = GeneratedColumn<String>(
    'payload',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, payload, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'acuan_dapur';
  @override
  VerificationContext validateIntegrity(
    Insertable<AcuanDapurData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('payload')) {
      context.handle(
        _payloadMeta,
        payload.isAcceptableOrUnknown(data['payload']!, _payloadMeta),
      );
    } else if (isInserting) {
      context.missing(_payloadMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AcuanDapurData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AcuanDapurData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      payload: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $AcuanDapurTable createAlias(String alias) {
    return $AcuanDapurTable(attachedDatabase, alias);
  }
}

class AcuanDapurData extends DataClass implements Insertable<AcuanDapurData> {
  final String id;
  final String payload;
  final String updatedAt;
  const AcuanDapurData({
    required this.id,
    required this.payload,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['payload'] = Variable<String>(payload);
    map['updated_at'] = Variable<String>(updatedAt);
    return map;
  }

  AcuanDapurCompanion toCompanion(bool nullToAbsent) {
    return AcuanDapurCompanion(
      id: Value(id),
      payload: Value(payload),
      updatedAt: Value(updatedAt),
    );
  }

  factory AcuanDapurData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AcuanDapurData(
      id: serializer.fromJson<String>(json['id']),
      payload: serializer.fromJson<String>(json['payload']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'payload': serializer.toJson<String>(payload),
      'updatedAt': serializer.toJson<String>(updatedAt),
    };
  }

  AcuanDapurData copyWith({String? id, String? payload, String? updatedAt}) =>
      AcuanDapurData(
        id: id ?? this.id,
        payload: payload ?? this.payload,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  AcuanDapurData copyWithCompanion(AcuanDapurCompanion data) {
    return AcuanDapurData(
      id: data.id.present ? data.id.value : this.id,
      payload: data.payload.present ? data.payload.value : this.payload,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AcuanDapurData(')
          ..write('id: $id, ')
          ..write('payload: $payload, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, payload, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AcuanDapurData &&
          other.id == this.id &&
          other.payload == this.payload &&
          other.updatedAt == this.updatedAt);
}

class AcuanDapurCompanion extends UpdateCompanion<AcuanDapurData> {
  final Value<String> id;
  final Value<String> payload;
  final Value<String> updatedAt;
  final Value<int> rowid;
  const AcuanDapurCompanion({
    this.id = const Value.absent(),
    this.payload = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AcuanDapurCompanion.insert({
    required String id,
    required String payload,
    required String updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       payload = Value(payload),
       updatedAt = Value(updatedAt);
  static Insertable<AcuanDapurData> custom({
    Expression<String>? id,
    Expression<String>? payload,
    Expression<String>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (payload != null) 'payload': payload,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AcuanDapurCompanion copyWith({
    Value<String>? id,
    Value<String>? payload,
    Value<String>? updatedAt,
    Value<int>? rowid,
  }) {
    return AcuanDapurCompanion(
      id: id ?? this.id,
      payload: payload ?? this.payload,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (payload.present) {
      map['payload'] = Variable<String>(payload.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AcuanDapurCompanion(')
          ..write('id: $id, ')
          ..write('payload: $payload, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AcuanPoskoTable extends AcuanPosko
    with TableInfo<$AcuanPoskoTable, AcuanPoskoData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AcuanPoskoTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _payloadMeta = const VerificationMeta(
    'payload',
  );
  @override
  late final GeneratedColumn<String> payload = GeneratedColumn<String>(
    'payload',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, payload, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'acuan_posko';
  @override
  VerificationContext validateIntegrity(
    Insertable<AcuanPoskoData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('payload')) {
      context.handle(
        _payloadMeta,
        payload.isAcceptableOrUnknown(data['payload']!, _payloadMeta),
      );
    } else if (isInserting) {
      context.missing(_payloadMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AcuanPoskoData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AcuanPoskoData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      payload: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $AcuanPoskoTable createAlias(String alias) {
    return $AcuanPoskoTable(attachedDatabase, alias);
  }
}

class AcuanPoskoData extends DataClass implements Insertable<AcuanPoskoData> {
  final String id;
  final String payload;
  final String updatedAt;
  const AcuanPoskoData({
    required this.id,
    required this.payload,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['payload'] = Variable<String>(payload);
    map['updated_at'] = Variable<String>(updatedAt);
    return map;
  }

  AcuanPoskoCompanion toCompanion(bool nullToAbsent) {
    return AcuanPoskoCompanion(
      id: Value(id),
      payload: Value(payload),
      updatedAt: Value(updatedAt),
    );
  }

  factory AcuanPoskoData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AcuanPoskoData(
      id: serializer.fromJson<String>(json['id']),
      payload: serializer.fromJson<String>(json['payload']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'payload': serializer.toJson<String>(payload),
      'updatedAt': serializer.toJson<String>(updatedAt),
    };
  }

  AcuanPoskoData copyWith({String? id, String? payload, String? updatedAt}) =>
      AcuanPoskoData(
        id: id ?? this.id,
        payload: payload ?? this.payload,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  AcuanPoskoData copyWithCompanion(AcuanPoskoCompanion data) {
    return AcuanPoskoData(
      id: data.id.present ? data.id.value : this.id,
      payload: data.payload.present ? data.payload.value : this.payload,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AcuanPoskoData(')
          ..write('id: $id, ')
          ..write('payload: $payload, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, payload, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AcuanPoskoData &&
          other.id == this.id &&
          other.payload == this.payload &&
          other.updatedAt == this.updatedAt);
}

class AcuanPoskoCompanion extends UpdateCompanion<AcuanPoskoData> {
  final Value<String> id;
  final Value<String> payload;
  final Value<String> updatedAt;
  final Value<int> rowid;
  const AcuanPoskoCompanion({
    this.id = const Value.absent(),
    this.payload = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AcuanPoskoCompanion.insert({
    required String id,
    required String payload,
    required String updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       payload = Value(payload),
       updatedAt = Value(updatedAt);
  static Insertable<AcuanPoskoData> custom({
    Expression<String>? id,
    Expression<String>? payload,
    Expression<String>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (payload != null) 'payload': payload,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AcuanPoskoCompanion copyWith({
    Value<String>? id,
    Value<String>? payload,
    Value<String>? updatedAt,
    Value<int>? rowid,
  }) {
    return AcuanPoskoCompanion(
      id: id ?? this.id,
      payload: payload ?? this.payload,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (payload.present) {
      map['payload'] = Variable<String>(payload.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AcuanPoskoCompanion(')
          ..write('id: $id, ')
          ..write('payload: $payload, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AcuanSubposkoTable extends AcuanSubposko
    with TableInfo<$AcuanSubposkoTable, AcuanSubposkoData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AcuanSubposkoTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _payloadMeta = const VerificationMeta(
    'payload',
  );
  @override
  late final GeneratedColumn<String> payload = GeneratedColumn<String>(
    'payload',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, payload, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'acuan_subposko';
  @override
  VerificationContext validateIntegrity(
    Insertable<AcuanSubposkoData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('payload')) {
      context.handle(
        _payloadMeta,
        payload.isAcceptableOrUnknown(data['payload']!, _payloadMeta),
      );
    } else if (isInserting) {
      context.missing(_payloadMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AcuanSubposkoData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AcuanSubposkoData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      payload: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $AcuanSubposkoTable createAlias(String alias) {
    return $AcuanSubposkoTable(attachedDatabase, alias);
  }
}

class AcuanSubposkoData extends DataClass
    implements Insertable<AcuanSubposkoData> {
  final String id;
  final String payload;
  final String updatedAt;
  const AcuanSubposkoData({
    required this.id,
    required this.payload,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['payload'] = Variable<String>(payload);
    map['updated_at'] = Variable<String>(updatedAt);
    return map;
  }

  AcuanSubposkoCompanion toCompanion(bool nullToAbsent) {
    return AcuanSubposkoCompanion(
      id: Value(id),
      payload: Value(payload),
      updatedAt: Value(updatedAt),
    );
  }

  factory AcuanSubposkoData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AcuanSubposkoData(
      id: serializer.fromJson<String>(json['id']),
      payload: serializer.fromJson<String>(json['payload']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'payload': serializer.toJson<String>(payload),
      'updatedAt': serializer.toJson<String>(updatedAt),
    };
  }

  AcuanSubposkoData copyWith({
    String? id,
    String? payload,
    String? updatedAt,
  }) => AcuanSubposkoData(
    id: id ?? this.id,
    payload: payload ?? this.payload,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  AcuanSubposkoData copyWithCompanion(AcuanSubposkoCompanion data) {
    return AcuanSubposkoData(
      id: data.id.present ? data.id.value : this.id,
      payload: data.payload.present ? data.payload.value : this.payload,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AcuanSubposkoData(')
          ..write('id: $id, ')
          ..write('payload: $payload, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, payload, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AcuanSubposkoData &&
          other.id == this.id &&
          other.payload == this.payload &&
          other.updatedAt == this.updatedAt);
}

class AcuanSubposkoCompanion extends UpdateCompanion<AcuanSubposkoData> {
  final Value<String> id;
  final Value<String> payload;
  final Value<String> updatedAt;
  final Value<int> rowid;
  const AcuanSubposkoCompanion({
    this.id = const Value.absent(),
    this.payload = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AcuanSubposkoCompanion.insert({
    required String id,
    required String payload,
    required String updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       payload = Value(payload),
       updatedAt = Value(updatedAt);
  static Insertable<AcuanSubposkoData> custom({
    Expression<String>? id,
    Expression<String>? payload,
    Expression<String>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (payload != null) 'payload': payload,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AcuanSubposkoCompanion copyWith({
    Value<String>? id,
    Value<String>? payload,
    Value<String>? updatedAt,
    Value<int>? rowid,
  }) {
    return AcuanSubposkoCompanion(
      id: id ?? this.id,
      payload: payload ?? this.payload,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (payload.present) {
      map['payload'] = Variable<String>(payload.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AcuanSubposkoCompanion(')
          ..write('id: $id, ')
          ..write('payload: $payload, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AcuanPoskoKesehatanTable extends AcuanPoskoKesehatan
    with TableInfo<$AcuanPoskoKesehatanTable, AcuanPoskoKesehatanData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AcuanPoskoKesehatanTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _payloadMeta = const VerificationMeta(
    'payload',
  );
  @override
  late final GeneratedColumn<String> payload = GeneratedColumn<String>(
    'payload',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, payload, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'acuan_posko_kesehatan';
  @override
  VerificationContext validateIntegrity(
    Insertable<AcuanPoskoKesehatanData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('payload')) {
      context.handle(
        _payloadMeta,
        payload.isAcceptableOrUnknown(data['payload']!, _payloadMeta),
      );
    } else if (isInserting) {
      context.missing(_payloadMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AcuanPoskoKesehatanData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AcuanPoskoKesehatanData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      payload: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $AcuanPoskoKesehatanTable createAlias(String alias) {
    return $AcuanPoskoKesehatanTable(attachedDatabase, alias);
  }
}

class AcuanPoskoKesehatanData extends DataClass
    implements Insertable<AcuanPoskoKesehatanData> {
  final String id;
  final String payload;
  final String updatedAt;
  const AcuanPoskoKesehatanData({
    required this.id,
    required this.payload,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['payload'] = Variable<String>(payload);
    map['updated_at'] = Variable<String>(updatedAt);
    return map;
  }

  AcuanPoskoKesehatanCompanion toCompanion(bool nullToAbsent) {
    return AcuanPoskoKesehatanCompanion(
      id: Value(id),
      payload: Value(payload),
      updatedAt: Value(updatedAt),
    );
  }

  factory AcuanPoskoKesehatanData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AcuanPoskoKesehatanData(
      id: serializer.fromJson<String>(json['id']),
      payload: serializer.fromJson<String>(json['payload']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'payload': serializer.toJson<String>(payload),
      'updatedAt': serializer.toJson<String>(updatedAt),
    };
  }

  AcuanPoskoKesehatanData copyWith({
    String? id,
    String? payload,
    String? updatedAt,
  }) => AcuanPoskoKesehatanData(
    id: id ?? this.id,
    payload: payload ?? this.payload,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  AcuanPoskoKesehatanData copyWithCompanion(AcuanPoskoKesehatanCompanion data) {
    return AcuanPoskoKesehatanData(
      id: data.id.present ? data.id.value : this.id,
      payload: data.payload.present ? data.payload.value : this.payload,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AcuanPoskoKesehatanData(')
          ..write('id: $id, ')
          ..write('payload: $payload, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, payload, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AcuanPoskoKesehatanData &&
          other.id == this.id &&
          other.payload == this.payload &&
          other.updatedAt == this.updatedAt);
}

class AcuanPoskoKesehatanCompanion
    extends UpdateCompanion<AcuanPoskoKesehatanData> {
  final Value<String> id;
  final Value<String> payload;
  final Value<String> updatedAt;
  final Value<int> rowid;
  const AcuanPoskoKesehatanCompanion({
    this.id = const Value.absent(),
    this.payload = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AcuanPoskoKesehatanCompanion.insert({
    required String id,
    required String payload,
    required String updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       payload = Value(payload),
       updatedAt = Value(updatedAt);
  static Insertable<AcuanPoskoKesehatanData> custom({
    Expression<String>? id,
    Expression<String>? payload,
    Expression<String>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (payload != null) 'payload': payload,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AcuanPoskoKesehatanCompanion copyWith({
    Value<String>? id,
    Value<String>? payload,
    Value<String>? updatedAt,
    Value<int>? rowid,
  }) {
    return AcuanPoskoKesehatanCompanion(
      id: id ?? this.id,
      payload: payload ?? this.payload,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (payload.present) {
      map['payload'] = Variable<String>(payload.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AcuanPoskoKesehatanCompanion(')
          ..write('id: $id, ')
          ..write('payload: $payload, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AcuanFasilitasKebersihanTable extends AcuanFasilitasKebersihan
    with
        TableInfo<
          $AcuanFasilitasKebersihanTable,
          AcuanFasilitasKebersihanData
        > {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AcuanFasilitasKebersihanTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _payloadMeta = const VerificationMeta(
    'payload',
  );
  @override
  late final GeneratedColumn<String> payload = GeneratedColumn<String>(
    'payload',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, payload, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'acuan_fasilitas_kebersihan';
  @override
  VerificationContext validateIntegrity(
    Insertable<AcuanFasilitasKebersihanData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('payload')) {
      context.handle(
        _payloadMeta,
        payload.isAcceptableOrUnknown(data['payload']!, _payloadMeta),
      );
    } else if (isInserting) {
      context.missing(_payloadMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AcuanFasilitasKebersihanData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AcuanFasilitasKebersihanData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      payload: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $AcuanFasilitasKebersihanTable createAlias(String alias) {
    return $AcuanFasilitasKebersihanTable(attachedDatabase, alias);
  }
}

class AcuanFasilitasKebersihanData extends DataClass
    implements Insertable<AcuanFasilitasKebersihanData> {
  final String id;
  final String payload;
  final String updatedAt;
  const AcuanFasilitasKebersihanData({
    required this.id,
    required this.payload,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['payload'] = Variable<String>(payload);
    map['updated_at'] = Variable<String>(updatedAt);
    return map;
  }

  AcuanFasilitasKebersihanCompanion toCompanion(bool nullToAbsent) {
    return AcuanFasilitasKebersihanCompanion(
      id: Value(id),
      payload: Value(payload),
      updatedAt: Value(updatedAt),
    );
  }

  factory AcuanFasilitasKebersihanData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AcuanFasilitasKebersihanData(
      id: serializer.fromJson<String>(json['id']),
      payload: serializer.fromJson<String>(json['payload']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'payload': serializer.toJson<String>(payload),
      'updatedAt': serializer.toJson<String>(updatedAt),
    };
  }

  AcuanFasilitasKebersihanData copyWith({
    String? id,
    String? payload,
    String? updatedAt,
  }) => AcuanFasilitasKebersihanData(
    id: id ?? this.id,
    payload: payload ?? this.payload,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  AcuanFasilitasKebersihanData copyWithCompanion(
    AcuanFasilitasKebersihanCompanion data,
  ) {
    return AcuanFasilitasKebersihanData(
      id: data.id.present ? data.id.value : this.id,
      payload: data.payload.present ? data.payload.value : this.payload,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AcuanFasilitasKebersihanData(')
          ..write('id: $id, ')
          ..write('payload: $payload, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, payload, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AcuanFasilitasKebersihanData &&
          other.id == this.id &&
          other.payload == this.payload &&
          other.updatedAt == this.updatedAt);
}

class AcuanFasilitasKebersihanCompanion
    extends UpdateCompanion<AcuanFasilitasKebersihanData> {
  final Value<String> id;
  final Value<String> payload;
  final Value<String> updatedAt;
  final Value<int> rowid;
  const AcuanFasilitasKebersihanCompanion({
    this.id = const Value.absent(),
    this.payload = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AcuanFasilitasKebersihanCompanion.insert({
    required String id,
    required String payload,
    required String updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       payload = Value(payload),
       updatedAt = Value(updatedAt);
  static Insertable<AcuanFasilitasKebersihanData> custom({
    Expression<String>? id,
    Expression<String>? payload,
    Expression<String>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (payload != null) 'payload': payload,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AcuanFasilitasKebersihanCompanion copyWith({
    Value<String>? id,
    Value<String>? payload,
    Value<String>? updatedAt,
    Value<int>? rowid,
  }) {
    return AcuanFasilitasKebersihanCompanion(
      id: id ?? this.id,
      payload: payload ?? this.payload,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (payload.present) {
      map['payload'] = Variable<String>(payload.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AcuanFasilitasKebersihanCompanion(')
          ..write('id: $id, ')
          ..write('payload: $payload, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AcuanJalurTable extends AcuanJalur
    with TableInfo<$AcuanJalurTable, AcuanJalurData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AcuanJalurTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _payloadMeta = const VerificationMeta(
    'payload',
  );
  @override
  late final GeneratedColumn<String> payload = GeneratedColumn<String>(
    'payload',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, payload, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'acuan_jalur';
  @override
  VerificationContext validateIntegrity(
    Insertable<AcuanJalurData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('payload')) {
      context.handle(
        _payloadMeta,
        payload.isAcceptableOrUnknown(data['payload']!, _payloadMeta),
      );
    } else if (isInserting) {
      context.missing(_payloadMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AcuanJalurData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AcuanJalurData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      payload: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $AcuanJalurTable createAlias(String alias) {
    return $AcuanJalurTable(attachedDatabase, alias);
  }
}

class AcuanJalurData extends DataClass implements Insertable<AcuanJalurData> {
  final String id;
  final String payload;
  final String updatedAt;
  const AcuanJalurData({
    required this.id,
    required this.payload,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['payload'] = Variable<String>(payload);
    map['updated_at'] = Variable<String>(updatedAt);
    return map;
  }

  AcuanJalurCompanion toCompanion(bool nullToAbsent) {
    return AcuanJalurCompanion(
      id: Value(id),
      payload: Value(payload),
      updatedAt: Value(updatedAt),
    );
  }

  factory AcuanJalurData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AcuanJalurData(
      id: serializer.fromJson<String>(json['id']),
      payload: serializer.fromJson<String>(json['payload']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'payload': serializer.toJson<String>(payload),
      'updatedAt': serializer.toJson<String>(updatedAt),
    };
  }

  AcuanJalurData copyWith({String? id, String? payload, String? updatedAt}) =>
      AcuanJalurData(
        id: id ?? this.id,
        payload: payload ?? this.payload,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  AcuanJalurData copyWithCompanion(AcuanJalurCompanion data) {
    return AcuanJalurData(
      id: data.id.present ? data.id.value : this.id,
      payload: data.payload.present ? data.payload.value : this.payload,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AcuanJalurData(')
          ..write('id: $id, ')
          ..write('payload: $payload, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, payload, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AcuanJalurData &&
          other.id == this.id &&
          other.payload == this.payload &&
          other.updatedAt == this.updatedAt);
}

class AcuanJalurCompanion extends UpdateCompanion<AcuanJalurData> {
  final Value<String> id;
  final Value<String> payload;
  final Value<String> updatedAt;
  final Value<int> rowid;
  const AcuanJalurCompanion({
    this.id = const Value.absent(),
    this.payload = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AcuanJalurCompanion.insert({
    required String id,
    required String payload,
    required String updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       payload = Value(payload),
       updatedAt = Value(updatedAt);
  static Insertable<AcuanJalurData> custom({
    Expression<String>? id,
    Expression<String>? payload,
    Expression<String>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (payload != null) 'payload': payload,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AcuanJalurCompanion copyWith({
    Value<String>? id,
    Value<String>? payload,
    Value<String>? updatedAt,
    Value<int>? rowid,
  }) {
    return AcuanJalurCompanion(
      id: id ?? this.id,
      payload: payload ?? this.payload,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (payload.present) {
      map['payload'] = Variable<String>(payload.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AcuanJalurCompanion(')
          ..write('id: $id, ')
          ..write('payload: $payload, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AcuanLaporanSayaTable extends AcuanLaporanSaya
    with TableInfo<$AcuanLaporanSayaTable, AcuanLaporanSayaData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AcuanLaporanSayaTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _payloadMeta = const VerificationMeta(
    'payload',
  );
  @override
  late final GeneratedColumn<String> payload = GeneratedColumn<String>(
    'payload',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, payload, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'acuan_laporan_saya';
  @override
  VerificationContext validateIntegrity(
    Insertable<AcuanLaporanSayaData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('payload')) {
      context.handle(
        _payloadMeta,
        payload.isAcceptableOrUnknown(data['payload']!, _payloadMeta),
      );
    } else if (isInserting) {
      context.missing(_payloadMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AcuanLaporanSayaData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AcuanLaporanSayaData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      payload: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $AcuanLaporanSayaTable createAlias(String alias) {
    return $AcuanLaporanSayaTable(attachedDatabase, alias);
  }
}

class AcuanLaporanSayaData extends DataClass
    implements Insertable<AcuanLaporanSayaData> {
  final String id;
  final String payload;
  final String updatedAt;
  const AcuanLaporanSayaData({
    required this.id,
    required this.payload,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['payload'] = Variable<String>(payload);
    map['updated_at'] = Variable<String>(updatedAt);
    return map;
  }

  AcuanLaporanSayaCompanion toCompanion(bool nullToAbsent) {
    return AcuanLaporanSayaCompanion(
      id: Value(id),
      payload: Value(payload),
      updatedAt: Value(updatedAt),
    );
  }

  factory AcuanLaporanSayaData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AcuanLaporanSayaData(
      id: serializer.fromJson<String>(json['id']),
      payload: serializer.fromJson<String>(json['payload']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'payload': serializer.toJson<String>(payload),
      'updatedAt': serializer.toJson<String>(updatedAt),
    };
  }

  AcuanLaporanSayaData copyWith({
    String? id,
    String? payload,
    String? updatedAt,
  }) => AcuanLaporanSayaData(
    id: id ?? this.id,
    payload: payload ?? this.payload,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  AcuanLaporanSayaData copyWithCompanion(AcuanLaporanSayaCompanion data) {
    return AcuanLaporanSayaData(
      id: data.id.present ? data.id.value : this.id,
      payload: data.payload.present ? data.payload.value : this.payload,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AcuanLaporanSayaData(')
          ..write('id: $id, ')
          ..write('payload: $payload, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, payload, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AcuanLaporanSayaData &&
          other.id == this.id &&
          other.payload == this.payload &&
          other.updatedAt == this.updatedAt);
}

class AcuanLaporanSayaCompanion extends UpdateCompanion<AcuanLaporanSayaData> {
  final Value<String> id;
  final Value<String> payload;
  final Value<String> updatedAt;
  final Value<int> rowid;
  const AcuanLaporanSayaCompanion({
    this.id = const Value.absent(),
    this.payload = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AcuanLaporanSayaCompanion.insert({
    required String id,
    required String payload,
    required String updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       payload = Value(payload),
       updatedAt = Value(updatedAt);
  static Insertable<AcuanLaporanSayaData> custom({
    Expression<String>? id,
    Expression<String>? payload,
    Expression<String>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (payload != null) 'payload': payload,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AcuanLaporanSayaCompanion copyWith({
    Value<String>? id,
    Value<String>? payload,
    Value<String>? updatedAt,
    Value<int>? rowid,
  }) {
    return AcuanLaporanSayaCompanion(
      id: id ?? this.id,
      payload: payload ?? this.payload,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (payload.present) {
      map['payload'] = Variable<String>(payload.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AcuanLaporanSayaCompanion(')
          ..write('id: $id, ')
          ..write('payload: $payload, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AcuanPengumumanTable extends AcuanPengumuman
    with TableInfo<$AcuanPengumumanTable, AcuanPengumumanData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AcuanPengumumanTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _payloadMeta = const VerificationMeta(
    'payload',
  );
  @override
  late final GeneratedColumn<String> payload = GeneratedColumn<String>(
    'payload',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, payload, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'acuan_pengumuman';
  @override
  VerificationContext validateIntegrity(
    Insertable<AcuanPengumumanData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('payload')) {
      context.handle(
        _payloadMeta,
        payload.isAcceptableOrUnknown(data['payload']!, _payloadMeta),
      );
    } else if (isInserting) {
      context.missing(_payloadMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AcuanPengumumanData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AcuanPengumumanData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      payload: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $AcuanPengumumanTable createAlias(String alias) {
    return $AcuanPengumumanTable(attachedDatabase, alias);
  }
}

class AcuanPengumumanData extends DataClass
    implements Insertable<AcuanPengumumanData> {
  final String id;
  final String payload;
  final String updatedAt;
  const AcuanPengumumanData({
    required this.id,
    required this.payload,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['payload'] = Variable<String>(payload);
    map['updated_at'] = Variable<String>(updatedAt);
    return map;
  }

  AcuanPengumumanCompanion toCompanion(bool nullToAbsent) {
    return AcuanPengumumanCompanion(
      id: Value(id),
      payload: Value(payload),
      updatedAt: Value(updatedAt),
    );
  }

  factory AcuanPengumumanData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AcuanPengumumanData(
      id: serializer.fromJson<String>(json['id']),
      payload: serializer.fromJson<String>(json['payload']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'payload': serializer.toJson<String>(payload),
      'updatedAt': serializer.toJson<String>(updatedAt),
    };
  }

  AcuanPengumumanData copyWith({
    String? id,
    String? payload,
    String? updatedAt,
  }) => AcuanPengumumanData(
    id: id ?? this.id,
    payload: payload ?? this.payload,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  AcuanPengumumanData copyWithCompanion(AcuanPengumumanCompanion data) {
    return AcuanPengumumanData(
      id: data.id.present ? data.id.value : this.id,
      payload: data.payload.present ? data.payload.value : this.payload,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AcuanPengumumanData(')
          ..write('id: $id, ')
          ..write('payload: $payload, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, payload, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AcuanPengumumanData &&
          other.id == this.id &&
          other.payload == this.payload &&
          other.updatedAt == this.updatedAt);
}

class AcuanPengumumanCompanion extends UpdateCompanion<AcuanPengumumanData> {
  final Value<String> id;
  final Value<String> payload;
  final Value<String> updatedAt;
  final Value<int> rowid;
  const AcuanPengumumanCompanion({
    this.id = const Value.absent(),
    this.payload = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AcuanPengumumanCompanion.insert({
    required String id,
    required String payload,
    required String updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       payload = Value(payload),
       updatedAt = Value(updatedAt);
  static Insertable<AcuanPengumumanData> custom({
    Expression<String>? id,
    Expression<String>? payload,
    Expression<String>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (payload != null) 'payload': payload,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AcuanPengumumanCompanion copyWith({
    Value<String>? id,
    Value<String>? payload,
    Value<String>? updatedAt,
    Value<int>? rowid,
  }) {
    return AcuanPengumumanCompanion(
      id: id ?? this.id,
      payload: payload ?? this.payload,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (payload.present) {
      map['payload'] = Variable<String>(payload.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AcuanPengumumanCompanion(')
          ..write('id: $id, ')
          ..write('payload: $payload, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $AntreanKejadianTable antreanKejadian = $AntreanKejadianTable(
    this,
  );
  late final $MetaSyncTable metaSync = $MetaSyncTable(this);
  late final $AcuanHaulTable acuanHaul = $AcuanHaulTable(this);
  late final $AcuanPenugasanTable acuanPenugasan = $AcuanPenugasanTable(this);
  late final $AcuanKantongParkirTable acuanKantongParkir =
      $AcuanKantongParkirTable(this);
  late final $AcuanZonaStikerTable acuanZonaStiker = $AcuanZonaStikerTable(
    this,
  );
  late final $AcuanBarangTable acuanBarang = $AcuanBarangTable(this);
  late final $AcuanDapurTable acuanDapur = $AcuanDapurTable(this);
  late final $AcuanPoskoTable acuanPosko = $AcuanPoskoTable(this);
  late final $AcuanSubposkoTable acuanSubposko = $AcuanSubposkoTable(this);
  late final $AcuanPoskoKesehatanTable acuanPoskoKesehatan =
      $AcuanPoskoKesehatanTable(this);
  late final $AcuanFasilitasKebersihanTable acuanFasilitasKebersihan =
      $AcuanFasilitasKebersihanTable(this);
  late final $AcuanJalurTable acuanJalur = $AcuanJalurTable(this);
  late final $AcuanLaporanSayaTable acuanLaporanSaya = $AcuanLaporanSayaTable(
    this,
  );
  late final $AcuanPengumumanTable acuanPengumuman = $AcuanPengumumanTable(
    this,
  );
  late final AntreanDao antreanDao = AntreanDao(this as AppDatabase);
  late final AcuanDao acuanDao = AcuanDao(this as AppDatabase);
  late final MetaSyncDao metaSyncDao = MetaSyncDao(this as AppDatabase);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    antreanKejadian,
    metaSync,
    acuanHaul,
    acuanPenugasan,
    acuanKantongParkir,
    acuanZonaStiker,
    acuanBarang,
    acuanDapur,
    acuanPosko,
    acuanSubposko,
    acuanPoskoKesehatan,
    acuanFasilitasKebersihan,
    acuanJalur,
    acuanLaporanSaya,
    acuanPengumuman,
  ];
}

typedef $$AntreanKejadianTableCreateCompanionBuilder =
    AntreanKejadianCompanion Function({
      required String clientUuid,
      required String jenis,
      Value<String?> targetId,
      required String payload,
      required String waktu,
      Value<String> status,
      Value<String?> kodeError,
      Value<String?> pesanError,
      Value<int> percobaan,
      Value<String?> kirimBerikutnyaAt,
      Value<int> rowid,
    });
typedef $$AntreanKejadianTableUpdateCompanionBuilder =
    AntreanKejadianCompanion Function({
      Value<String> clientUuid,
      Value<String> jenis,
      Value<String?> targetId,
      Value<String> payload,
      Value<String> waktu,
      Value<String> status,
      Value<String?> kodeError,
      Value<String?> pesanError,
      Value<int> percobaan,
      Value<String?> kirimBerikutnyaAt,
      Value<int> rowid,
    });

class $$AntreanKejadianTableFilterComposer
    extends Composer<_$AppDatabase, $AntreanKejadianTable> {
  $$AntreanKejadianTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get clientUuid => $composableBuilder(
    column: $table.clientUuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get jenis => $composableBuilder(
    column: $table.jenis,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get targetId => $composableBuilder(
    column: $table.targetId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payload => $composableBuilder(
    column: $table.payload,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get waktu => $composableBuilder(
    column: $table.waktu,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kodeError => $composableBuilder(
    column: $table.kodeError,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pesanError => $composableBuilder(
    column: $table.pesanError,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get percobaan => $composableBuilder(
    column: $table.percobaan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kirimBerikutnyaAt => $composableBuilder(
    column: $table.kirimBerikutnyaAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AntreanKejadianTableOrderingComposer
    extends Composer<_$AppDatabase, $AntreanKejadianTable> {
  $$AntreanKejadianTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get clientUuid => $composableBuilder(
    column: $table.clientUuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get jenis => $composableBuilder(
    column: $table.jenis,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get targetId => $composableBuilder(
    column: $table.targetId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payload => $composableBuilder(
    column: $table.payload,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get waktu => $composableBuilder(
    column: $table.waktu,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kodeError => $composableBuilder(
    column: $table.kodeError,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pesanError => $composableBuilder(
    column: $table.pesanError,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get percobaan => $composableBuilder(
    column: $table.percobaan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kirimBerikutnyaAt => $composableBuilder(
    column: $table.kirimBerikutnyaAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AntreanKejadianTableAnnotationComposer
    extends Composer<_$AppDatabase, $AntreanKejadianTable> {
  $$AntreanKejadianTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get clientUuid => $composableBuilder(
    column: $table.clientUuid,
    builder: (column) => column,
  );

  GeneratedColumn<String> get jenis =>
      $composableBuilder(column: $table.jenis, builder: (column) => column);

  GeneratedColumn<String> get targetId =>
      $composableBuilder(column: $table.targetId, builder: (column) => column);

  GeneratedColumn<String> get payload =>
      $composableBuilder(column: $table.payload, builder: (column) => column);

  GeneratedColumn<String> get waktu =>
      $composableBuilder(column: $table.waktu, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get kodeError =>
      $composableBuilder(column: $table.kodeError, builder: (column) => column);

  GeneratedColumn<String> get pesanError => $composableBuilder(
    column: $table.pesanError,
    builder: (column) => column,
  );

  GeneratedColumn<int> get percobaan =>
      $composableBuilder(column: $table.percobaan, builder: (column) => column);

  GeneratedColumn<String> get kirimBerikutnyaAt => $composableBuilder(
    column: $table.kirimBerikutnyaAt,
    builder: (column) => column,
  );
}

class $$AntreanKejadianTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AntreanKejadianTable,
          AntreanKejadianData,
          $$AntreanKejadianTableFilterComposer,
          $$AntreanKejadianTableOrderingComposer,
          $$AntreanKejadianTableAnnotationComposer,
          $$AntreanKejadianTableCreateCompanionBuilder,
          $$AntreanKejadianTableUpdateCompanionBuilder,
          (
            AntreanKejadianData,
            BaseReferences<
              _$AppDatabase,
              $AntreanKejadianTable,
              AntreanKejadianData
            >,
          ),
          AntreanKejadianData,
          PrefetchHooks Function()
        > {
  $$AntreanKejadianTableTableManager(
    _$AppDatabase db,
    $AntreanKejadianTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AntreanKejadianTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AntreanKejadianTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AntreanKejadianTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> clientUuid = const Value.absent(),
                Value<String> jenis = const Value.absent(),
                Value<String?> targetId = const Value.absent(),
                Value<String> payload = const Value.absent(),
                Value<String> waktu = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> kodeError = const Value.absent(),
                Value<String?> pesanError = const Value.absent(),
                Value<int> percobaan = const Value.absent(),
                Value<String?> kirimBerikutnyaAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AntreanKejadianCompanion(
                clientUuid: clientUuid,
                jenis: jenis,
                targetId: targetId,
                payload: payload,
                waktu: waktu,
                status: status,
                kodeError: kodeError,
                pesanError: pesanError,
                percobaan: percobaan,
                kirimBerikutnyaAt: kirimBerikutnyaAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String clientUuid,
                required String jenis,
                Value<String?> targetId = const Value.absent(),
                required String payload,
                required String waktu,
                Value<String> status = const Value.absent(),
                Value<String?> kodeError = const Value.absent(),
                Value<String?> pesanError = const Value.absent(),
                Value<int> percobaan = const Value.absent(),
                Value<String?> kirimBerikutnyaAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AntreanKejadianCompanion.insert(
                clientUuid: clientUuid,
                jenis: jenis,
                targetId: targetId,
                payload: payload,
                waktu: waktu,
                status: status,
                kodeError: kodeError,
                pesanError: pesanError,
                percobaan: percobaan,
                kirimBerikutnyaAt: kirimBerikutnyaAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AntreanKejadianTable, AntreanKejadianData>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $AntreanKejadianTable,
                    AntreanKejadianData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AntreanKejadianTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AntreanKejadianTable,
      AntreanKejadianData,
      $$AntreanKejadianTableFilterComposer,
      $$AntreanKejadianTableOrderingComposer,
      $$AntreanKejadianTableAnnotationComposer,
      $$AntreanKejadianTableCreateCompanionBuilder,
      $$AntreanKejadianTableUpdateCompanionBuilder,
      (
        AntreanKejadianData,
        BaseReferences<
          _$AppDatabase,
          $AntreanKejadianTable,
          AntreanKejadianData
        >,
      ),
      AntreanKejadianData,
      PrefetchHooks Function()
    >;
typedef $$MetaSyncTableCreateCompanionBuilder = MetaSyncCompanion Function({
  Value<int> id,
  Value<String?> terakhirPullAt,
  Value<String?> haulId,
  Value<String?> perangkatId,
});
typedef $$MetaSyncTableUpdateCompanionBuilder = MetaSyncCompanion Function({
  Value<int> id,
  Value<String?> terakhirPullAt,
  Value<String?> haulId,
  Value<String?> perangkatId,
});

class $$MetaSyncTableFilterComposer
    extends Composer<_$AppDatabase, $MetaSyncTable> {
  $$MetaSyncTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get terakhirPullAt => $composableBuilder(
    column: $table.terakhirPullAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get haulId => $composableBuilder(
    column: $table.haulId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get perangkatId => $composableBuilder(
    column: $table.perangkatId,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MetaSyncTableOrderingComposer
    extends Composer<_$AppDatabase, $MetaSyncTable> {
  $$MetaSyncTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get terakhirPullAt => $composableBuilder(
    column: $table.terakhirPullAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get haulId => $composableBuilder(
    column: $table.haulId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get perangkatId => $composableBuilder(
    column: $table.perangkatId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MetaSyncTableAnnotationComposer
    extends Composer<_$AppDatabase, $MetaSyncTable> {
  $$MetaSyncTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get terakhirPullAt => $composableBuilder(
    column: $table.terakhirPullAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get haulId =>
      $composableBuilder(column: $table.haulId, builder: (column) => column);

  GeneratedColumn<String> get perangkatId => $composableBuilder(
    column: $table.perangkatId,
    builder: (column) => column,
  );
}

class $$MetaSyncTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MetaSyncTable,
          MetaSyncData,
          $$MetaSyncTableFilterComposer,
          $$MetaSyncTableOrderingComposer,
          $$MetaSyncTableAnnotationComposer,
          $$MetaSyncTableCreateCompanionBuilder,
          $$MetaSyncTableUpdateCompanionBuilder,
          (
            MetaSyncData,
            BaseReferences<_$AppDatabase, $MetaSyncTable, MetaSyncData>,
          ),
          MetaSyncData,
          PrefetchHooks Function()
        > {
  $$MetaSyncTableTableManager(_$AppDatabase db, $MetaSyncTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MetaSyncTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MetaSyncTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MetaSyncTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> terakhirPullAt = const Value.absent(),
                Value<String?> haulId = const Value.absent(),
                Value<String?> perangkatId = const Value.absent(),
              }) => MetaSyncCompanion(
                id: id,
                terakhirPullAt: terakhirPullAt,
                haulId: haulId,
                perangkatId: perangkatId,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> terakhirPullAt = const Value.absent(),
                Value<String?> haulId = const Value.absent(),
                Value<String?> perangkatId = const Value.absent(),
              }) => MetaSyncCompanion.insert(
                id: id,
                terakhirPullAt: terakhirPullAt,
                haulId: haulId,
                perangkatId: perangkatId,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MetaSyncTable, MetaSyncData>(table),
                  BaseReferences<_$AppDatabase, $MetaSyncTable, MetaSyncData>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MetaSyncTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MetaSyncTable,
      MetaSyncData,
      $$MetaSyncTableFilterComposer,
      $$MetaSyncTableOrderingComposer,
      $$MetaSyncTableAnnotationComposer,
      $$MetaSyncTableCreateCompanionBuilder,
      $$MetaSyncTableUpdateCompanionBuilder,
      (
        MetaSyncData,
        BaseReferences<_$AppDatabase, $MetaSyncTable, MetaSyncData>,
      ),
      MetaSyncData,
      PrefetchHooks Function()
    >;
typedef $$AcuanHaulTableCreateCompanionBuilder = AcuanHaulCompanion Function({
  required String id,
  required String payload,
  required String updatedAt,
  Value<int> rowid,
});
typedef $$AcuanHaulTableUpdateCompanionBuilder = AcuanHaulCompanion Function({
  Value<String> id,
  Value<String> payload,
  Value<String> updatedAt,
  Value<int> rowid,
});

class $$AcuanHaulTableFilterComposer
    extends Composer<_$AppDatabase, $AcuanHaulTable> {
  $$AcuanHaulTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payload => $composableBuilder(
    column: $table.payload,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AcuanHaulTableOrderingComposer
    extends Composer<_$AppDatabase, $AcuanHaulTable> {
  $$AcuanHaulTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payload => $composableBuilder(
    column: $table.payload,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AcuanHaulTableAnnotationComposer
    extends Composer<_$AppDatabase, $AcuanHaulTable> {
  $$AcuanHaulTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get payload =>
      $composableBuilder(column: $table.payload, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$AcuanHaulTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AcuanHaulTable,
          AcuanHaulData,
          $$AcuanHaulTableFilterComposer,
          $$AcuanHaulTableOrderingComposer,
          $$AcuanHaulTableAnnotationComposer,
          $$AcuanHaulTableCreateCompanionBuilder,
          $$AcuanHaulTableUpdateCompanionBuilder,
          (
            AcuanHaulData,
            BaseReferences<_$AppDatabase, $AcuanHaulTable, AcuanHaulData>,
          ),
          AcuanHaulData,
          PrefetchHooks Function()
        > {
  $$AcuanHaulTableTableManager(_$AppDatabase db, $AcuanHaulTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AcuanHaulTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AcuanHaulTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AcuanHaulTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> payload = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AcuanHaulCompanion(
                id: id,
                payload: payload,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String payload,
                required String updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => AcuanHaulCompanion.insert(
                id: id,
                payload: payload,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AcuanHaulTable, AcuanHaulData>(table),
                  BaseReferences<_$AppDatabase, $AcuanHaulTable, AcuanHaulData>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AcuanHaulTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AcuanHaulTable,
      AcuanHaulData,
      $$AcuanHaulTableFilterComposer,
      $$AcuanHaulTableOrderingComposer,
      $$AcuanHaulTableAnnotationComposer,
      $$AcuanHaulTableCreateCompanionBuilder,
      $$AcuanHaulTableUpdateCompanionBuilder,
      (
        AcuanHaulData,
        BaseReferences<_$AppDatabase, $AcuanHaulTable, AcuanHaulData>,
      ),
      AcuanHaulData,
      PrefetchHooks Function()
    >;
typedef $$AcuanPenugasanTableCreateCompanionBuilder =
    AcuanPenugasanCompanion Function({
      required String id,
      required String payload,
      required String updatedAt,
      Value<int> rowid,
    });
typedef $$AcuanPenugasanTableUpdateCompanionBuilder =
    AcuanPenugasanCompanion Function({
      Value<String> id,
      Value<String> payload,
      Value<String> updatedAt,
      Value<int> rowid,
    });

class $$AcuanPenugasanTableFilterComposer
    extends Composer<_$AppDatabase, $AcuanPenugasanTable> {
  $$AcuanPenugasanTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payload => $composableBuilder(
    column: $table.payload,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AcuanPenugasanTableOrderingComposer
    extends Composer<_$AppDatabase, $AcuanPenugasanTable> {
  $$AcuanPenugasanTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payload => $composableBuilder(
    column: $table.payload,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AcuanPenugasanTableAnnotationComposer
    extends Composer<_$AppDatabase, $AcuanPenugasanTable> {
  $$AcuanPenugasanTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get payload =>
      $composableBuilder(column: $table.payload, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$AcuanPenugasanTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AcuanPenugasanTable,
          AcuanPenugasanData,
          $$AcuanPenugasanTableFilterComposer,
          $$AcuanPenugasanTableOrderingComposer,
          $$AcuanPenugasanTableAnnotationComposer,
          $$AcuanPenugasanTableCreateCompanionBuilder,
          $$AcuanPenugasanTableUpdateCompanionBuilder,
          (
            AcuanPenugasanData,
            BaseReferences<
              _$AppDatabase,
              $AcuanPenugasanTable,
              AcuanPenugasanData
            >,
          ),
          AcuanPenugasanData,
          PrefetchHooks Function()
        > {
  $$AcuanPenugasanTableTableManager(
    _$AppDatabase db,
    $AcuanPenugasanTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AcuanPenugasanTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AcuanPenugasanTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AcuanPenugasanTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> payload = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AcuanPenugasanCompanion(
                id: id,
                payload: payload,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String payload,
                required String updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => AcuanPenugasanCompanion.insert(
                id: id,
                payload: payload,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AcuanPenugasanTable, AcuanPenugasanData>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $AcuanPenugasanTable,
                    AcuanPenugasanData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AcuanPenugasanTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AcuanPenugasanTable,
      AcuanPenugasanData,
      $$AcuanPenugasanTableFilterComposer,
      $$AcuanPenugasanTableOrderingComposer,
      $$AcuanPenugasanTableAnnotationComposer,
      $$AcuanPenugasanTableCreateCompanionBuilder,
      $$AcuanPenugasanTableUpdateCompanionBuilder,
      (
        AcuanPenugasanData,
        BaseReferences<_$AppDatabase, $AcuanPenugasanTable, AcuanPenugasanData>,
      ),
      AcuanPenugasanData,
      PrefetchHooks Function()
    >;
typedef $$AcuanKantongParkirTableCreateCompanionBuilder =
    AcuanKantongParkirCompanion Function({
      required String id,
      required String payload,
      required String updatedAt,
      Value<int> rowid,
    });
typedef $$AcuanKantongParkirTableUpdateCompanionBuilder =
    AcuanKantongParkirCompanion Function({
      Value<String> id,
      Value<String> payload,
      Value<String> updatedAt,
      Value<int> rowid,
    });

class $$AcuanKantongParkirTableFilterComposer
    extends Composer<_$AppDatabase, $AcuanKantongParkirTable> {
  $$AcuanKantongParkirTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payload => $composableBuilder(
    column: $table.payload,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AcuanKantongParkirTableOrderingComposer
    extends Composer<_$AppDatabase, $AcuanKantongParkirTable> {
  $$AcuanKantongParkirTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payload => $composableBuilder(
    column: $table.payload,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AcuanKantongParkirTableAnnotationComposer
    extends Composer<_$AppDatabase, $AcuanKantongParkirTable> {
  $$AcuanKantongParkirTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get payload =>
      $composableBuilder(column: $table.payload, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$AcuanKantongParkirTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AcuanKantongParkirTable,
          AcuanKantongParkirData,
          $$AcuanKantongParkirTableFilterComposer,
          $$AcuanKantongParkirTableOrderingComposer,
          $$AcuanKantongParkirTableAnnotationComposer,
          $$AcuanKantongParkirTableCreateCompanionBuilder,
          $$AcuanKantongParkirTableUpdateCompanionBuilder,
          (
            AcuanKantongParkirData,
            BaseReferences<
              _$AppDatabase,
              $AcuanKantongParkirTable,
              AcuanKantongParkirData
            >,
          ),
          AcuanKantongParkirData,
          PrefetchHooks Function()
        > {
  $$AcuanKantongParkirTableTableManager(
    _$AppDatabase db,
    $AcuanKantongParkirTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AcuanKantongParkirTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AcuanKantongParkirTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AcuanKantongParkirTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> payload = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AcuanKantongParkirCompanion(
                id: id,
                payload: payload,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String payload,
                required String updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => AcuanKantongParkirCompanion.insert(
                id: id,
                payload: payload,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AcuanKantongParkirTable, AcuanKantongParkirData>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $AcuanKantongParkirTable,
                    AcuanKantongParkirData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AcuanKantongParkirTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AcuanKantongParkirTable,
      AcuanKantongParkirData,
      $$AcuanKantongParkirTableFilterComposer,
      $$AcuanKantongParkirTableOrderingComposer,
      $$AcuanKantongParkirTableAnnotationComposer,
      $$AcuanKantongParkirTableCreateCompanionBuilder,
      $$AcuanKantongParkirTableUpdateCompanionBuilder,
      (
        AcuanKantongParkirData,
        BaseReferences<
          _$AppDatabase,
          $AcuanKantongParkirTable,
          AcuanKantongParkirData
        >,
      ),
      AcuanKantongParkirData,
      PrefetchHooks Function()
    >;
typedef $$AcuanZonaStikerTableCreateCompanionBuilder =
    AcuanZonaStikerCompanion Function({
      required String id,
      required String payload,
      required String updatedAt,
      Value<int> rowid,
    });
typedef $$AcuanZonaStikerTableUpdateCompanionBuilder =
    AcuanZonaStikerCompanion Function({
      Value<String> id,
      Value<String> payload,
      Value<String> updatedAt,
      Value<int> rowid,
    });

class $$AcuanZonaStikerTableFilterComposer
    extends Composer<_$AppDatabase, $AcuanZonaStikerTable> {
  $$AcuanZonaStikerTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payload => $composableBuilder(
    column: $table.payload,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AcuanZonaStikerTableOrderingComposer
    extends Composer<_$AppDatabase, $AcuanZonaStikerTable> {
  $$AcuanZonaStikerTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payload => $composableBuilder(
    column: $table.payload,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AcuanZonaStikerTableAnnotationComposer
    extends Composer<_$AppDatabase, $AcuanZonaStikerTable> {
  $$AcuanZonaStikerTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get payload =>
      $composableBuilder(column: $table.payload, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$AcuanZonaStikerTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AcuanZonaStikerTable,
          AcuanZonaStikerData,
          $$AcuanZonaStikerTableFilterComposer,
          $$AcuanZonaStikerTableOrderingComposer,
          $$AcuanZonaStikerTableAnnotationComposer,
          $$AcuanZonaStikerTableCreateCompanionBuilder,
          $$AcuanZonaStikerTableUpdateCompanionBuilder,
          (
            AcuanZonaStikerData,
            BaseReferences<
              _$AppDatabase,
              $AcuanZonaStikerTable,
              AcuanZonaStikerData
            >,
          ),
          AcuanZonaStikerData,
          PrefetchHooks Function()
        > {
  $$AcuanZonaStikerTableTableManager(
    _$AppDatabase db,
    $AcuanZonaStikerTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AcuanZonaStikerTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AcuanZonaStikerTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AcuanZonaStikerTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> payload = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AcuanZonaStikerCompanion(
                id: id,
                payload: payload,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String payload,
                required String updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => AcuanZonaStikerCompanion.insert(
                id: id,
                payload: payload,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AcuanZonaStikerTable, AcuanZonaStikerData>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $AcuanZonaStikerTable,
                    AcuanZonaStikerData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AcuanZonaStikerTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AcuanZonaStikerTable,
      AcuanZonaStikerData,
      $$AcuanZonaStikerTableFilterComposer,
      $$AcuanZonaStikerTableOrderingComposer,
      $$AcuanZonaStikerTableAnnotationComposer,
      $$AcuanZonaStikerTableCreateCompanionBuilder,
      $$AcuanZonaStikerTableUpdateCompanionBuilder,
      (
        AcuanZonaStikerData,
        BaseReferences<
          _$AppDatabase,
          $AcuanZonaStikerTable,
          AcuanZonaStikerData
        >,
      ),
      AcuanZonaStikerData,
      PrefetchHooks Function()
    >;
typedef $$AcuanBarangTableCreateCompanionBuilder =
    AcuanBarangCompanion Function({
      required String id,
      required String payload,
      required String updatedAt,
      Value<int> rowid,
    });
typedef $$AcuanBarangTableUpdateCompanionBuilder =
    AcuanBarangCompanion Function({
      Value<String> id,
      Value<String> payload,
      Value<String> updatedAt,
      Value<int> rowid,
    });

class $$AcuanBarangTableFilterComposer
    extends Composer<_$AppDatabase, $AcuanBarangTable> {
  $$AcuanBarangTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payload => $composableBuilder(
    column: $table.payload,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AcuanBarangTableOrderingComposer
    extends Composer<_$AppDatabase, $AcuanBarangTable> {
  $$AcuanBarangTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payload => $composableBuilder(
    column: $table.payload,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AcuanBarangTableAnnotationComposer
    extends Composer<_$AppDatabase, $AcuanBarangTable> {
  $$AcuanBarangTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get payload =>
      $composableBuilder(column: $table.payload, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$AcuanBarangTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AcuanBarangTable,
          AcuanBarangData,
          $$AcuanBarangTableFilterComposer,
          $$AcuanBarangTableOrderingComposer,
          $$AcuanBarangTableAnnotationComposer,
          $$AcuanBarangTableCreateCompanionBuilder,
          $$AcuanBarangTableUpdateCompanionBuilder,
          (
            AcuanBarangData,
            BaseReferences<_$AppDatabase, $AcuanBarangTable, AcuanBarangData>,
          ),
          AcuanBarangData,
          PrefetchHooks Function()
        > {
  $$AcuanBarangTableTableManager(_$AppDatabase db, $AcuanBarangTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AcuanBarangTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AcuanBarangTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AcuanBarangTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> payload = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AcuanBarangCompanion(
                id: id,
                payload: payload,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String payload,
                required String updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => AcuanBarangCompanion.insert(
                id: id,
                payload: payload,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AcuanBarangTable, AcuanBarangData>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $AcuanBarangTable,
                    AcuanBarangData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AcuanBarangTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AcuanBarangTable,
      AcuanBarangData,
      $$AcuanBarangTableFilterComposer,
      $$AcuanBarangTableOrderingComposer,
      $$AcuanBarangTableAnnotationComposer,
      $$AcuanBarangTableCreateCompanionBuilder,
      $$AcuanBarangTableUpdateCompanionBuilder,
      (
        AcuanBarangData,
        BaseReferences<_$AppDatabase, $AcuanBarangTable, AcuanBarangData>,
      ),
      AcuanBarangData,
      PrefetchHooks Function()
    >;
typedef $$AcuanDapurTableCreateCompanionBuilder = AcuanDapurCompanion Function({
  required String id,
  required String payload,
  required String updatedAt,
  Value<int> rowid,
});
typedef $$AcuanDapurTableUpdateCompanionBuilder = AcuanDapurCompanion Function({
  Value<String> id,
  Value<String> payload,
  Value<String> updatedAt,
  Value<int> rowid,
});

class $$AcuanDapurTableFilterComposer
    extends Composer<_$AppDatabase, $AcuanDapurTable> {
  $$AcuanDapurTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payload => $composableBuilder(
    column: $table.payload,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AcuanDapurTableOrderingComposer
    extends Composer<_$AppDatabase, $AcuanDapurTable> {
  $$AcuanDapurTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payload => $composableBuilder(
    column: $table.payload,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AcuanDapurTableAnnotationComposer
    extends Composer<_$AppDatabase, $AcuanDapurTable> {
  $$AcuanDapurTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get payload =>
      $composableBuilder(column: $table.payload, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$AcuanDapurTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AcuanDapurTable,
          AcuanDapurData,
          $$AcuanDapurTableFilterComposer,
          $$AcuanDapurTableOrderingComposer,
          $$AcuanDapurTableAnnotationComposer,
          $$AcuanDapurTableCreateCompanionBuilder,
          $$AcuanDapurTableUpdateCompanionBuilder,
          (
            AcuanDapurData,
            BaseReferences<_$AppDatabase, $AcuanDapurTable, AcuanDapurData>,
          ),
          AcuanDapurData,
          PrefetchHooks Function()
        > {
  $$AcuanDapurTableTableManager(_$AppDatabase db, $AcuanDapurTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AcuanDapurTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AcuanDapurTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AcuanDapurTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> payload = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AcuanDapurCompanion(
                id: id,
                payload: payload,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String payload,
                required String updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => AcuanDapurCompanion.insert(
                id: id,
                payload: payload,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AcuanDapurTable, AcuanDapurData>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $AcuanDapurTable,
                    AcuanDapurData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AcuanDapurTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AcuanDapurTable,
      AcuanDapurData,
      $$AcuanDapurTableFilterComposer,
      $$AcuanDapurTableOrderingComposer,
      $$AcuanDapurTableAnnotationComposer,
      $$AcuanDapurTableCreateCompanionBuilder,
      $$AcuanDapurTableUpdateCompanionBuilder,
      (
        AcuanDapurData,
        BaseReferences<_$AppDatabase, $AcuanDapurTable, AcuanDapurData>,
      ),
      AcuanDapurData,
      PrefetchHooks Function()
    >;
typedef $$AcuanPoskoTableCreateCompanionBuilder = AcuanPoskoCompanion Function({
  required String id,
  required String payload,
  required String updatedAt,
  Value<int> rowid,
});
typedef $$AcuanPoskoTableUpdateCompanionBuilder = AcuanPoskoCompanion Function({
  Value<String> id,
  Value<String> payload,
  Value<String> updatedAt,
  Value<int> rowid,
});

class $$AcuanPoskoTableFilterComposer
    extends Composer<_$AppDatabase, $AcuanPoskoTable> {
  $$AcuanPoskoTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payload => $composableBuilder(
    column: $table.payload,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AcuanPoskoTableOrderingComposer
    extends Composer<_$AppDatabase, $AcuanPoskoTable> {
  $$AcuanPoskoTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payload => $composableBuilder(
    column: $table.payload,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AcuanPoskoTableAnnotationComposer
    extends Composer<_$AppDatabase, $AcuanPoskoTable> {
  $$AcuanPoskoTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get payload =>
      $composableBuilder(column: $table.payload, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$AcuanPoskoTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AcuanPoskoTable,
          AcuanPoskoData,
          $$AcuanPoskoTableFilterComposer,
          $$AcuanPoskoTableOrderingComposer,
          $$AcuanPoskoTableAnnotationComposer,
          $$AcuanPoskoTableCreateCompanionBuilder,
          $$AcuanPoskoTableUpdateCompanionBuilder,
          (
            AcuanPoskoData,
            BaseReferences<_$AppDatabase, $AcuanPoskoTable, AcuanPoskoData>,
          ),
          AcuanPoskoData,
          PrefetchHooks Function()
        > {
  $$AcuanPoskoTableTableManager(_$AppDatabase db, $AcuanPoskoTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AcuanPoskoTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AcuanPoskoTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AcuanPoskoTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> payload = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AcuanPoskoCompanion(
                id: id,
                payload: payload,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String payload,
                required String updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => AcuanPoskoCompanion.insert(
                id: id,
                payload: payload,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AcuanPoskoTable, AcuanPoskoData>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $AcuanPoskoTable,
                    AcuanPoskoData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AcuanPoskoTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AcuanPoskoTable,
      AcuanPoskoData,
      $$AcuanPoskoTableFilterComposer,
      $$AcuanPoskoTableOrderingComposer,
      $$AcuanPoskoTableAnnotationComposer,
      $$AcuanPoskoTableCreateCompanionBuilder,
      $$AcuanPoskoTableUpdateCompanionBuilder,
      (
        AcuanPoskoData,
        BaseReferences<_$AppDatabase, $AcuanPoskoTable, AcuanPoskoData>,
      ),
      AcuanPoskoData,
      PrefetchHooks Function()
    >;
typedef $$AcuanSubposkoTableCreateCompanionBuilder =
    AcuanSubposkoCompanion Function({
      required String id,
      required String payload,
      required String updatedAt,
      Value<int> rowid,
    });
typedef $$AcuanSubposkoTableUpdateCompanionBuilder =
    AcuanSubposkoCompanion Function({
      Value<String> id,
      Value<String> payload,
      Value<String> updatedAt,
      Value<int> rowid,
    });

class $$AcuanSubposkoTableFilterComposer
    extends Composer<_$AppDatabase, $AcuanSubposkoTable> {
  $$AcuanSubposkoTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payload => $composableBuilder(
    column: $table.payload,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AcuanSubposkoTableOrderingComposer
    extends Composer<_$AppDatabase, $AcuanSubposkoTable> {
  $$AcuanSubposkoTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payload => $composableBuilder(
    column: $table.payload,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AcuanSubposkoTableAnnotationComposer
    extends Composer<_$AppDatabase, $AcuanSubposkoTable> {
  $$AcuanSubposkoTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get payload =>
      $composableBuilder(column: $table.payload, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$AcuanSubposkoTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AcuanSubposkoTable,
          AcuanSubposkoData,
          $$AcuanSubposkoTableFilterComposer,
          $$AcuanSubposkoTableOrderingComposer,
          $$AcuanSubposkoTableAnnotationComposer,
          $$AcuanSubposkoTableCreateCompanionBuilder,
          $$AcuanSubposkoTableUpdateCompanionBuilder,
          (
            AcuanSubposkoData,
            BaseReferences<
              _$AppDatabase,
              $AcuanSubposkoTable,
              AcuanSubposkoData
            >,
          ),
          AcuanSubposkoData,
          PrefetchHooks Function()
        > {
  $$AcuanSubposkoTableTableManager(_$AppDatabase db, $AcuanSubposkoTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AcuanSubposkoTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AcuanSubposkoTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AcuanSubposkoTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> payload = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AcuanSubposkoCompanion(
                id: id,
                payload: payload,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String payload,
                required String updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => AcuanSubposkoCompanion.insert(
                id: id,
                payload: payload,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AcuanSubposkoTable, AcuanSubposkoData>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $AcuanSubposkoTable,
                    AcuanSubposkoData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AcuanSubposkoTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AcuanSubposkoTable,
      AcuanSubposkoData,
      $$AcuanSubposkoTableFilterComposer,
      $$AcuanSubposkoTableOrderingComposer,
      $$AcuanSubposkoTableAnnotationComposer,
      $$AcuanSubposkoTableCreateCompanionBuilder,
      $$AcuanSubposkoTableUpdateCompanionBuilder,
      (
        AcuanSubposkoData,
        BaseReferences<_$AppDatabase, $AcuanSubposkoTable, AcuanSubposkoData>,
      ),
      AcuanSubposkoData,
      PrefetchHooks Function()
    >;
typedef $$AcuanPoskoKesehatanTableCreateCompanionBuilder =
    AcuanPoskoKesehatanCompanion Function({
      required String id,
      required String payload,
      required String updatedAt,
      Value<int> rowid,
    });
typedef $$AcuanPoskoKesehatanTableUpdateCompanionBuilder =
    AcuanPoskoKesehatanCompanion Function({
      Value<String> id,
      Value<String> payload,
      Value<String> updatedAt,
      Value<int> rowid,
    });

class $$AcuanPoskoKesehatanTableFilterComposer
    extends Composer<_$AppDatabase, $AcuanPoskoKesehatanTable> {
  $$AcuanPoskoKesehatanTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payload => $composableBuilder(
    column: $table.payload,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AcuanPoskoKesehatanTableOrderingComposer
    extends Composer<_$AppDatabase, $AcuanPoskoKesehatanTable> {
  $$AcuanPoskoKesehatanTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payload => $composableBuilder(
    column: $table.payload,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AcuanPoskoKesehatanTableAnnotationComposer
    extends Composer<_$AppDatabase, $AcuanPoskoKesehatanTable> {
  $$AcuanPoskoKesehatanTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get payload =>
      $composableBuilder(column: $table.payload, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$AcuanPoskoKesehatanTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AcuanPoskoKesehatanTable,
          AcuanPoskoKesehatanData,
          $$AcuanPoskoKesehatanTableFilterComposer,
          $$AcuanPoskoKesehatanTableOrderingComposer,
          $$AcuanPoskoKesehatanTableAnnotationComposer,
          $$AcuanPoskoKesehatanTableCreateCompanionBuilder,
          $$AcuanPoskoKesehatanTableUpdateCompanionBuilder,
          (
            AcuanPoskoKesehatanData,
            BaseReferences<
              _$AppDatabase,
              $AcuanPoskoKesehatanTable,
              AcuanPoskoKesehatanData
            >,
          ),
          AcuanPoskoKesehatanData,
          PrefetchHooks Function()
        > {
  $$AcuanPoskoKesehatanTableTableManager(
    _$AppDatabase db,
    $AcuanPoskoKesehatanTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AcuanPoskoKesehatanTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AcuanPoskoKesehatanTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$AcuanPoskoKesehatanTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> payload = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AcuanPoskoKesehatanCompanion(
                id: id,
                payload: payload,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String payload,
                required String updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => AcuanPoskoKesehatanCompanion.insert(
                id: id,
                payload: payload,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $AcuanPoskoKesehatanTable,
                    AcuanPoskoKesehatanData
                  >(table),
                  BaseReferences<
                    _$AppDatabase,
                    $AcuanPoskoKesehatanTable,
                    AcuanPoskoKesehatanData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AcuanPoskoKesehatanTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AcuanPoskoKesehatanTable,
      AcuanPoskoKesehatanData,
      $$AcuanPoskoKesehatanTableFilterComposer,
      $$AcuanPoskoKesehatanTableOrderingComposer,
      $$AcuanPoskoKesehatanTableAnnotationComposer,
      $$AcuanPoskoKesehatanTableCreateCompanionBuilder,
      $$AcuanPoskoKesehatanTableUpdateCompanionBuilder,
      (
        AcuanPoskoKesehatanData,
        BaseReferences<
          _$AppDatabase,
          $AcuanPoskoKesehatanTable,
          AcuanPoskoKesehatanData
        >,
      ),
      AcuanPoskoKesehatanData,
      PrefetchHooks Function()
    >;
typedef $$AcuanFasilitasKebersihanTableCreateCompanionBuilder =
    AcuanFasilitasKebersihanCompanion Function({
      required String id,
      required String payload,
      required String updatedAt,
      Value<int> rowid,
    });
typedef $$AcuanFasilitasKebersihanTableUpdateCompanionBuilder =
    AcuanFasilitasKebersihanCompanion Function({
      Value<String> id,
      Value<String> payload,
      Value<String> updatedAt,
      Value<int> rowid,
    });

class $$AcuanFasilitasKebersihanTableFilterComposer
    extends Composer<_$AppDatabase, $AcuanFasilitasKebersihanTable> {
  $$AcuanFasilitasKebersihanTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payload => $composableBuilder(
    column: $table.payload,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AcuanFasilitasKebersihanTableOrderingComposer
    extends Composer<_$AppDatabase, $AcuanFasilitasKebersihanTable> {
  $$AcuanFasilitasKebersihanTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payload => $composableBuilder(
    column: $table.payload,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AcuanFasilitasKebersihanTableAnnotationComposer
    extends Composer<_$AppDatabase, $AcuanFasilitasKebersihanTable> {
  $$AcuanFasilitasKebersihanTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get payload =>
      $composableBuilder(column: $table.payload, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$AcuanFasilitasKebersihanTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AcuanFasilitasKebersihanTable,
          AcuanFasilitasKebersihanData,
          $$AcuanFasilitasKebersihanTableFilterComposer,
          $$AcuanFasilitasKebersihanTableOrderingComposer,
          $$AcuanFasilitasKebersihanTableAnnotationComposer,
          $$AcuanFasilitasKebersihanTableCreateCompanionBuilder,
          $$AcuanFasilitasKebersihanTableUpdateCompanionBuilder,
          (
            AcuanFasilitasKebersihanData,
            BaseReferences<
              _$AppDatabase,
              $AcuanFasilitasKebersihanTable,
              AcuanFasilitasKebersihanData
            >,
          ),
          AcuanFasilitasKebersihanData,
          PrefetchHooks Function()
        > {
  $$AcuanFasilitasKebersihanTableTableManager(
    _$AppDatabase db,
    $AcuanFasilitasKebersihanTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AcuanFasilitasKebersihanTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$AcuanFasilitasKebersihanTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$AcuanFasilitasKebersihanTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> payload = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AcuanFasilitasKebersihanCompanion(
                id: id,
                payload: payload,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String payload,
                required String updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => AcuanFasilitasKebersihanCompanion.insert(
                id: id,
                payload: payload,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $AcuanFasilitasKebersihanTable,
                    AcuanFasilitasKebersihanData
                  >(table),
                  BaseReferences<
                    _$AppDatabase,
                    $AcuanFasilitasKebersihanTable,
                    AcuanFasilitasKebersihanData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AcuanFasilitasKebersihanTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AcuanFasilitasKebersihanTable,
      AcuanFasilitasKebersihanData,
      $$AcuanFasilitasKebersihanTableFilterComposer,
      $$AcuanFasilitasKebersihanTableOrderingComposer,
      $$AcuanFasilitasKebersihanTableAnnotationComposer,
      $$AcuanFasilitasKebersihanTableCreateCompanionBuilder,
      $$AcuanFasilitasKebersihanTableUpdateCompanionBuilder,
      (
        AcuanFasilitasKebersihanData,
        BaseReferences<
          _$AppDatabase,
          $AcuanFasilitasKebersihanTable,
          AcuanFasilitasKebersihanData
        >,
      ),
      AcuanFasilitasKebersihanData,
      PrefetchHooks Function()
    >;
typedef $$AcuanJalurTableCreateCompanionBuilder = AcuanJalurCompanion Function({
  required String id,
  required String payload,
  required String updatedAt,
  Value<int> rowid,
});
typedef $$AcuanJalurTableUpdateCompanionBuilder = AcuanJalurCompanion Function({
  Value<String> id,
  Value<String> payload,
  Value<String> updatedAt,
  Value<int> rowid,
});

class $$AcuanJalurTableFilterComposer
    extends Composer<_$AppDatabase, $AcuanJalurTable> {
  $$AcuanJalurTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payload => $composableBuilder(
    column: $table.payload,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AcuanJalurTableOrderingComposer
    extends Composer<_$AppDatabase, $AcuanJalurTable> {
  $$AcuanJalurTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payload => $composableBuilder(
    column: $table.payload,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AcuanJalurTableAnnotationComposer
    extends Composer<_$AppDatabase, $AcuanJalurTable> {
  $$AcuanJalurTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get payload =>
      $composableBuilder(column: $table.payload, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$AcuanJalurTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AcuanJalurTable,
          AcuanJalurData,
          $$AcuanJalurTableFilterComposer,
          $$AcuanJalurTableOrderingComposer,
          $$AcuanJalurTableAnnotationComposer,
          $$AcuanJalurTableCreateCompanionBuilder,
          $$AcuanJalurTableUpdateCompanionBuilder,
          (
            AcuanJalurData,
            BaseReferences<_$AppDatabase, $AcuanJalurTable, AcuanJalurData>,
          ),
          AcuanJalurData,
          PrefetchHooks Function()
        > {
  $$AcuanJalurTableTableManager(_$AppDatabase db, $AcuanJalurTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AcuanJalurTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AcuanJalurTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AcuanJalurTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> payload = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AcuanJalurCompanion(
                id: id,
                payload: payload,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String payload,
                required String updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => AcuanJalurCompanion.insert(
                id: id,
                payload: payload,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AcuanJalurTable, AcuanJalurData>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $AcuanJalurTable,
                    AcuanJalurData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AcuanJalurTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AcuanJalurTable,
      AcuanJalurData,
      $$AcuanJalurTableFilterComposer,
      $$AcuanJalurTableOrderingComposer,
      $$AcuanJalurTableAnnotationComposer,
      $$AcuanJalurTableCreateCompanionBuilder,
      $$AcuanJalurTableUpdateCompanionBuilder,
      (
        AcuanJalurData,
        BaseReferences<_$AppDatabase, $AcuanJalurTable, AcuanJalurData>,
      ),
      AcuanJalurData,
      PrefetchHooks Function()
    >;
typedef $$AcuanLaporanSayaTableCreateCompanionBuilder =
    AcuanLaporanSayaCompanion Function({
      required String id,
      required String payload,
      required String updatedAt,
      Value<int> rowid,
    });
typedef $$AcuanLaporanSayaTableUpdateCompanionBuilder =
    AcuanLaporanSayaCompanion Function({
      Value<String> id,
      Value<String> payload,
      Value<String> updatedAt,
      Value<int> rowid,
    });

class $$AcuanLaporanSayaTableFilterComposer
    extends Composer<_$AppDatabase, $AcuanLaporanSayaTable> {
  $$AcuanLaporanSayaTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payload => $composableBuilder(
    column: $table.payload,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AcuanLaporanSayaTableOrderingComposer
    extends Composer<_$AppDatabase, $AcuanLaporanSayaTable> {
  $$AcuanLaporanSayaTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payload => $composableBuilder(
    column: $table.payload,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AcuanLaporanSayaTableAnnotationComposer
    extends Composer<_$AppDatabase, $AcuanLaporanSayaTable> {
  $$AcuanLaporanSayaTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get payload =>
      $composableBuilder(column: $table.payload, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$AcuanLaporanSayaTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AcuanLaporanSayaTable,
          AcuanLaporanSayaData,
          $$AcuanLaporanSayaTableFilterComposer,
          $$AcuanLaporanSayaTableOrderingComposer,
          $$AcuanLaporanSayaTableAnnotationComposer,
          $$AcuanLaporanSayaTableCreateCompanionBuilder,
          $$AcuanLaporanSayaTableUpdateCompanionBuilder,
          (
            AcuanLaporanSayaData,
            BaseReferences<
              _$AppDatabase,
              $AcuanLaporanSayaTable,
              AcuanLaporanSayaData
            >,
          ),
          AcuanLaporanSayaData,
          PrefetchHooks Function()
        > {
  $$AcuanLaporanSayaTableTableManager(
    _$AppDatabase db,
    $AcuanLaporanSayaTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AcuanLaporanSayaTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AcuanLaporanSayaTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AcuanLaporanSayaTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> payload = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AcuanLaporanSayaCompanion(
                id: id,
                payload: payload,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String payload,
                required String updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => AcuanLaporanSayaCompanion.insert(
                id: id,
                payload: payload,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AcuanLaporanSayaTable, AcuanLaporanSayaData>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $AcuanLaporanSayaTable,
                    AcuanLaporanSayaData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AcuanLaporanSayaTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AcuanLaporanSayaTable,
      AcuanLaporanSayaData,
      $$AcuanLaporanSayaTableFilterComposer,
      $$AcuanLaporanSayaTableOrderingComposer,
      $$AcuanLaporanSayaTableAnnotationComposer,
      $$AcuanLaporanSayaTableCreateCompanionBuilder,
      $$AcuanLaporanSayaTableUpdateCompanionBuilder,
      (
        AcuanLaporanSayaData,
        BaseReferences<
          _$AppDatabase,
          $AcuanLaporanSayaTable,
          AcuanLaporanSayaData
        >,
      ),
      AcuanLaporanSayaData,
      PrefetchHooks Function()
    >;
typedef $$AcuanPengumumanTableCreateCompanionBuilder =
    AcuanPengumumanCompanion Function({
      required String id,
      required String payload,
      required String updatedAt,
      Value<int> rowid,
    });
typedef $$AcuanPengumumanTableUpdateCompanionBuilder =
    AcuanPengumumanCompanion Function({
      Value<String> id,
      Value<String> payload,
      Value<String> updatedAt,
      Value<int> rowid,
    });

class $$AcuanPengumumanTableFilterComposer
    extends Composer<_$AppDatabase, $AcuanPengumumanTable> {
  $$AcuanPengumumanTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payload => $composableBuilder(
    column: $table.payload,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AcuanPengumumanTableOrderingComposer
    extends Composer<_$AppDatabase, $AcuanPengumumanTable> {
  $$AcuanPengumumanTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payload => $composableBuilder(
    column: $table.payload,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AcuanPengumumanTableAnnotationComposer
    extends Composer<_$AppDatabase, $AcuanPengumumanTable> {
  $$AcuanPengumumanTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get payload =>
      $composableBuilder(column: $table.payload, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$AcuanPengumumanTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AcuanPengumumanTable,
          AcuanPengumumanData,
          $$AcuanPengumumanTableFilterComposer,
          $$AcuanPengumumanTableOrderingComposer,
          $$AcuanPengumumanTableAnnotationComposer,
          $$AcuanPengumumanTableCreateCompanionBuilder,
          $$AcuanPengumumanTableUpdateCompanionBuilder,
          (
            AcuanPengumumanData,
            BaseReferences<
              _$AppDatabase,
              $AcuanPengumumanTable,
              AcuanPengumumanData
            >,
          ),
          AcuanPengumumanData,
          PrefetchHooks Function()
        > {
  $$AcuanPengumumanTableTableManager(
    _$AppDatabase db,
    $AcuanPengumumanTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AcuanPengumumanTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AcuanPengumumanTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AcuanPengumumanTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> payload = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AcuanPengumumanCompanion(
                id: id,
                payload: payload,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String payload,
                required String updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => AcuanPengumumanCompanion.insert(
                id: id,
                payload: payload,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AcuanPengumumanTable, AcuanPengumumanData>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $AcuanPengumumanTable,
                    AcuanPengumumanData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AcuanPengumumanTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AcuanPengumumanTable,
      AcuanPengumumanData,
      $$AcuanPengumumanTableFilterComposer,
      $$AcuanPengumumanTableOrderingComposer,
      $$AcuanPengumumanTableAnnotationComposer,
      $$AcuanPengumumanTableCreateCompanionBuilder,
      $$AcuanPengumumanTableUpdateCompanionBuilder,
      (
        AcuanPengumumanData,
        BaseReferences<
          _$AppDatabase,
          $AcuanPengumumanTable,
          AcuanPengumumanData
        >,
      ),
      AcuanPengumumanData,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$AntreanKejadianTableTableManager get antreanKejadian =>
      $$AntreanKejadianTableTableManager(_db, _db.antreanKejadian);
  $$MetaSyncTableTableManager get metaSync =>
      $$MetaSyncTableTableManager(_db, _db.metaSync);
  $$AcuanHaulTableTableManager get acuanHaul =>
      $$AcuanHaulTableTableManager(_db, _db.acuanHaul);
  $$AcuanPenugasanTableTableManager get acuanPenugasan =>
      $$AcuanPenugasanTableTableManager(_db, _db.acuanPenugasan);
  $$AcuanKantongParkirTableTableManager get acuanKantongParkir =>
      $$AcuanKantongParkirTableTableManager(_db, _db.acuanKantongParkir);
  $$AcuanZonaStikerTableTableManager get acuanZonaStiker =>
      $$AcuanZonaStikerTableTableManager(_db, _db.acuanZonaStiker);
  $$AcuanBarangTableTableManager get acuanBarang =>
      $$AcuanBarangTableTableManager(_db, _db.acuanBarang);
  $$AcuanDapurTableTableManager get acuanDapur =>
      $$AcuanDapurTableTableManager(_db, _db.acuanDapur);
  $$AcuanPoskoTableTableManager get acuanPosko =>
      $$AcuanPoskoTableTableManager(_db, _db.acuanPosko);
  $$AcuanSubposkoTableTableManager get acuanSubposko =>
      $$AcuanSubposkoTableTableManager(_db, _db.acuanSubposko);
  $$AcuanPoskoKesehatanTableTableManager get acuanPoskoKesehatan =>
      $$AcuanPoskoKesehatanTableTableManager(_db, _db.acuanPoskoKesehatan);
  $$AcuanFasilitasKebersihanTableTableManager get acuanFasilitasKebersihan =>
      $$AcuanFasilitasKebersihanTableTableManager(
        _db,
        _db.acuanFasilitasKebersihan,
      );
  $$AcuanJalurTableTableManager get acuanJalur =>
      $$AcuanJalurTableTableManager(_db, _db.acuanJalur);
  $$AcuanLaporanSayaTableTableManager get acuanLaporanSaya =>
      $$AcuanLaporanSayaTableTableManager(_db, _db.acuanLaporanSaya);
  $$AcuanPengumumanTableTableManager get acuanPengumuman =>
      $$AcuanPengumumanTableTableManager(_db, _db.acuanPengumuman);
}
