// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chant_cache_database.dart';

// ignore_for_file: type=lint
class $ChantCacheEntriesTable extends ChantCacheEntries
    with TableInfo<$ChantCacheEntriesTable, ChantCacheEntryRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ChantCacheEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _contentIdMeta = const VerificationMeta(
    'contentId',
  );
  @override
  late final GeneratedColumn<String> contentId = GeneratedColumn<String>(
    'content_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _assetTypeMeta = const VerificationMeta(
    'assetType',
  );
  @override
  late final GeneratedColumn<String> assetType = GeneratedColumn<String>(
    'asset_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _storagePathMeta = const VerificationMeta(
    'storagePath',
  );
  @override
  late final GeneratedColumn<String> storagePath = GeneratedColumn<String>(
    'storage_path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _localFilePathMeta = const VerificationMeta(
    'localFilePath',
  );
  @override
  late final GeneratedColumn<String> localFilePath = GeneratedColumn<String>(
    'local_file_path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cachedVersionMeta = const VerificationMeta(
    'cachedVersion',
  );
  @override
  late final GeneratedColumn<int> cachedVersion = GeneratedColumn<int>(
    'cached_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _remoteUpdatedAtEpochMsMeta =
      const VerificationMeta('remoteUpdatedAtEpochMs');
  @override
  late final GeneratedColumn<int> remoteUpdatedAtEpochMs = GeneratedColumn<int>(
    'remote_updated_at_epoch_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _remoteHashMeta = const VerificationMeta(
    'remoteHash',
  );
  @override
  late final GeneratedColumn<String> remoteHash = GeneratedColumn<String>(
    'remote_hash',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _remoteBytesMeta = const VerificationMeta(
    'remoteBytes',
  );
  @override
  late final GeneratedColumn<int> remoteBytes = GeneratedColumn<int>(
    'remote_bytes',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isValidMeta = const VerificationMeta(
    'isValid',
  );
  @override
  late final GeneratedColumn<bool> isValid = GeneratedColumn<bool>(
    'is_valid',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_valid" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _downloadStateMeta = const VerificationMeta(
    'downloadState',
  );
  @override
  late final GeneratedColumn<String> downloadState = GeneratedColumn<String>(
    'download_state',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pending'),
  );
  static const VerificationMeta _failureCountMeta = const VerificationMeta(
    'failureCount',
  );
  @override
  late final GeneratedColumn<int> failureCount = GeneratedColumn<int>(
    'failure_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _lastErrorMeta = const VerificationMeta(
    'lastError',
  );
  @override
  late final GeneratedColumn<String> lastError = GeneratedColumn<String>(
    'last_error',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastValidatedAtEpochMsMeta =
      const VerificationMeta('lastValidatedAtEpochMs');
  @override
  late final GeneratedColumn<int> lastValidatedAtEpochMs = GeneratedColumn<int>(
    'last_validated_at_epoch_ms',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtEpochMsMeta = const VerificationMeta(
    'createdAtEpochMs',
  );
  @override
  late final GeneratedColumn<int> createdAtEpochMs = GeneratedColumn<int>(
    'created_at_epoch_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtEpochMsMeta = const VerificationMeta(
    'updatedAtEpochMs',
  );
  @override
  late final GeneratedColumn<int> updatedAtEpochMs = GeneratedColumn<int>(
    'updated_at_epoch_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    contentId,
    assetType,
    storagePath,
    localFilePath,
    cachedVersion,
    remoteUpdatedAtEpochMs,
    remoteHash,
    remoteBytes,
    isValid,
    downloadState,
    failureCount,
    lastError,
    lastValidatedAtEpochMs,
    createdAtEpochMs,
    updatedAtEpochMs,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'chant_cache_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<ChantCacheEntryRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('content_id')) {
      context.handle(
        _contentIdMeta,
        contentId.isAcceptableOrUnknown(data['content_id']!, _contentIdMeta),
      );
    } else if (isInserting) {
      context.missing(_contentIdMeta);
    }
    if (data.containsKey('asset_type')) {
      context.handle(
        _assetTypeMeta,
        assetType.isAcceptableOrUnknown(data['asset_type']!, _assetTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_assetTypeMeta);
    }
    if (data.containsKey('storage_path')) {
      context.handle(
        _storagePathMeta,
        storagePath.isAcceptableOrUnknown(
          data['storage_path']!,
          _storagePathMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_storagePathMeta);
    }
    if (data.containsKey('local_file_path')) {
      context.handle(
        _localFilePathMeta,
        localFilePath.isAcceptableOrUnknown(
          data['local_file_path']!,
          _localFilePathMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_localFilePathMeta);
    }
    if (data.containsKey('cached_version')) {
      context.handle(
        _cachedVersionMeta,
        cachedVersion.isAcceptableOrUnknown(
          data['cached_version']!,
          _cachedVersionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_cachedVersionMeta);
    }
    if (data.containsKey('remote_updated_at_epoch_ms')) {
      context.handle(
        _remoteUpdatedAtEpochMsMeta,
        remoteUpdatedAtEpochMs.isAcceptableOrUnknown(
          data['remote_updated_at_epoch_ms']!,
          _remoteUpdatedAtEpochMsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_remoteUpdatedAtEpochMsMeta);
    }
    if (data.containsKey('remote_hash')) {
      context.handle(
        _remoteHashMeta,
        remoteHash.isAcceptableOrUnknown(data['remote_hash']!, _remoteHashMeta),
      );
    }
    if (data.containsKey('remote_bytes')) {
      context.handle(
        _remoteBytesMeta,
        remoteBytes.isAcceptableOrUnknown(
          data['remote_bytes']!,
          _remoteBytesMeta,
        ),
      );
    }
    if (data.containsKey('is_valid')) {
      context.handle(
        _isValidMeta,
        isValid.isAcceptableOrUnknown(data['is_valid']!, _isValidMeta),
      );
    }
    if (data.containsKey('download_state')) {
      context.handle(
        _downloadStateMeta,
        downloadState.isAcceptableOrUnknown(
          data['download_state']!,
          _downloadStateMeta,
        ),
      );
    }
    if (data.containsKey('failure_count')) {
      context.handle(
        _failureCountMeta,
        failureCount.isAcceptableOrUnknown(
          data['failure_count']!,
          _failureCountMeta,
        ),
      );
    }
    if (data.containsKey('last_error')) {
      context.handle(
        _lastErrorMeta,
        lastError.isAcceptableOrUnknown(data['last_error']!, _lastErrorMeta),
      );
    }
    if (data.containsKey('last_validated_at_epoch_ms')) {
      context.handle(
        _lastValidatedAtEpochMsMeta,
        lastValidatedAtEpochMs.isAcceptableOrUnknown(
          data['last_validated_at_epoch_ms']!,
          _lastValidatedAtEpochMsMeta,
        ),
      );
    }
    if (data.containsKey('created_at_epoch_ms')) {
      context.handle(
        _createdAtEpochMsMeta,
        createdAtEpochMs.isAcceptableOrUnknown(
          data['created_at_epoch_ms']!,
          _createdAtEpochMsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_createdAtEpochMsMeta);
    }
    if (data.containsKey('updated_at_epoch_ms')) {
      context.handle(
        _updatedAtEpochMsMeta,
        updatedAtEpochMs.isAcceptableOrUnknown(
          data['updated_at_epoch_ms']!,
          _updatedAtEpochMsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtEpochMsMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {contentId, assetType},
  ];
  @override
  ChantCacheEntryRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ChantCacheEntryRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      contentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}content_id'],
      )!,
      assetType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}asset_type'],
      )!,
      storagePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}storage_path'],
      )!,
      localFilePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}local_file_path'],
      )!,
      cachedVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cached_version'],
      )!,
      remoteUpdatedAtEpochMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}remote_updated_at_epoch_ms'],
      )!,
      remoteHash: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}remote_hash'],
      ),
      remoteBytes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}remote_bytes'],
      ),
      isValid: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_valid'],
      )!,
      downloadState: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}download_state'],
      )!,
      failureCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}failure_count'],
      )!,
      lastError: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_error'],
      ),
      lastValidatedAtEpochMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}last_validated_at_epoch_ms'],
      ),
      createdAtEpochMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at_epoch_ms'],
      )!,
      updatedAtEpochMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at_epoch_ms'],
      )!,
    );
  }

  @override
  $ChantCacheEntriesTable createAlias(String alias) {
    return $ChantCacheEntriesTable(attachedDatabase, alias);
  }
}

class ChantCacheEntryRow extends DataClass
    implements Insertable<ChantCacheEntryRow> {
  final String id;
  final String contentId;
  final String assetType;
  final String storagePath;
  final String localFilePath;
  final int cachedVersion;
  final int remoteUpdatedAtEpochMs;
  final String? remoteHash;
  final int? remoteBytes;
  final bool isValid;
  final String downloadState;
  final int failureCount;
  final String? lastError;
  final int? lastValidatedAtEpochMs;
  final int createdAtEpochMs;
  final int updatedAtEpochMs;
  const ChantCacheEntryRow({
    required this.id,
    required this.contentId,
    required this.assetType,
    required this.storagePath,
    required this.localFilePath,
    required this.cachedVersion,
    required this.remoteUpdatedAtEpochMs,
    this.remoteHash,
    this.remoteBytes,
    required this.isValid,
    required this.downloadState,
    required this.failureCount,
    this.lastError,
    this.lastValidatedAtEpochMs,
    required this.createdAtEpochMs,
    required this.updatedAtEpochMs,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['content_id'] = Variable<String>(contentId);
    map['asset_type'] = Variable<String>(assetType);
    map['storage_path'] = Variable<String>(storagePath);
    map['local_file_path'] = Variable<String>(localFilePath);
    map['cached_version'] = Variable<int>(cachedVersion);
    map['remote_updated_at_epoch_ms'] = Variable<int>(remoteUpdatedAtEpochMs);
    if (!nullToAbsent || remoteHash != null) {
      map['remote_hash'] = Variable<String>(remoteHash);
    }
    if (!nullToAbsent || remoteBytes != null) {
      map['remote_bytes'] = Variable<int>(remoteBytes);
    }
    map['is_valid'] = Variable<bool>(isValid);
    map['download_state'] = Variable<String>(downloadState);
    map['failure_count'] = Variable<int>(failureCount);
    if (!nullToAbsent || lastError != null) {
      map['last_error'] = Variable<String>(lastError);
    }
    if (!nullToAbsent || lastValidatedAtEpochMs != null) {
      map['last_validated_at_epoch_ms'] = Variable<int>(lastValidatedAtEpochMs);
    }
    map['created_at_epoch_ms'] = Variable<int>(createdAtEpochMs);
    map['updated_at_epoch_ms'] = Variable<int>(updatedAtEpochMs);
    return map;
  }

  ChantCacheEntriesCompanion toCompanion(bool nullToAbsent) {
    return ChantCacheEntriesCompanion(
      id: Value(id),
      contentId: Value(contentId),
      assetType: Value(assetType),
      storagePath: Value(storagePath),
      localFilePath: Value(localFilePath),
      cachedVersion: Value(cachedVersion),
      remoteUpdatedAtEpochMs: Value(remoteUpdatedAtEpochMs),
      remoteHash: remoteHash == null && nullToAbsent
          ? const Value.absent()
          : Value(remoteHash),
      remoteBytes: remoteBytes == null && nullToAbsent
          ? const Value.absent()
          : Value(remoteBytes),
      isValid: Value(isValid),
      downloadState: Value(downloadState),
      failureCount: Value(failureCount),
      lastError: lastError == null && nullToAbsent
          ? const Value.absent()
          : Value(lastError),
      lastValidatedAtEpochMs: lastValidatedAtEpochMs == null && nullToAbsent
          ? const Value.absent()
          : Value(lastValidatedAtEpochMs),
      createdAtEpochMs: Value(createdAtEpochMs),
      updatedAtEpochMs: Value(updatedAtEpochMs),
    );
  }

  factory ChantCacheEntryRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ChantCacheEntryRow(
      id: serializer.fromJson<String>(json['id']),
      contentId: serializer.fromJson<String>(json['contentId']),
      assetType: serializer.fromJson<String>(json['assetType']),
      storagePath: serializer.fromJson<String>(json['storagePath']),
      localFilePath: serializer.fromJson<String>(json['localFilePath']),
      cachedVersion: serializer.fromJson<int>(json['cachedVersion']),
      remoteUpdatedAtEpochMs: serializer.fromJson<int>(
        json['remoteUpdatedAtEpochMs'],
      ),
      remoteHash: serializer.fromJson<String?>(json['remoteHash']),
      remoteBytes: serializer.fromJson<int?>(json['remoteBytes']),
      isValid: serializer.fromJson<bool>(json['isValid']),
      downloadState: serializer.fromJson<String>(json['downloadState']),
      failureCount: serializer.fromJson<int>(json['failureCount']),
      lastError: serializer.fromJson<String?>(json['lastError']),
      lastValidatedAtEpochMs: serializer.fromJson<int?>(
        json['lastValidatedAtEpochMs'],
      ),
      createdAtEpochMs: serializer.fromJson<int>(json['createdAtEpochMs']),
      updatedAtEpochMs: serializer.fromJson<int>(json['updatedAtEpochMs']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'contentId': serializer.toJson<String>(contentId),
      'assetType': serializer.toJson<String>(assetType),
      'storagePath': serializer.toJson<String>(storagePath),
      'localFilePath': serializer.toJson<String>(localFilePath),
      'cachedVersion': serializer.toJson<int>(cachedVersion),
      'remoteUpdatedAtEpochMs': serializer.toJson<int>(remoteUpdatedAtEpochMs),
      'remoteHash': serializer.toJson<String?>(remoteHash),
      'remoteBytes': serializer.toJson<int?>(remoteBytes),
      'isValid': serializer.toJson<bool>(isValid),
      'downloadState': serializer.toJson<String>(downloadState),
      'failureCount': serializer.toJson<int>(failureCount),
      'lastError': serializer.toJson<String?>(lastError),
      'lastValidatedAtEpochMs': serializer.toJson<int?>(lastValidatedAtEpochMs),
      'createdAtEpochMs': serializer.toJson<int>(createdAtEpochMs),
      'updatedAtEpochMs': serializer.toJson<int>(updatedAtEpochMs),
    };
  }

  ChantCacheEntryRow copyWith({
    String? id,
    String? contentId,
    String? assetType,
    String? storagePath,
    String? localFilePath,
    int? cachedVersion,
    int? remoteUpdatedAtEpochMs,
    Value<String?> remoteHash = const Value.absent(),
    Value<int?> remoteBytes = const Value.absent(),
    bool? isValid,
    String? downloadState,
    int? failureCount,
    Value<String?> lastError = const Value.absent(),
    Value<int?> lastValidatedAtEpochMs = const Value.absent(),
    int? createdAtEpochMs,
    int? updatedAtEpochMs,
  }) => ChantCacheEntryRow(
    id: id ?? this.id,
    contentId: contentId ?? this.contentId,
    assetType: assetType ?? this.assetType,
    storagePath: storagePath ?? this.storagePath,
    localFilePath: localFilePath ?? this.localFilePath,
    cachedVersion: cachedVersion ?? this.cachedVersion,
    remoteUpdatedAtEpochMs:
        remoteUpdatedAtEpochMs ?? this.remoteUpdatedAtEpochMs,
    remoteHash: remoteHash.present ? remoteHash.value : this.remoteHash,
    remoteBytes: remoteBytes.present ? remoteBytes.value : this.remoteBytes,
    isValid: isValid ?? this.isValid,
    downloadState: downloadState ?? this.downloadState,
    failureCount: failureCount ?? this.failureCount,
    lastError: lastError.present ? lastError.value : this.lastError,
    lastValidatedAtEpochMs: lastValidatedAtEpochMs.present
        ? lastValidatedAtEpochMs.value
        : this.lastValidatedAtEpochMs,
    createdAtEpochMs: createdAtEpochMs ?? this.createdAtEpochMs,
    updatedAtEpochMs: updatedAtEpochMs ?? this.updatedAtEpochMs,
  );
  ChantCacheEntryRow copyWithCompanion(ChantCacheEntriesCompanion data) {
    return ChantCacheEntryRow(
      id: data.id.present ? data.id.value : this.id,
      contentId: data.contentId.present ? data.contentId.value : this.contentId,
      assetType: data.assetType.present ? data.assetType.value : this.assetType,
      storagePath: data.storagePath.present
          ? data.storagePath.value
          : this.storagePath,
      localFilePath: data.localFilePath.present
          ? data.localFilePath.value
          : this.localFilePath,
      cachedVersion: data.cachedVersion.present
          ? data.cachedVersion.value
          : this.cachedVersion,
      remoteUpdatedAtEpochMs: data.remoteUpdatedAtEpochMs.present
          ? data.remoteUpdatedAtEpochMs.value
          : this.remoteUpdatedAtEpochMs,
      remoteHash: data.remoteHash.present
          ? data.remoteHash.value
          : this.remoteHash,
      remoteBytes: data.remoteBytes.present
          ? data.remoteBytes.value
          : this.remoteBytes,
      isValid: data.isValid.present ? data.isValid.value : this.isValid,
      downloadState: data.downloadState.present
          ? data.downloadState.value
          : this.downloadState,
      failureCount: data.failureCount.present
          ? data.failureCount.value
          : this.failureCount,
      lastError: data.lastError.present ? data.lastError.value : this.lastError,
      lastValidatedAtEpochMs: data.lastValidatedAtEpochMs.present
          ? data.lastValidatedAtEpochMs.value
          : this.lastValidatedAtEpochMs,
      createdAtEpochMs: data.createdAtEpochMs.present
          ? data.createdAtEpochMs.value
          : this.createdAtEpochMs,
      updatedAtEpochMs: data.updatedAtEpochMs.present
          ? data.updatedAtEpochMs.value
          : this.updatedAtEpochMs,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ChantCacheEntryRow(')
          ..write('id: $id, ')
          ..write('contentId: $contentId, ')
          ..write('assetType: $assetType, ')
          ..write('storagePath: $storagePath, ')
          ..write('localFilePath: $localFilePath, ')
          ..write('cachedVersion: $cachedVersion, ')
          ..write('remoteUpdatedAtEpochMs: $remoteUpdatedAtEpochMs, ')
          ..write('remoteHash: $remoteHash, ')
          ..write('remoteBytes: $remoteBytes, ')
          ..write('isValid: $isValid, ')
          ..write('downloadState: $downloadState, ')
          ..write('failureCount: $failureCount, ')
          ..write('lastError: $lastError, ')
          ..write('lastValidatedAtEpochMs: $lastValidatedAtEpochMs, ')
          ..write('createdAtEpochMs: $createdAtEpochMs, ')
          ..write('updatedAtEpochMs: $updatedAtEpochMs')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    contentId,
    assetType,
    storagePath,
    localFilePath,
    cachedVersion,
    remoteUpdatedAtEpochMs,
    remoteHash,
    remoteBytes,
    isValid,
    downloadState,
    failureCount,
    lastError,
    lastValidatedAtEpochMs,
    createdAtEpochMs,
    updatedAtEpochMs,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ChantCacheEntryRow &&
          other.id == this.id &&
          other.contentId == this.contentId &&
          other.assetType == this.assetType &&
          other.storagePath == this.storagePath &&
          other.localFilePath == this.localFilePath &&
          other.cachedVersion == this.cachedVersion &&
          other.remoteUpdatedAtEpochMs == this.remoteUpdatedAtEpochMs &&
          other.remoteHash == this.remoteHash &&
          other.remoteBytes == this.remoteBytes &&
          other.isValid == this.isValid &&
          other.downloadState == this.downloadState &&
          other.failureCount == this.failureCount &&
          other.lastError == this.lastError &&
          other.lastValidatedAtEpochMs == this.lastValidatedAtEpochMs &&
          other.createdAtEpochMs == this.createdAtEpochMs &&
          other.updatedAtEpochMs == this.updatedAtEpochMs);
}

class ChantCacheEntriesCompanion extends UpdateCompanion<ChantCacheEntryRow> {
  final Value<String> id;
  final Value<String> contentId;
  final Value<String> assetType;
  final Value<String> storagePath;
  final Value<String> localFilePath;
  final Value<int> cachedVersion;
  final Value<int> remoteUpdatedAtEpochMs;
  final Value<String?> remoteHash;
  final Value<int?> remoteBytes;
  final Value<bool> isValid;
  final Value<String> downloadState;
  final Value<int> failureCount;
  final Value<String?> lastError;
  final Value<int?> lastValidatedAtEpochMs;
  final Value<int> createdAtEpochMs;
  final Value<int> updatedAtEpochMs;
  final Value<int> rowid;
  const ChantCacheEntriesCompanion({
    this.id = const Value.absent(),
    this.contentId = const Value.absent(),
    this.assetType = const Value.absent(),
    this.storagePath = const Value.absent(),
    this.localFilePath = const Value.absent(),
    this.cachedVersion = const Value.absent(),
    this.remoteUpdatedAtEpochMs = const Value.absent(),
    this.remoteHash = const Value.absent(),
    this.remoteBytes = const Value.absent(),
    this.isValid = const Value.absent(),
    this.downloadState = const Value.absent(),
    this.failureCount = const Value.absent(),
    this.lastError = const Value.absent(),
    this.lastValidatedAtEpochMs = const Value.absent(),
    this.createdAtEpochMs = const Value.absent(),
    this.updatedAtEpochMs = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ChantCacheEntriesCompanion.insert({
    required String id,
    required String contentId,
    required String assetType,
    required String storagePath,
    required String localFilePath,
    required int cachedVersion,
    required int remoteUpdatedAtEpochMs,
    this.remoteHash = const Value.absent(),
    this.remoteBytes = const Value.absent(),
    this.isValid = const Value.absent(),
    this.downloadState = const Value.absent(),
    this.failureCount = const Value.absent(),
    this.lastError = const Value.absent(),
    this.lastValidatedAtEpochMs = const Value.absent(),
    required int createdAtEpochMs,
    required int updatedAtEpochMs,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       contentId = Value(contentId),
       assetType = Value(assetType),
       storagePath = Value(storagePath),
       localFilePath = Value(localFilePath),
       cachedVersion = Value(cachedVersion),
       remoteUpdatedAtEpochMs = Value(remoteUpdatedAtEpochMs),
       createdAtEpochMs = Value(createdAtEpochMs),
       updatedAtEpochMs = Value(updatedAtEpochMs);
  static Insertable<ChantCacheEntryRow> custom({
    Expression<String>? id,
    Expression<String>? contentId,
    Expression<String>? assetType,
    Expression<String>? storagePath,
    Expression<String>? localFilePath,
    Expression<int>? cachedVersion,
    Expression<int>? remoteUpdatedAtEpochMs,
    Expression<String>? remoteHash,
    Expression<int>? remoteBytes,
    Expression<bool>? isValid,
    Expression<String>? downloadState,
    Expression<int>? failureCount,
    Expression<String>? lastError,
    Expression<int>? lastValidatedAtEpochMs,
    Expression<int>? createdAtEpochMs,
    Expression<int>? updatedAtEpochMs,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (contentId != null) 'content_id': contentId,
      if (assetType != null) 'asset_type': assetType,
      if (storagePath != null) 'storage_path': storagePath,
      if (localFilePath != null) 'local_file_path': localFilePath,
      if (cachedVersion != null) 'cached_version': cachedVersion,
      if (remoteUpdatedAtEpochMs != null)
        'remote_updated_at_epoch_ms': remoteUpdatedAtEpochMs,
      if (remoteHash != null) 'remote_hash': remoteHash,
      if (remoteBytes != null) 'remote_bytes': remoteBytes,
      if (isValid != null) 'is_valid': isValid,
      if (downloadState != null) 'download_state': downloadState,
      if (failureCount != null) 'failure_count': failureCount,
      if (lastError != null) 'last_error': lastError,
      if (lastValidatedAtEpochMs != null)
        'last_validated_at_epoch_ms': lastValidatedAtEpochMs,
      if (createdAtEpochMs != null) 'created_at_epoch_ms': createdAtEpochMs,
      if (updatedAtEpochMs != null) 'updated_at_epoch_ms': updatedAtEpochMs,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ChantCacheEntriesCompanion copyWith({
    Value<String>? id,
    Value<String>? contentId,
    Value<String>? assetType,
    Value<String>? storagePath,
    Value<String>? localFilePath,
    Value<int>? cachedVersion,
    Value<int>? remoteUpdatedAtEpochMs,
    Value<String?>? remoteHash,
    Value<int?>? remoteBytes,
    Value<bool>? isValid,
    Value<String>? downloadState,
    Value<int>? failureCount,
    Value<String?>? lastError,
    Value<int?>? lastValidatedAtEpochMs,
    Value<int>? createdAtEpochMs,
    Value<int>? updatedAtEpochMs,
    Value<int>? rowid,
  }) {
    return ChantCacheEntriesCompanion(
      id: id ?? this.id,
      contentId: contentId ?? this.contentId,
      assetType: assetType ?? this.assetType,
      storagePath: storagePath ?? this.storagePath,
      localFilePath: localFilePath ?? this.localFilePath,
      cachedVersion: cachedVersion ?? this.cachedVersion,
      remoteUpdatedAtEpochMs:
          remoteUpdatedAtEpochMs ?? this.remoteUpdatedAtEpochMs,
      remoteHash: remoteHash ?? this.remoteHash,
      remoteBytes: remoteBytes ?? this.remoteBytes,
      isValid: isValid ?? this.isValid,
      downloadState: downloadState ?? this.downloadState,
      failureCount: failureCount ?? this.failureCount,
      lastError: lastError ?? this.lastError,
      lastValidatedAtEpochMs:
          lastValidatedAtEpochMs ?? this.lastValidatedAtEpochMs,
      createdAtEpochMs: createdAtEpochMs ?? this.createdAtEpochMs,
      updatedAtEpochMs: updatedAtEpochMs ?? this.updatedAtEpochMs,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (contentId.present) {
      map['content_id'] = Variable<String>(contentId.value);
    }
    if (assetType.present) {
      map['asset_type'] = Variable<String>(assetType.value);
    }
    if (storagePath.present) {
      map['storage_path'] = Variable<String>(storagePath.value);
    }
    if (localFilePath.present) {
      map['local_file_path'] = Variable<String>(localFilePath.value);
    }
    if (cachedVersion.present) {
      map['cached_version'] = Variable<int>(cachedVersion.value);
    }
    if (remoteUpdatedAtEpochMs.present) {
      map['remote_updated_at_epoch_ms'] = Variable<int>(
        remoteUpdatedAtEpochMs.value,
      );
    }
    if (remoteHash.present) {
      map['remote_hash'] = Variable<String>(remoteHash.value);
    }
    if (remoteBytes.present) {
      map['remote_bytes'] = Variable<int>(remoteBytes.value);
    }
    if (isValid.present) {
      map['is_valid'] = Variable<bool>(isValid.value);
    }
    if (downloadState.present) {
      map['download_state'] = Variable<String>(downloadState.value);
    }
    if (failureCount.present) {
      map['failure_count'] = Variable<int>(failureCount.value);
    }
    if (lastError.present) {
      map['last_error'] = Variable<String>(lastError.value);
    }
    if (lastValidatedAtEpochMs.present) {
      map['last_validated_at_epoch_ms'] = Variable<int>(
        lastValidatedAtEpochMs.value,
      );
    }
    if (createdAtEpochMs.present) {
      map['created_at_epoch_ms'] = Variable<int>(createdAtEpochMs.value);
    }
    if (updatedAtEpochMs.present) {
      map['updated_at_epoch_ms'] = Variable<int>(updatedAtEpochMs.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ChantCacheEntriesCompanion(')
          ..write('id: $id, ')
          ..write('contentId: $contentId, ')
          ..write('assetType: $assetType, ')
          ..write('storagePath: $storagePath, ')
          ..write('localFilePath: $localFilePath, ')
          ..write('cachedVersion: $cachedVersion, ')
          ..write('remoteUpdatedAtEpochMs: $remoteUpdatedAtEpochMs, ')
          ..write('remoteHash: $remoteHash, ')
          ..write('remoteBytes: $remoteBytes, ')
          ..write('isValid: $isValid, ')
          ..write('downloadState: $downloadState, ')
          ..write('failureCount: $failureCount, ')
          ..write('lastError: $lastError, ')
          ..write('lastValidatedAtEpochMs: $lastValidatedAtEpochMs, ')
          ..write('createdAtEpochMs: $createdAtEpochMs, ')
          ..write('updatedAtEpochMs: $updatedAtEpochMs, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$ChantCacheDatabase extends GeneratedDatabase {
  _$ChantCacheDatabase(QueryExecutor e) : super(e);
  $ChantCacheDatabaseManager get managers => $ChantCacheDatabaseManager(this);
  late final $ChantCacheEntriesTable chantCacheEntries =
      $ChantCacheEntriesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [chantCacheEntries];
}

typedef $$ChantCacheEntriesTableCreateCompanionBuilder =
    ChantCacheEntriesCompanion Function({
      required String id,
      required String contentId,
      required String assetType,
      required String storagePath,
      required String localFilePath,
      required int cachedVersion,
      required int remoteUpdatedAtEpochMs,
      Value<String?> remoteHash,
      Value<int?> remoteBytes,
      Value<bool> isValid,
      Value<String> downloadState,
      Value<int> failureCount,
      Value<String?> lastError,
      Value<int?> lastValidatedAtEpochMs,
      required int createdAtEpochMs,
      required int updatedAtEpochMs,
      Value<int> rowid,
    });
typedef $$ChantCacheEntriesTableUpdateCompanionBuilder =
    ChantCacheEntriesCompanion Function({
      Value<String> id,
      Value<String> contentId,
      Value<String> assetType,
      Value<String> storagePath,
      Value<String> localFilePath,
      Value<int> cachedVersion,
      Value<int> remoteUpdatedAtEpochMs,
      Value<String?> remoteHash,
      Value<int?> remoteBytes,
      Value<bool> isValid,
      Value<String> downloadState,
      Value<int> failureCount,
      Value<String?> lastError,
      Value<int?> lastValidatedAtEpochMs,
      Value<int> createdAtEpochMs,
      Value<int> updatedAtEpochMs,
      Value<int> rowid,
    });

class $$ChantCacheEntriesTableFilterComposer
    extends Composer<_$ChantCacheDatabase, $ChantCacheEntriesTable> {
  $$ChantCacheEntriesTableFilterComposer({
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

  ColumnFilters<String> get contentId => $composableBuilder(
    column: $table.contentId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get assetType => $composableBuilder(
    column: $table.assetType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get storagePath => $composableBuilder(
    column: $table.storagePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get localFilePath => $composableBuilder(
    column: $table.localFilePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get cachedVersion => $composableBuilder(
    column: $table.cachedVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get remoteUpdatedAtEpochMs => $composableBuilder(
    column: $table.remoteUpdatedAtEpochMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get remoteHash => $composableBuilder(
    column: $table.remoteHash,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get remoteBytes => $composableBuilder(
    column: $table.remoteBytes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isValid => $composableBuilder(
    column: $table.isValid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get downloadState => $composableBuilder(
    column: $table.downloadState,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get failureCount => $composableBuilder(
    column: $table.failureCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastError => $composableBuilder(
    column: $table.lastError,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lastValidatedAtEpochMs => $composableBuilder(
    column: $table.lastValidatedAtEpochMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAtEpochMs => $composableBuilder(
    column: $table.createdAtEpochMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAtEpochMs => $composableBuilder(
    column: $table.updatedAtEpochMs,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ChantCacheEntriesTableOrderingComposer
    extends Composer<_$ChantCacheDatabase, $ChantCacheEntriesTable> {
  $$ChantCacheEntriesTableOrderingComposer({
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

  ColumnOrderings<String> get contentId => $composableBuilder(
    column: $table.contentId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get assetType => $composableBuilder(
    column: $table.assetType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get storagePath => $composableBuilder(
    column: $table.storagePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get localFilePath => $composableBuilder(
    column: $table.localFilePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get cachedVersion => $composableBuilder(
    column: $table.cachedVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get remoteUpdatedAtEpochMs => $composableBuilder(
    column: $table.remoteUpdatedAtEpochMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get remoteHash => $composableBuilder(
    column: $table.remoteHash,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get remoteBytes => $composableBuilder(
    column: $table.remoteBytes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isValid => $composableBuilder(
    column: $table.isValid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get downloadState => $composableBuilder(
    column: $table.downloadState,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get failureCount => $composableBuilder(
    column: $table.failureCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastError => $composableBuilder(
    column: $table.lastError,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lastValidatedAtEpochMs => $composableBuilder(
    column: $table.lastValidatedAtEpochMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAtEpochMs => $composableBuilder(
    column: $table.createdAtEpochMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAtEpochMs => $composableBuilder(
    column: $table.updatedAtEpochMs,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ChantCacheEntriesTableAnnotationComposer
    extends Composer<_$ChantCacheDatabase, $ChantCacheEntriesTable> {
  $$ChantCacheEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get contentId =>
      $composableBuilder(column: $table.contentId, builder: (column) => column);

  GeneratedColumn<String> get assetType =>
      $composableBuilder(column: $table.assetType, builder: (column) => column);

  GeneratedColumn<String> get storagePath => $composableBuilder(
    column: $table.storagePath,
    builder: (column) => column,
  );

  GeneratedColumn<String> get localFilePath => $composableBuilder(
    column: $table.localFilePath,
    builder: (column) => column,
  );

  GeneratedColumn<int> get cachedVersion => $composableBuilder(
    column: $table.cachedVersion,
    builder: (column) => column,
  );

  GeneratedColumn<int> get remoteUpdatedAtEpochMs => $composableBuilder(
    column: $table.remoteUpdatedAtEpochMs,
    builder: (column) => column,
  );

  GeneratedColumn<String> get remoteHash => $composableBuilder(
    column: $table.remoteHash,
    builder: (column) => column,
  );

  GeneratedColumn<int> get remoteBytes => $composableBuilder(
    column: $table.remoteBytes,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isValid =>
      $composableBuilder(column: $table.isValid, builder: (column) => column);

  GeneratedColumn<String> get downloadState => $composableBuilder(
    column: $table.downloadState,
    builder: (column) => column,
  );

  GeneratedColumn<int> get failureCount => $composableBuilder(
    column: $table.failureCount,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lastError =>
      $composableBuilder(column: $table.lastError, builder: (column) => column);

  GeneratedColumn<int> get lastValidatedAtEpochMs => $composableBuilder(
    column: $table.lastValidatedAtEpochMs,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAtEpochMs => $composableBuilder(
    column: $table.createdAtEpochMs,
    builder: (column) => column,
  );

  GeneratedColumn<int> get updatedAtEpochMs => $composableBuilder(
    column: $table.updatedAtEpochMs,
    builder: (column) => column,
  );
}

class $$ChantCacheEntriesTableTableManager
    extends
        RootTableManager<
          _$ChantCacheDatabase,
          $ChantCacheEntriesTable,
          ChantCacheEntryRow,
          $$ChantCacheEntriesTableFilterComposer,
          $$ChantCacheEntriesTableOrderingComposer,
          $$ChantCacheEntriesTableAnnotationComposer,
          $$ChantCacheEntriesTableCreateCompanionBuilder,
          $$ChantCacheEntriesTableUpdateCompanionBuilder,
          (
            ChantCacheEntryRow,
            BaseReferences<
              _$ChantCacheDatabase,
              $ChantCacheEntriesTable,
              ChantCacheEntryRow
            >,
          ),
          ChantCacheEntryRow,
          PrefetchHooks Function()
        > {
  $$ChantCacheEntriesTableTableManager(
    _$ChantCacheDatabase db,
    $ChantCacheEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ChantCacheEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ChantCacheEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ChantCacheEntriesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> contentId = const Value.absent(),
                Value<String> assetType = const Value.absent(),
                Value<String> storagePath = const Value.absent(),
                Value<String> localFilePath = const Value.absent(),
                Value<int> cachedVersion = const Value.absent(),
                Value<int> remoteUpdatedAtEpochMs = const Value.absent(),
                Value<String?> remoteHash = const Value.absent(),
                Value<int?> remoteBytes = const Value.absent(),
                Value<bool> isValid = const Value.absent(),
                Value<String> downloadState = const Value.absent(),
                Value<int> failureCount = const Value.absent(),
                Value<String?> lastError = const Value.absent(),
                Value<int?> lastValidatedAtEpochMs = const Value.absent(),
                Value<int> createdAtEpochMs = const Value.absent(),
                Value<int> updatedAtEpochMs = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ChantCacheEntriesCompanion(
                id: id,
                contentId: contentId,
                assetType: assetType,
                storagePath: storagePath,
                localFilePath: localFilePath,
                cachedVersion: cachedVersion,
                remoteUpdatedAtEpochMs: remoteUpdatedAtEpochMs,
                remoteHash: remoteHash,
                remoteBytes: remoteBytes,
                isValid: isValid,
                downloadState: downloadState,
                failureCount: failureCount,
                lastError: lastError,
                lastValidatedAtEpochMs: lastValidatedAtEpochMs,
                createdAtEpochMs: createdAtEpochMs,
                updatedAtEpochMs: updatedAtEpochMs,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String contentId,
                required String assetType,
                required String storagePath,
                required String localFilePath,
                required int cachedVersion,
                required int remoteUpdatedAtEpochMs,
                Value<String?> remoteHash = const Value.absent(),
                Value<int?> remoteBytes = const Value.absent(),
                Value<bool> isValid = const Value.absent(),
                Value<String> downloadState = const Value.absent(),
                Value<int> failureCount = const Value.absent(),
                Value<String?> lastError = const Value.absent(),
                Value<int?> lastValidatedAtEpochMs = const Value.absent(),
                required int createdAtEpochMs,
                required int updatedAtEpochMs,
                Value<int> rowid = const Value.absent(),
              }) => ChantCacheEntriesCompanion.insert(
                id: id,
                contentId: contentId,
                assetType: assetType,
                storagePath: storagePath,
                localFilePath: localFilePath,
                cachedVersion: cachedVersion,
                remoteUpdatedAtEpochMs: remoteUpdatedAtEpochMs,
                remoteHash: remoteHash,
                remoteBytes: remoteBytes,
                isValid: isValid,
                downloadState: downloadState,
                failureCount: failureCount,
                lastError: lastError,
                lastValidatedAtEpochMs: lastValidatedAtEpochMs,
                createdAtEpochMs: createdAtEpochMs,
                updatedAtEpochMs: updatedAtEpochMs,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ChantCacheEntriesTable, ChantCacheEntryRow>(
                    table,
                  ),
                  BaseReferences<
                    _$ChantCacheDatabase,
                    $ChantCacheEntriesTable,
                    ChantCacheEntryRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ChantCacheEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$ChantCacheDatabase,
      $ChantCacheEntriesTable,
      ChantCacheEntryRow,
      $$ChantCacheEntriesTableFilterComposer,
      $$ChantCacheEntriesTableOrderingComposer,
      $$ChantCacheEntriesTableAnnotationComposer,
      $$ChantCacheEntriesTableCreateCompanionBuilder,
      $$ChantCacheEntriesTableUpdateCompanionBuilder,
      (
        ChantCacheEntryRow,
        BaseReferences<
          _$ChantCacheDatabase,
          $ChantCacheEntriesTable,
          ChantCacheEntryRow
        >,
      ),
      ChantCacheEntryRow,
      PrefetchHooks Function()
    >;

class $ChantCacheDatabaseManager {
  final _$ChantCacheDatabase _db;
  $ChantCacheDatabaseManager(this._db);
  $$ChantCacheEntriesTableTableManager get chantCacheEntries =>
      $$ChantCacheEntriesTableTableManager(_db, _db.chantCacheEntries);
}
