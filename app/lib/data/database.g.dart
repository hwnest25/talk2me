// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $LearnerProfilesTable extends LearnerProfiles
    with TableInfo<$LearnerProfilesTable, LearnerProfile> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LearnerProfilesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _targetLanguageMeta = const VerificationMeta(
    'targetLanguage',
  );
  @override
  late final GeneratedColumn<String> targetLanguage = GeneratedColumn<String>(
    'target_language',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _levelMeta = const VerificationMeta('level');
  @override
  late final GeneratedColumn<String> level = GeneratedColumn<String>(
    'level',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _privacyNoticeAcknowledgedAtMeta =
      const VerificationMeta('privacyNoticeAcknowledgedAt');
  @override
  late final GeneratedColumn<DateTime> privacyNoticeAcknowledgedAt =
      GeneratedColumn<DateTime>(
        'privacy_notice_acknowledged_at',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _setupCompletedAtMeta = const VerificationMeta(
    'setupCompletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> setupCompletedAt =
      GeneratedColumn<DateTime>(
        'setup_completed_at',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    targetLanguage,
    level,
    privacyNoticeAcknowledgedAt,
    setupCompletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'learner_profiles';
  @override
  VerificationContext validateIntegrity(
    Insertable<LearnerProfile> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('target_language')) {
      context.handle(
        _targetLanguageMeta,
        targetLanguage.isAcceptableOrUnknown(
          data['target_language']!,
          _targetLanguageMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_targetLanguageMeta);
    }
    if (data.containsKey('level')) {
      context.handle(
        _levelMeta,
        level.isAcceptableOrUnknown(data['level']!, _levelMeta),
      );
    }
    if (data.containsKey('privacy_notice_acknowledged_at')) {
      context.handle(
        _privacyNoticeAcknowledgedAtMeta,
        privacyNoticeAcknowledgedAt.isAcceptableOrUnknown(
          data['privacy_notice_acknowledged_at']!,
          _privacyNoticeAcknowledgedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_privacyNoticeAcknowledgedAtMeta);
    }
    if (data.containsKey('setup_completed_at')) {
      context.handle(
        _setupCompletedAtMeta,
        setupCompletedAt.isAcceptableOrUnknown(
          data['setup_completed_at']!,
          _setupCompletedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_setupCompletedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LearnerProfile map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LearnerProfile(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      targetLanguage:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}target_language'],
          )!,
      level: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}level'],
      ),
      privacyNoticeAcknowledgedAt:
          attachedDatabase.typeMapping.read(
            DriftSqlType.dateTime,
            data['${effectivePrefix}privacy_notice_acknowledged_at'],
          )!,
      setupCompletedAt:
          attachedDatabase.typeMapping.read(
            DriftSqlType.dateTime,
            data['${effectivePrefix}setup_completed_at'],
          )!,
    );
  }

  @override
  $LearnerProfilesTable createAlias(String alias) {
    return $LearnerProfilesTable(attachedDatabase, alias);
  }
}

class LearnerProfile extends DataClass implements Insertable<LearnerProfile> {
  final int id;
  final String targetLanguage;
  final String? level;
  final DateTime privacyNoticeAcknowledgedAt;
  final DateTime setupCompletedAt;
  const LearnerProfile({
    required this.id,
    required this.targetLanguage,
    this.level,
    required this.privacyNoticeAcknowledgedAt,
    required this.setupCompletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['target_language'] = Variable<String>(targetLanguage);
    if (!nullToAbsent || level != null) {
      map['level'] = Variable<String>(level);
    }
    map['privacy_notice_acknowledged_at'] = Variable<DateTime>(
      privacyNoticeAcknowledgedAt,
    );
    map['setup_completed_at'] = Variable<DateTime>(setupCompletedAt);
    return map;
  }

  LearnerProfilesCompanion toCompanion(bool nullToAbsent) {
    return LearnerProfilesCompanion(
      id: Value(id),
      targetLanguage: Value(targetLanguage),
      level:
          level == null && nullToAbsent ? const Value.absent() : Value(level),
      privacyNoticeAcknowledgedAt: Value(privacyNoticeAcknowledgedAt),
      setupCompletedAt: Value(setupCompletedAt),
    );
  }

  factory LearnerProfile.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LearnerProfile(
      id: serializer.fromJson<int>(json['id']),
      targetLanguage: serializer.fromJson<String>(json['targetLanguage']),
      level: serializer.fromJson<String?>(json['level']),
      privacyNoticeAcknowledgedAt: serializer.fromJson<DateTime>(
        json['privacyNoticeAcknowledgedAt'],
      ),
      setupCompletedAt: serializer.fromJson<DateTime>(json['setupCompletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'targetLanguage': serializer.toJson<String>(targetLanguage),
      'level': serializer.toJson<String?>(level),
      'privacyNoticeAcknowledgedAt': serializer.toJson<DateTime>(
        privacyNoticeAcknowledgedAt,
      ),
      'setupCompletedAt': serializer.toJson<DateTime>(setupCompletedAt),
    };
  }

  LearnerProfile copyWith({
    int? id,
    String? targetLanguage,
    Value<String?> level = const Value.absent(),
    DateTime? privacyNoticeAcknowledgedAt,
    DateTime? setupCompletedAt,
  }) => LearnerProfile(
    id: id ?? this.id,
    targetLanguage: targetLanguage ?? this.targetLanguage,
    level: level.present ? level.value : this.level,
    privacyNoticeAcknowledgedAt:
        privacyNoticeAcknowledgedAt ?? this.privacyNoticeAcknowledgedAt,
    setupCompletedAt: setupCompletedAt ?? this.setupCompletedAt,
  );
  LearnerProfile copyWithCompanion(LearnerProfilesCompanion data) {
    return LearnerProfile(
      id: data.id.present ? data.id.value : this.id,
      targetLanguage:
          data.targetLanguage.present
              ? data.targetLanguage.value
              : this.targetLanguage,
      level: data.level.present ? data.level.value : this.level,
      privacyNoticeAcknowledgedAt:
          data.privacyNoticeAcknowledgedAt.present
              ? data.privacyNoticeAcknowledgedAt.value
              : this.privacyNoticeAcknowledgedAt,
      setupCompletedAt:
          data.setupCompletedAt.present
              ? data.setupCompletedAt.value
              : this.setupCompletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LearnerProfile(')
          ..write('id: $id, ')
          ..write('targetLanguage: $targetLanguage, ')
          ..write('level: $level, ')
          ..write('privacyNoticeAcknowledgedAt: $privacyNoticeAcknowledgedAt, ')
          ..write('setupCompletedAt: $setupCompletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    targetLanguage,
    level,
    privacyNoticeAcknowledgedAt,
    setupCompletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LearnerProfile &&
          other.id == this.id &&
          other.targetLanguage == this.targetLanguage &&
          other.level == this.level &&
          other.privacyNoticeAcknowledgedAt ==
              this.privacyNoticeAcknowledgedAt &&
          other.setupCompletedAt == this.setupCompletedAt);
}

class LearnerProfilesCompanion extends UpdateCompanion<LearnerProfile> {
  final Value<int> id;
  final Value<String> targetLanguage;
  final Value<String?> level;
  final Value<DateTime> privacyNoticeAcknowledgedAt;
  final Value<DateTime> setupCompletedAt;
  const LearnerProfilesCompanion({
    this.id = const Value.absent(),
    this.targetLanguage = const Value.absent(),
    this.level = const Value.absent(),
    this.privacyNoticeAcknowledgedAt = const Value.absent(),
    this.setupCompletedAt = const Value.absent(),
  });
  LearnerProfilesCompanion.insert({
    this.id = const Value.absent(),
    required String targetLanguage,
    this.level = const Value.absent(),
    required DateTime privacyNoticeAcknowledgedAt,
    required DateTime setupCompletedAt,
  }) : targetLanguage = Value(targetLanguage),
       privacyNoticeAcknowledgedAt = Value(privacyNoticeAcknowledgedAt),
       setupCompletedAt = Value(setupCompletedAt);
  static Insertable<LearnerProfile> custom({
    Expression<int>? id,
    Expression<String>? targetLanguage,
    Expression<String>? level,
    Expression<DateTime>? privacyNoticeAcknowledgedAt,
    Expression<DateTime>? setupCompletedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (targetLanguage != null) 'target_language': targetLanguage,
      if (level != null) 'level': level,
      if (privacyNoticeAcknowledgedAt != null)
        'privacy_notice_acknowledged_at': privacyNoticeAcknowledgedAt,
      if (setupCompletedAt != null) 'setup_completed_at': setupCompletedAt,
    });
  }

  LearnerProfilesCompanion copyWith({
    Value<int>? id,
    Value<String>? targetLanguage,
    Value<String?>? level,
    Value<DateTime>? privacyNoticeAcknowledgedAt,
    Value<DateTime>? setupCompletedAt,
  }) {
    return LearnerProfilesCompanion(
      id: id ?? this.id,
      targetLanguage: targetLanguage ?? this.targetLanguage,
      level: level ?? this.level,
      privacyNoticeAcknowledgedAt:
          privacyNoticeAcknowledgedAt ?? this.privacyNoticeAcknowledgedAt,
      setupCompletedAt: setupCompletedAt ?? this.setupCompletedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (targetLanguage.present) {
      map['target_language'] = Variable<String>(targetLanguage.value);
    }
    if (level.present) {
      map['level'] = Variable<String>(level.value);
    }
    if (privacyNoticeAcknowledgedAt.present) {
      map['privacy_notice_acknowledged_at'] = Variable<DateTime>(
        privacyNoticeAcknowledgedAt.value,
      );
    }
    if (setupCompletedAt.present) {
      map['setup_completed_at'] = Variable<DateTime>(setupCompletedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LearnerProfilesCompanion(')
          ..write('id: $id, ')
          ..write('targetLanguage: $targetLanguage, ')
          ..write('level: $level, ')
          ..write('privacyNoticeAcknowledgedAt: $privacyNoticeAcknowledgedAt, ')
          ..write('setupCompletedAt: $setupCompletedAt')
          ..write(')'))
        .toString();
  }
}

class $JournalEntriesTable extends JournalEntries
    with TableInfo<$JournalEntriesTable, JournalEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $JournalEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _profileIdMeta = const VerificationMeta(
    'profileId',
  );
  @override
  late final GeneratedColumn<int> profileId = GeneratedColumn<int>(
    'profile_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES learner_profiles (id)',
    ),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _durationSecondsMeta = const VerificationMeta(
    'durationSeconds',
  );
  @override
  late final GeneratedColumn<int> durationSeconds = GeneratedColumn<int>(
    'duration_seconds',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _targetLanguageMeta = const VerificationMeta(
    'targetLanguage',
  );
  @override
  late final GeneratedColumn<String> targetLanguage = GeneratedColumn<String>(
    'target_language',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _audioFileMeta = const VerificationMeta(
    'audioFile',
  );
  @override
  late final GeneratedColumn<String> audioFile = GeneratedColumn<String>(
    'audio_file',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _transcriptMeta = const VerificationMeta(
    'transcript',
  );
  @override
  late final GeneratedColumn<String> transcript = GeneratedColumn<String>(
    'transcript',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _transcriptionStatusMeta =
      const VerificationMeta('transcriptionStatus');
  @override
  late final GeneratedColumn<String> transcriptionStatus =
      GeneratedColumn<String>(
        'transcription_status',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    profileId,
    createdAt,
    durationSeconds,
    targetLanguage,
    audioFile,
    transcript,
    transcriptionStatus,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'journal_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<JournalEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('profile_id')) {
      context.handle(
        _profileIdMeta,
        profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta),
      );
    } else if (isInserting) {
      context.missing(_profileIdMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('duration_seconds')) {
      context.handle(
        _durationSecondsMeta,
        durationSeconds.isAcceptableOrUnknown(
          data['duration_seconds']!,
          _durationSecondsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_durationSecondsMeta);
    }
    if (data.containsKey('target_language')) {
      context.handle(
        _targetLanguageMeta,
        targetLanguage.isAcceptableOrUnknown(
          data['target_language']!,
          _targetLanguageMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_targetLanguageMeta);
    }
    if (data.containsKey('audio_file')) {
      context.handle(
        _audioFileMeta,
        audioFile.isAcceptableOrUnknown(data['audio_file']!, _audioFileMeta),
      );
    } else if (isInserting) {
      context.missing(_audioFileMeta);
    }
    if (data.containsKey('transcript')) {
      context.handle(
        _transcriptMeta,
        transcript.isAcceptableOrUnknown(data['transcript']!, _transcriptMeta),
      );
    }
    if (data.containsKey('transcription_status')) {
      context.handle(
        _transcriptionStatusMeta,
        transcriptionStatus.isAcceptableOrUnknown(
          data['transcription_status']!,
          _transcriptionStatusMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_transcriptionStatusMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  JournalEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return JournalEntry(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      profileId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}profile_id'],
          )!,
      createdAt:
          attachedDatabase.typeMapping.read(
            DriftSqlType.dateTime,
            data['${effectivePrefix}created_at'],
          )!,
      durationSeconds:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}duration_seconds'],
          )!,
      targetLanguage:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}target_language'],
          )!,
      audioFile:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}audio_file'],
          )!,
      transcript: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}transcript'],
      ),
      transcriptionStatus:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}transcription_status'],
          )!,
    );
  }

  @override
  $JournalEntriesTable createAlias(String alias) {
    return $JournalEntriesTable(attachedDatabase, alias);
  }
}

class JournalEntry extends DataClass implements Insertable<JournalEntry> {
  final int id;
  final int profileId;
  final DateTime createdAt;
  final int durationSeconds;
  final String targetLanguage;
  final String audioFile;
  final String? transcript;
  final String transcriptionStatus;
  const JournalEntry({
    required this.id,
    required this.profileId,
    required this.createdAt,
    required this.durationSeconds,
    required this.targetLanguage,
    required this.audioFile,
    this.transcript,
    required this.transcriptionStatus,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['profile_id'] = Variable<int>(profileId);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['duration_seconds'] = Variable<int>(durationSeconds);
    map['target_language'] = Variable<String>(targetLanguage);
    map['audio_file'] = Variable<String>(audioFile);
    if (!nullToAbsent || transcript != null) {
      map['transcript'] = Variable<String>(transcript);
    }
    map['transcription_status'] = Variable<String>(transcriptionStatus);
    return map;
  }

  JournalEntriesCompanion toCompanion(bool nullToAbsent) {
    return JournalEntriesCompanion(
      id: Value(id),
      profileId: Value(profileId),
      createdAt: Value(createdAt),
      durationSeconds: Value(durationSeconds),
      targetLanguage: Value(targetLanguage),
      audioFile: Value(audioFile),
      transcript:
          transcript == null && nullToAbsent
              ? const Value.absent()
              : Value(transcript),
      transcriptionStatus: Value(transcriptionStatus),
    );
  }

  factory JournalEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return JournalEntry(
      id: serializer.fromJson<int>(json['id']),
      profileId: serializer.fromJson<int>(json['profileId']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      durationSeconds: serializer.fromJson<int>(json['durationSeconds']),
      targetLanguage: serializer.fromJson<String>(json['targetLanguage']),
      audioFile: serializer.fromJson<String>(json['audioFile']),
      transcript: serializer.fromJson<String?>(json['transcript']),
      transcriptionStatus: serializer.fromJson<String>(
        json['transcriptionStatus'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'profileId': serializer.toJson<int>(profileId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'durationSeconds': serializer.toJson<int>(durationSeconds),
      'targetLanguage': serializer.toJson<String>(targetLanguage),
      'audioFile': serializer.toJson<String>(audioFile),
      'transcript': serializer.toJson<String?>(transcript),
      'transcriptionStatus': serializer.toJson<String>(transcriptionStatus),
    };
  }

  JournalEntry copyWith({
    int? id,
    int? profileId,
    DateTime? createdAt,
    int? durationSeconds,
    String? targetLanguage,
    String? audioFile,
    Value<String?> transcript = const Value.absent(),
    String? transcriptionStatus,
  }) => JournalEntry(
    id: id ?? this.id,
    profileId: profileId ?? this.profileId,
    createdAt: createdAt ?? this.createdAt,
    durationSeconds: durationSeconds ?? this.durationSeconds,
    targetLanguage: targetLanguage ?? this.targetLanguage,
    audioFile: audioFile ?? this.audioFile,
    transcript: transcript.present ? transcript.value : this.transcript,
    transcriptionStatus: transcriptionStatus ?? this.transcriptionStatus,
  );
  JournalEntry copyWithCompanion(JournalEntriesCompanion data) {
    return JournalEntry(
      id: data.id.present ? data.id.value : this.id,
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      durationSeconds:
          data.durationSeconds.present
              ? data.durationSeconds.value
              : this.durationSeconds,
      targetLanguage:
          data.targetLanguage.present
              ? data.targetLanguage.value
              : this.targetLanguage,
      audioFile: data.audioFile.present ? data.audioFile.value : this.audioFile,
      transcript:
          data.transcript.present ? data.transcript.value : this.transcript,
      transcriptionStatus:
          data.transcriptionStatus.present
              ? data.transcriptionStatus.value
              : this.transcriptionStatus,
    );
  }

  @override
  String toString() {
    return (StringBuffer('JournalEntry(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('createdAt: $createdAt, ')
          ..write('durationSeconds: $durationSeconds, ')
          ..write('targetLanguage: $targetLanguage, ')
          ..write('audioFile: $audioFile, ')
          ..write('transcript: $transcript, ')
          ..write('transcriptionStatus: $transcriptionStatus')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    profileId,
    createdAt,
    durationSeconds,
    targetLanguage,
    audioFile,
    transcript,
    transcriptionStatus,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is JournalEntry &&
          other.id == this.id &&
          other.profileId == this.profileId &&
          other.createdAt == this.createdAt &&
          other.durationSeconds == this.durationSeconds &&
          other.targetLanguage == this.targetLanguage &&
          other.audioFile == this.audioFile &&
          other.transcript == this.transcript &&
          other.transcriptionStatus == this.transcriptionStatus);
}

class JournalEntriesCompanion extends UpdateCompanion<JournalEntry> {
  final Value<int> id;
  final Value<int> profileId;
  final Value<DateTime> createdAt;
  final Value<int> durationSeconds;
  final Value<String> targetLanguage;
  final Value<String> audioFile;
  final Value<String?> transcript;
  final Value<String> transcriptionStatus;
  const JournalEntriesCompanion({
    this.id = const Value.absent(),
    this.profileId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.durationSeconds = const Value.absent(),
    this.targetLanguage = const Value.absent(),
    this.audioFile = const Value.absent(),
    this.transcript = const Value.absent(),
    this.transcriptionStatus = const Value.absent(),
  });
  JournalEntriesCompanion.insert({
    this.id = const Value.absent(),
    required int profileId,
    required DateTime createdAt,
    required int durationSeconds,
    required String targetLanguage,
    required String audioFile,
    this.transcript = const Value.absent(),
    required String transcriptionStatus,
  }) : profileId = Value(profileId),
       createdAt = Value(createdAt),
       durationSeconds = Value(durationSeconds),
       targetLanguage = Value(targetLanguage),
       audioFile = Value(audioFile),
       transcriptionStatus = Value(transcriptionStatus);
  static Insertable<JournalEntry> custom({
    Expression<int>? id,
    Expression<int>? profileId,
    Expression<DateTime>? createdAt,
    Expression<int>? durationSeconds,
    Expression<String>? targetLanguage,
    Expression<String>? audioFile,
    Expression<String>? transcript,
    Expression<String>? transcriptionStatus,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (profileId != null) 'profile_id': profileId,
      if (createdAt != null) 'created_at': createdAt,
      if (durationSeconds != null) 'duration_seconds': durationSeconds,
      if (targetLanguage != null) 'target_language': targetLanguage,
      if (audioFile != null) 'audio_file': audioFile,
      if (transcript != null) 'transcript': transcript,
      if (transcriptionStatus != null)
        'transcription_status': transcriptionStatus,
    });
  }

  JournalEntriesCompanion copyWith({
    Value<int>? id,
    Value<int>? profileId,
    Value<DateTime>? createdAt,
    Value<int>? durationSeconds,
    Value<String>? targetLanguage,
    Value<String>? audioFile,
    Value<String?>? transcript,
    Value<String>? transcriptionStatus,
  }) {
    return JournalEntriesCompanion(
      id: id ?? this.id,
      profileId: profileId ?? this.profileId,
      createdAt: createdAt ?? this.createdAt,
      durationSeconds: durationSeconds ?? this.durationSeconds,
      targetLanguage: targetLanguage ?? this.targetLanguage,
      audioFile: audioFile ?? this.audioFile,
      transcript: transcript ?? this.transcript,
      transcriptionStatus: transcriptionStatus ?? this.transcriptionStatus,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (profileId.present) {
      map['profile_id'] = Variable<int>(profileId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (durationSeconds.present) {
      map['duration_seconds'] = Variable<int>(durationSeconds.value);
    }
    if (targetLanguage.present) {
      map['target_language'] = Variable<String>(targetLanguage.value);
    }
    if (audioFile.present) {
      map['audio_file'] = Variable<String>(audioFile.value);
    }
    if (transcript.present) {
      map['transcript'] = Variable<String>(transcript.value);
    }
    if (transcriptionStatus.present) {
      map['transcription_status'] = Variable<String>(transcriptionStatus.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('JournalEntriesCompanion(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('createdAt: $createdAt, ')
          ..write('durationSeconds: $durationSeconds, ')
          ..write('targetLanguage: $targetLanguage, ')
          ..write('audioFile: $audioFile, ')
          ..write('transcript: $transcript, ')
          ..write('transcriptionStatus: $transcriptionStatus')
          ..write(')'))
        .toString();
  }
}

class $FeedbackResultsTable extends FeedbackResults
    with TableInfo<$FeedbackResultsTable, FeedbackResult> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FeedbackResultsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _entryIdMeta = const VerificationMeta(
    'entryId',
  );
  @override
  late final GeneratedColumn<int> entryId = GeneratedColumn<int>(
    'entry_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'UNIQUE REFERENCES journal_entries (id)',
    ),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, entryId, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'feedback_results';
  @override
  VerificationContext validateIntegrity(
    Insertable<FeedbackResult> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('entry_id')) {
      context.handle(
        _entryIdMeta,
        entryId.isAcceptableOrUnknown(data['entry_id']!, _entryIdMeta),
      );
    } else if (isInserting) {
      context.missing(_entryIdMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FeedbackResult map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FeedbackResult(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      entryId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}entry_id'],
          )!,
      createdAt:
          attachedDatabase.typeMapping.read(
            DriftSqlType.dateTime,
            data['${effectivePrefix}created_at'],
          )!,
    );
  }

  @override
  $FeedbackResultsTable createAlias(String alias) {
    return $FeedbackResultsTable(attachedDatabase, alias);
  }
}

class FeedbackResult extends DataClass implements Insertable<FeedbackResult> {
  final int id;
  final int entryId;
  final DateTime createdAt;
  const FeedbackResult({
    required this.id,
    required this.entryId,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['entry_id'] = Variable<int>(entryId);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  FeedbackResultsCompanion toCompanion(bool nullToAbsent) {
    return FeedbackResultsCompanion(
      id: Value(id),
      entryId: Value(entryId),
      createdAt: Value(createdAt),
    );
  }

  factory FeedbackResult.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FeedbackResult(
      id: serializer.fromJson<int>(json['id']),
      entryId: serializer.fromJson<int>(json['entryId']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'entryId': serializer.toJson<int>(entryId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  FeedbackResult copyWith({int? id, int? entryId, DateTime? createdAt}) =>
      FeedbackResult(
        id: id ?? this.id,
        entryId: entryId ?? this.entryId,
        createdAt: createdAt ?? this.createdAt,
      );
  FeedbackResult copyWithCompanion(FeedbackResultsCompanion data) {
    return FeedbackResult(
      id: data.id.present ? data.id.value : this.id,
      entryId: data.entryId.present ? data.entryId.value : this.entryId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FeedbackResult(')
          ..write('id: $id, ')
          ..write('entryId: $entryId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, entryId, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FeedbackResult &&
          other.id == this.id &&
          other.entryId == this.entryId &&
          other.createdAt == this.createdAt);
}

class FeedbackResultsCompanion extends UpdateCompanion<FeedbackResult> {
  final Value<int> id;
  final Value<int> entryId;
  final Value<DateTime> createdAt;
  const FeedbackResultsCompanion({
    this.id = const Value.absent(),
    this.entryId = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  FeedbackResultsCompanion.insert({
    this.id = const Value.absent(),
    required int entryId,
    required DateTime createdAt,
  }) : entryId = Value(entryId),
       createdAt = Value(createdAt);
  static Insertable<FeedbackResult> custom({
    Expression<int>? id,
    Expression<int>? entryId,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (entryId != null) 'entry_id': entryId,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  FeedbackResultsCompanion copyWith({
    Value<int>? id,
    Value<int>? entryId,
    Value<DateTime>? createdAt,
  }) {
    return FeedbackResultsCompanion(
      id: id ?? this.id,
      entryId: entryId ?? this.entryId,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (entryId.present) {
      map['entry_id'] = Variable<int>(entryId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FeedbackResultsCompanion(')
          ..write('id: $id, ')
          ..write('entryId: $entryId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $SuggestionsTable extends Suggestions
    with TableInfo<$SuggestionsTable, Suggestion> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SuggestionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _feedbackIdMeta = const VerificationMeta(
    'feedbackId',
  );
  @override
  late final GeneratedColumn<int> feedbackId = GeneratedColumn<int>(
    'feedback_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES feedback_results (id)',
    ),
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _originalTextMeta = const VerificationMeta(
    'originalText',
  );
  @override
  late final GeneratedColumn<String> originalText = GeneratedColumn<String>(
    'original_text',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _suggestedTextMeta = const VerificationMeta(
    'suggestedText',
  );
  @override
  late final GeneratedColumn<String> suggestedText = GeneratedColumn<String>(
    'suggested_text',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _explanationMeta = const VerificationMeta(
    'explanation',
  );
  @override
  late final GeneratedColumn<String> explanation = GeneratedColumn<String>(
    'explanation',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _patternMeta = const VerificationMeta(
    'pattern',
  );
  @override
  late final GeneratedColumn<String> pattern = GeneratedColumn<String>(
    'pattern',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _positionMeta = const VerificationMeta(
    'position',
  );
  @override
  late final GeneratedColumn<int> position = GeneratedColumn<int>(
    'position',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    feedbackId,
    category,
    originalText,
    suggestedText,
    explanation,
    pattern,
    position,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'suggestions';
  @override
  VerificationContext validateIntegrity(
    Insertable<Suggestion> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('feedback_id')) {
      context.handle(
        _feedbackIdMeta,
        feedbackId.isAcceptableOrUnknown(data['feedback_id']!, _feedbackIdMeta),
      );
    } else if (isInserting) {
      context.missing(_feedbackIdMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('original_text')) {
      context.handle(
        _originalTextMeta,
        originalText.isAcceptableOrUnknown(
          data['original_text']!,
          _originalTextMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_originalTextMeta);
    }
    if (data.containsKey('suggested_text')) {
      context.handle(
        _suggestedTextMeta,
        suggestedText.isAcceptableOrUnknown(
          data['suggested_text']!,
          _suggestedTextMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_suggestedTextMeta);
    }
    if (data.containsKey('explanation')) {
      context.handle(
        _explanationMeta,
        explanation.isAcceptableOrUnknown(
          data['explanation']!,
          _explanationMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_explanationMeta);
    }
    if (data.containsKey('pattern')) {
      context.handle(
        _patternMeta,
        pattern.isAcceptableOrUnknown(data['pattern']!, _patternMeta),
      );
    } else if (isInserting) {
      context.missing(_patternMeta);
    }
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    } else if (isInserting) {
      context.missing(_positionMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Suggestion map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Suggestion(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      feedbackId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}feedback_id'],
          )!,
      category:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}category'],
          )!,
      originalText:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}original_text'],
          )!,
      suggestedText:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}suggested_text'],
          )!,
      explanation:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}explanation'],
          )!,
      pattern:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}pattern'],
          )!,
      position:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}position'],
          )!,
    );
  }

  @override
  $SuggestionsTable createAlias(String alias) {
    return $SuggestionsTable(attachedDatabase, alias);
  }
}

class Suggestion extends DataClass implements Insertable<Suggestion> {
  final int id;
  final int feedbackId;
  final String category;
  final String originalText;
  final String suggestedText;
  final String explanation;
  final String pattern;
  final int position;
  const Suggestion({
    required this.id,
    required this.feedbackId,
    required this.category,
    required this.originalText,
    required this.suggestedText,
    required this.explanation,
    required this.pattern,
    required this.position,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['feedback_id'] = Variable<int>(feedbackId);
    map['category'] = Variable<String>(category);
    map['original_text'] = Variable<String>(originalText);
    map['suggested_text'] = Variable<String>(suggestedText);
    map['explanation'] = Variable<String>(explanation);
    map['pattern'] = Variable<String>(pattern);
    map['position'] = Variable<int>(position);
    return map;
  }

  SuggestionsCompanion toCompanion(bool nullToAbsent) {
    return SuggestionsCompanion(
      id: Value(id),
      feedbackId: Value(feedbackId),
      category: Value(category),
      originalText: Value(originalText),
      suggestedText: Value(suggestedText),
      explanation: Value(explanation),
      pattern: Value(pattern),
      position: Value(position),
    );
  }

  factory Suggestion.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Suggestion(
      id: serializer.fromJson<int>(json['id']),
      feedbackId: serializer.fromJson<int>(json['feedbackId']),
      category: serializer.fromJson<String>(json['category']),
      originalText: serializer.fromJson<String>(json['originalText']),
      suggestedText: serializer.fromJson<String>(json['suggestedText']),
      explanation: serializer.fromJson<String>(json['explanation']),
      pattern: serializer.fromJson<String>(json['pattern']),
      position: serializer.fromJson<int>(json['position']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'feedbackId': serializer.toJson<int>(feedbackId),
      'category': serializer.toJson<String>(category),
      'originalText': serializer.toJson<String>(originalText),
      'suggestedText': serializer.toJson<String>(suggestedText),
      'explanation': serializer.toJson<String>(explanation),
      'pattern': serializer.toJson<String>(pattern),
      'position': serializer.toJson<int>(position),
    };
  }

  Suggestion copyWith({
    int? id,
    int? feedbackId,
    String? category,
    String? originalText,
    String? suggestedText,
    String? explanation,
    String? pattern,
    int? position,
  }) => Suggestion(
    id: id ?? this.id,
    feedbackId: feedbackId ?? this.feedbackId,
    category: category ?? this.category,
    originalText: originalText ?? this.originalText,
    suggestedText: suggestedText ?? this.suggestedText,
    explanation: explanation ?? this.explanation,
    pattern: pattern ?? this.pattern,
    position: position ?? this.position,
  );
  Suggestion copyWithCompanion(SuggestionsCompanion data) {
    return Suggestion(
      id: data.id.present ? data.id.value : this.id,
      feedbackId:
          data.feedbackId.present ? data.feedbackId.value : this.feedbackId,
      category: data.category.present ? data.category.value : this.category,
      originalText:
          data.originalText.present
              ? data.originalText.value
              : this.originalText,
      suggestedText:
          data.suggestedText.present
              ? data.suggestedText.value
              : this.suggestedText,
      explanation:
          data.explanation.present ? data.explanation.value : this.explanation,
      pattern: data.pattern.present ? data.pattern.value : this.pattern,
      position: data.position.present ? data.position.value : this.position,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Suggestion(')
          ..write('id: $id, ')
          ..write('feedbackId: $feedbackId, ')
          ..write('category: $category, ')
          ..write('originalText: $originalText, ')
          ..write('suggestedText: $suggestedText, ')
          ..write('explanation: $explanation, ')
          ..write('pattern: $pattern, ')
          ..write('position: $position')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    feedbackId,
    category,
    originalText,
    suggestedText,
    explanation,
    pattern,
    position,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Suggestion &&
          other.id == this.id &&
          other.feedbackId == this.feedbackId &&
          other.category == this.category &&
          other.originalText == this.originalText &&
          other.suggestedText == this.suggestedText &&
          other.explanation == this.explanation &&
          other.pattern == this.pattern &&
          other.position == this.position);
}

class SuggestionsCompanion extends UpdateCompanion<Suggestion> {
  final Value<int> id;
  final Value<int> feedbackId;
  final Value<String> category;
  final Value<String> originalText;
  final Value<String> suggestedText;
  final Value<String> explanation;
  final Value<String> pattern;
  final Value<int> position;
  const SuggestionsCompanion({
    this.id = const Value.absent(),
    this.feedbackId = const Value.absent(),
    this.category = const Value.absent(),
    this.originalText = const Value.absent(),
    this.suggestedText = const Value.absent(),
    this.explanation = const Value.absent(),
    this.pattern = const Value.absent(),
    this.position = const Value.absent(),
  });
  SuggestionsCompanion.insert({
    this.id = const Value.absent(),
    required int feedbackId,
    required String category,
    required String originalText,
    required String suggestedText,
    required String explanation,
    required String pattern,
    required int position,
  }) : feedbackId = Value(feedbackId),
       category = Value(category),
       originalText = Value(originalText),
       suggestedText = Value(suggestedText),
       explanation = Value(explanation),
       pattern = Value(pattern),
       position = Value(position);
  static Insertable<Suggestion> custom({
    Expression<int>? id,
    Expression<int>? feedbackId,
    Expression<String>? category,
    Expression<String>? originalText,
    Expression<String>? suggestedText,
    Expression<String>? explanation,
    Expression<String>? pattern,
    Expression<int>? position,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (feedbackId != null) 'feedback_id': feedbackId,
      if (category != null) 'category': category,
      if (originalText != null) 'original_text': originalText,
      if (suggestedText != null) 'suggested_text': suggestedText,
      if (explanation != null) 'explanation': explanation,
      if (pattern != null) 'pattern': pattern,
      if (position != null) 'position': position,
    });
  }

  SuggestionsCompanion copyWith({
    Value<int>? id,
    Value<int>? feedbackId,
    Value<String>? category,
    Value<String>? originalText,
    Value<String>? suggestedText,
    Value<String>? explanation,
    Value<String>? pattern,
    Value<int>? position,
  }) {
    return SuggestionsCompanion(
      id: id ?? this.id,
      feedbackId: feedbackId ?? this.feedbackId,
      category: category ?? this.category,
      originalText: originalText ?? this.originalText,
      suggestedText: suggestedText ?? this.suggestedText,
      explanation: explanation ?? this.explanation,
      pattern: pattern ?? this.pattern,
      position: position ?? this.position,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (feedbackId.present) {
      map['feedback_id'] = Variable<int>(feedbackId.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (originalText.present) {
      map['original_text'] = Variable<String>(originalText.value);
    }
    if (suggestedText.present) {
      map['suggested_text'] = Variable<String>(suggestedText.value);
    }
    if (explanation.present) {
      map['explanation'] = Variable<String>(explanation.value);
    }
    if (pattern.present) {
      map['pattern'] = Variable<String>(pattern.value);
    }
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SuggestionsCompanion(')
          ..write('id: $id, ')
          ..write('feedbackId: $feedbackId, ')
          ..write('category: $category, ')
          ..write('originalText: $originalText, ')
          ..write('suggestedText: $suggestedText, ')
          ..write('explanation: $explanation, ')
          ..write('pattern: $pattern, ')
          ..write('position: $position')
          ..write(')'))
        .toString();
  }
}

class $LearningPatternsTable extends LearningPatterns
    with TableInfo<$LearningPatternsTable, LearningPattern> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LearningPatternsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _profileIdMeta = const VerificationMeta(
    'profileId',
  );
  @override
  late final GeneratedColumn<int> profileId = GeneratedColumn<int>(
    'profile_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES learner_profiles (id)',
    ),
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _patternMeta = const VerificationMeta(
    'pattern',
  );
  @override
  late final GeneratedColumn<String> pattern = GeneratedColumn<String>(
    'pattern',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _occurrencesMeta = const VerificationMeta(
    'occurrences',
  );
  @override
  late final GeneratedColumn<int> occurrences = GeneratedColumn<int>(
    'occurrences',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastSeenAtMeta = const VerificationMeta(
    'lastSeenAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastSeenAt = GeneratedColumn<DateTime>(
    'last_seen_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    profileId,
    category,
    pattern,
    occurrences,
    lastSeenAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'learning_patterns';
  @override
  VerificationContext validateIntegrity(
    Insertable<LearningPattern> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('profile_id')) {
      context.handle(
        _profileIdMeta,
        profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta),
      );
    } else if (isInserting) {
      context.missing(_profileIdMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('pattern')) {
      context.handle(
        _patternMeta,
        pattern.isAcceptableOrUnknown(data['pattern']!, _patternMeta),
      );
    } else if (isInserting) {
      context.missing(_patternMeta);
    }
    if (data.containsKey('occurrences')) {
      context.handle(
        _occurrencesMeta,
        occurrences.isAcceptableOrUnknown(
          data['occurrences']!,
          _occurrencesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_occurrencesMeta);
    }
    if (data.containsKey('last_seen_at')) {
      context.handle(
        _lastSeenAtMeta,
        lastSeenAt.isAcceptableOrUnknown(
          data['last_seen_at']!,
          _lastSeenAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_lastSeenAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LearningPattern map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LearningPattern(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      profileId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}profile_id'],
          )!,
      category:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}category'],
          )!,
      pattern:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}pattern'],
          )!,
      occurrences:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}occurrences'],
          )!,
      lastSeenAt:
          attachedDatabase.typeMapping.read(
            DriftSqlType.dateTime,
            data['${effectivePrefix}last_seen_at'],
          )!,
    );
  }

  @override
  $LearningPatternsTable createAlias(String alias) {
    return $LearningPatternsTable(attachedDatabase, alias);
  }
}

class LearningPattern extends DataClass implements Insertable<LearningPattern> {
  final int id;
  final int profileId;
  final String category;
  final String pattern;
  final int occurrences;
  final DateTime lastSeenAt;
  const LearningPattern({
    required this.id,
    required this.profileId,
    required this.category,
    required this.pattern,
    required this.occurrences,
    required this.lastSeenAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['profile_id'] = Variable<int>(profileId);
    map['category'] = Variable<String>(category);
    map['pattern'] = Variable<String>(pattern);
    map['occurrences'] = Variable<int>(occurrences);
    map['last_seen_at'] = Variable<DateTime>(lastSeenAt);
    return map;
  }

  LearningPatternsCompanion toCompanion(bool nullToAbsent) {
    return LearningPatternsCompanion(
      id: Value(id),
      profileId: Value(profileId),
      category: Value(category),
      pattern: Value(pattern),
      occurrences: Value(occurrences),
      lastSeenAt: Value(lastSeenAt),
    );
  }

  factory LearningPattern.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LearningPattern(
      id: serializer.fromJson<int>(json['id']),
      profileId: serializer.fromJson<int>(json['profileId']),
      category: serializer.fromJson<String>(json['category']),
      pattern: serializer.fromJson<String>(json['pattern']),
      occurrences: serializer.fromJson<int>(json['occurrences']),
      lastSeenAt: serializer.fromJson<DateTime>(json['lastSeenAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'profileId': serializer.toJson<int>(profileId),
      'category': serializer.toJson<String>(category),
      'pattern': serializer.toJson<String>(pattern),
      'occurrences': serializer.toJson<int>(occurrences),
      'lastSeenAt': serializer.toJson<DateTime>(lastSeenAt),
    };
  }

  LearningPattern copyWith({
    int? id,
    int? profileId,
    String? category,
    String? pattern,
    int? occurrences,
    DateTime? lastSeenAt,
  }) => LearningPattern(
    id: id ?? this.id,
    profileId: profileId ?? this.profileId,
    category: category ?? this.category,
    pattern: pattern ?? this.pattern,
    occurrences: occurrences ?? this.occurrences,
    lastSeenAt: lastSeenAt ?? this.lastSeenAt,
  );
  LearningPattern copyWithCompanion(LearningPatternsCompanion data) {
    return LearningPattern(
      id: data.id.present ? data.id.value : this.id,
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
      category: data.category.present ? data.category.value : this.category,
      pattern: data.pattern.present ? data.pattern.value : this.pattern,
      occurrences:
          data.occurrences.present ? data.occurrences.value : this.occurrences,
      lastSeenAt:
          data.lastSeenAt.present ? data.lastSeenAt.value : this.lastSeenAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LearningPattern(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('category: $category, ')
          ..write('pattern: $pattern, ')
          ..write('occurrences: $occurrences, ')
          ..write('lastSeenAt: $lastSeenAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, profileId, category, pattern, occurrences, lastSeenAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LearningPattern &&
          other.id == this.id &&
          other.profileId == this.profileId &&
          other.category == this.category &&
          other.pattern == this.pattern &&
          other.occurrences == this.occurrences &&
          other.lastSeenAt == this.lastSeenAt);
}

class LearningPatternsCompanion extends UpdateCompanion<LearningPattern> {
  final Value<int> id;
  final Value<int> profileId;
  final Value<String> category;
  final Value<String> pattern;
  final Value<int> occurrences;
  final Value<DateTime> lastSeenAt;
  const LearningPatternsCompanion({
    this.id = const Value.absent(),
    this.profileId = const Value.absent(),
    this.category = const Value.absent(),
    this.pattern = const Value.absent(),
    this.occurrences = const Value.absent(),
    this.lastSeenAt = const Value.absent(),
  });
  LearningPatternsCompanion.insert({
    this.id = const Value.absent(),
    required int profileId,
    required String category,
    required String pattern,
    required int occurrences,
    required DateTime lastSeenAt,
  }) : profileId = Value(profileId),
       category = Value(category),
       pattern = Value(pattern),
       occurrences = Value(occurrences),
       lastSeenAt = Value(lastSeenAt);
  static Insertable<LearningPattern> custom({
    Expression<int>? id,
    Expression<int>? profileId,
    Expression<String>? category,
    Expression<String>? pattern,
    Expression<int>? occurrences,
    Expression<DateTime>? lastSeenAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (profileId != null) 'profile_id': profileId,
      if (category != null) 'category': category,
      if (pattern != null) 'pattern': pattern,
      if (occurrences != null) 'occurrences': occurrences,
      if (lastSeenAt != null) 'last_seen_at': lastSeenAt,
    });
  }

  LearningPatternsCompanion copyWith({
    Value<int>? id,
    Value<int>? profileId,
    Value<String>? category,
    Value<String>? pattern,
    Value<int>? occurrences,
    Value<DateTime>? lastSeenAt,
  }) {
    return LearningPatternsCompanion(
      id: id ?? this.id,
      profileId: profileId ?? this.profileId,
      category: category ?? this.category,
      pattern: pattern ?? this.pattern,
      occurrences: occurrences ?? this.occurrences,
      lastSeenAt: lastSeenAt ?? this.lastSeenAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (profileId.present) {
      map['profile_id'] = Variable<int>(profileId.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (pattern.present) {
      map['pattern'] = Variable<String>(pattern.value);
    }
    if (occurrences.present) {
      map['occurrences'] = Variable<int>(occurrences.value);
    }
    if (lastSeenAt.present) {
      map['last_seen_at'] = Variable<DateTime>(lastSeenAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LearningPatternsCompanion(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('category: $category, ')
          ..write('pattern: $pattern, ')
          ..write('occurrences: $occurrences, ')
          ..write('lastSeenAt: $lastSeenAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $LearnerProfilesTable learnerProfiles = $LearnerProfilesTable(
    this,
  );
  late final $JournalEntriesTable journalEntries = $JournalEntriesTable(this);
  late final $FeedbackResultsTable feedbackResults = $FeedbackResultsTable(
    this,
  );
  late final $SuggestionsTable suggestions = $SuggestionsTable(this);
  late final $LearningPatternsTable learningPatterns = $LearningPatternsTable(
    this,
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    learnerProfiles,
    journalEntries,
    feedbackResults,
    suggestions,
    learningPatterns,
  ];
}

typedef $$LearnerProfilesTableCreateCompanionBuilder =
    LearnerProfilesCompanion Function({
      Value<int> id,
      required String targetLanguage,
      Value<String?> level,
      required DateTime privacyNoticeAcknowledgedAt,
      required DateTime setupCompletedAt,
    });
typedef $$LearnerProfilesTableUpdateCompanionBuilder =
    LearnerProfilesCompanion Function({
      Value<int> id,
      Value<String> targetLanguage,
      Value<String?> level,
      Value<DateTime> privacyNoticeAcknowledgedAt,
      Value<DateTime> setupCompletedAt,
    });

final class $$LearnerProfilesTableReferences
    extends
        BaseReferences<_$AppDatabase, $LearnerProfilesTable, LearnerProfile> {
  $$LearnerProfilesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$JournalEntriesTable, List<JournalEntry>>
  _journalEntriesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.journalEntries,
    aliasName: 'learner_profiles__id__journal_entries__profile_id',
  );

  $$JournalEntriesTableProcessedTableManager get journalEntriesRefs {
    final manager = $$JournalEntriesTableTableManager(
      $_db,
      $_db.journalEntries,
    ).filter((f) => f.profileId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_journalEntriesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$LearningPatternsTable, List<LearningPattern>>
  _learningPatternsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.learningPatterns,
    aliasName: 'learner_profiles__id__learning_patterns__profile_id',
  );

  $$LearningPatternsTableProcessedTableManager get learningPatternsRefs {
    final manager = $$LearningPatternsTableTableManager(
      $_db,
      $_db.learningPatterns,
    ).filter((f) => f.profileId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _learningPatternsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$LearnerProfilesTableFilterComposer
    extends Composer<_$AppDatabase, $LearnerProfilesTable> {
  $$LearnerProfilesTableFilterComposer({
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

  ColumnFilters<String> get targetLanguage => $composableBuilder(
    column: $table.targetLanguage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get level => $composableBuilder(
    column: $table.level,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get privacyNoticeAcknowledgedAt => $composableBuilder(
    column: $table.privacyNoticeAcknowledgedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get setupCompletedAt => $composableBuilder(
    column: $table.setupCompletedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> journalEntriesRefs(
    Expression<bool> Function($$JournalEntriesTableFilterComposer f) f,
  ) {
    final $$JournalEntriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.journalEntries,
      getReferencedColumn: (t) => t.profileId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JournalEntriesTableFilterComposer(
            $db: $db,
            $table: $db.journalEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> learningPatternsRefs(
    Expression<bool> Function($$LearningPatternsTableFilterComposer f) f,
  ) {
    final $$LearningPatternsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.learningPatterns,
      getReferencedColumn: (t) => t.profileId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LearningPatternsTableFilterComposer(
            $db: $db,
            $table: $db.learningPatterns,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$LearnerProfilesTableOrderingComposer
    extends Composer<_$AppDatabase, $LearnerProfilesTable> {
  $$LearnerProfilesTableOrderingComposer({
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

  ColumnOrderings<String> get targetLanguage => $composableBuilder(
    column: $table.targetLanguage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get level => $composableBuilder(
    column: $table.level,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get privacyNoticeAcknowledgedAt =>
      $composableBuilder(
        column: $table.privacyNoticeAcknowledgedAt,
        builder: (column) => ColumnOrderings(column),
      );

  ColumnOrderings<DateTime> get setupCompletedAt => $composableBuilder(
    column: $table.setupCompletedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LearnerProfilesTableAnnotationComposer
    extends Composer<_$AppDatabase, $LearnerProfilesTable> {
  $$LearnerProfilesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get targetLanguage => $composableBuilder(
    column: $table.targetLanguage,
    builder: (column) => column,
  );

  GeneratedColumn<String> get level =>
      $composableBuilder(column: $table.level, builder: (column) => column);

  GeneratedColumn<DateTime> get privacyNoticeAcknowledgedAt =>
      $composableBuilder(
        column: $table.privacyNoticeAcknowledgedAt,
        builder: (column) => column,
      );

  GeneratedColumn<DateTime> get setupCompletedAt => $composableBuilder(
    column: $table.setupCompletedAt,
    builder: (column) => column,
  );

  Expression<T> journalEntriesRefs<T extends Object>(
    Expression<T> Function($$JournalEntriesTableAnnotationComposer a) f,
  ) {
    final $$JournalEntriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.journalEntries,
      getReferencedColumn: (t) => t.profileId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JournalEntriesTableAnnotationComposer(
            $db: $db,
            $table: $db.journalEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> learningPatternsRefs<T extends Object>(
    Expression<T> Function($$LearningPatternsTableAnnotationComposer a) f,
  ) {
    final $$LearningPatternsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.learningPatterns,
      getReferencedColumn: (t) => t.profileId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LearningPatternsTableAnnotationComposer(
            $db: $db,
            $table: $db.learningPatterns,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$LearnerProfilesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LearnerProfilesTable,
          LearnerProfile,
          $$LearnerProfilesTableFilterComposer,
          $$LearnerProfilesTableOrderingComposer,
          $$LearnerProfilesTableAnnotationComposer,
          $$LearnerProfilesTableCreateCompanionBuilder,
          $$LearnerProfilesTableUpdateCompanionBuilder,
          (LearnerProfile, $$LearnerProfilesTableReferences),
          LearnerProfile,
          PrefetchHooks Function({
            bool journalEntriesRefs,
            bool learningPatternsRefs,
          })
        > {
  $$LearnerProfilesTableTableManager(
    _$AppDatabase db,
    $LearnerProfilesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () =>
                  $$LearnerProfilesTableFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () => $$LearnerProfilesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer:
              () => $$LearnerProfilesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> targetLanguage = const Value.absent(),
                Value<String?> level = const Value.absent(),
                Value<DateTime> privacyNoticeAcknowledgedAt =
                    const Value.absent(),
                Value<DateTime> setupCompletedAt = const Value.absent(),
              }) => LearnerProfilesCompanion(
                id: id,
                targetLanguage: targetLanguage,
                level: level,
                privacyNoticeAcknowledgedAt: privacyNoticeAcknowledgedAt,
                setupCompletedAt: setupCompletedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String targetLanguage,
                Value<String?> level = const Value.absent(),
                required DateTime privacyNoticeAcknowledgedAt,
                required DateTime setupCompletedAt,
              }) => LearnerProfilesCompanion.insert(
                id: id,
                targetLanguage: targetLanguage,
                level: level,
                privacyNoticeAcknowledgedAt: privacyNoticeAcknowledgedAt,
                setupCompletedAt: setupCompletedAt,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable<$LearnerProfilesTable, LearnerProfile>(
                            table,
                          ),
                          $$LearnerProfilesTableReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: ({
            journalEntriesRefs = false,
            learningPatternsRefs = false,
          }) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (journalEntriesRefs) db.journalEntries,
                if (learningPatternsRefs) db.learningPatterns,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (journalEntriesRefs)
                    await $_getPrefetchedDataByColumns<
                      LearnerProfile,
                      $LearnerProfilesTable,
                      JournalEntry,
                      $JournalEntriesTable
                    >(
                      currentTable: table,
                      referencedTable: $$LearnerProfilesTableReferences
                          ._journalEntriesRefsTable(db),
                      managerFromTypedResult:
                          (p0) =>
                              $$LearnerProfilesTableReferences(
                                db,
                                table,
                                p0,
                              ).journalEntriesRefs,
                      currentColumn: 'id',
                      referencedColumn: 'profile_id',
                      typedResults: items,
                    ),
                  if (learningPatternsRefs)
                    await $_getPrefetchedDataByColumns<
                      LearnerProfile,
                      $LearnerProfilesTable,
                      LearningPattern,
                      $LearningPatternsTable
                    >(
                      currentTable: table,
                      referencedTable: $$LearnerProfilesTableReferences
                          ._learningPatternsRefsTable(db),
                      managerFromTypedResult:
                          (p0) =>
                              $$LearnerProfilesTableReferences(
                                db,
                                table,
                                p0,
                              ).learningPatternsRefs,
                      currentColumn: 'id',
                      referencedColumn: 'profile_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$LearnerProfilesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LearnerProfilesTable,
      LearnerProfile,
      $$LearnerProfilesTableFilterComposer,
      $$LearnerProfilesTableOrderingComposer,
      $$LearnerProfilesTableAnnotationComposer,
      $$LearnerProfilesTableCreateCompanionBuilder,
      $$LearnerProfilesTableUpdateCompanionBuilder,
      (LearnerProfile, $$LearnerProfilesTableReferences),
      LearnerProfile,
      PrefetchHooks Function({
        bool journalEntriesRefs,
        bool learningPatternsRefs,
      })
    >;
typedef $$JournalEntriesTableCreateCompanionBuilder =
    JournalEntriesCompanion Function({
      Value<int> id,
      required int profileId,
      required DateTime createdAt,
      required int durationSeconds,
      required String targetLanguage,
      required String audioFile,
      Value<String?> transcript,
      required String transcriptionStatus,
    });
typedef $$JournalEntriesTableUpdateCompanionBuilder =
    JournalEntriesCompanion Function({
      Value<int> id,
      Value<int> profileId,
      Value<DateTime> createdAt,
      Value<int> durationSeconds,
      Value<String> targetLanguage,
      Value<String> audioFile,
      Value<String?> transcript,
      Value<String> transcriptionStatus,
    });

final class $$JournalEntriesTableReferences
    extends BaseReferences<_$AppDatabase, $JournalEntriesTable, JournalEntry> {
  $$JournalEntriesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $LearnerProfilesTable _profileIdTable(_$AppDatabase db) => db
      .learnerProfiles
      .createAlias('journal_entries__profile_id__learner_profiles__id');

  $$LearnerProfilesTableProcessedTableManager get profileId {
    final $_column = $_itemColumn<int>('profile_id')!;

    final manager = $$LearnerProfilesTableTableManager(
      $_db,
      $_db.learnerProfiles,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_profileIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$FeedbackResultsTable, List<FeedbackResult>>
  _feedbackResultsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.feedbackResults,
    aliasName: 'journal_entries__id__feedback_results__entry_id',
  );

  $$FeedbackResultsTableProcessedTableManager get feedbackResultsRefs {
    final manager = $$FeedbackResultsTableTableManager(
      $_db,
      $_db.feedbackResults,
    ).filter((f) => f.entryId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _feedbackResultsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$JournalEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $JournalEntriesTable> {
  $$JournalEntriesTableFilterComposer({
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

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get durationSeconds => $composableBuilder(
    column: $table.durationSeconds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get targetLanguage => $composableBuilder(
    column: $table.targetLanguage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get audioFile => $composableBuilder(
    column: $table.audioFile,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get transcript => $composableBuilder(
    column: $table.transcript,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get transcriptionStatus => $composableBuilder(
    column: $table.transcriptionStatus,
    builder: (column) => ColumnFilters(column),
  );

  $$LearnerProfilesTableFilterComposer get profileId {
    final $$LearnerProfilesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profileId,
      referencedTable: $db.learnerProfiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LearnerProfilesTableFilterComposer(
            $db: $db,
            $table: $db.learnerProfiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> feedbackResultsRefs(
    Expression<bool> Function($$FeedbackResultsTableFilterComposer f) f,
  ) {
    final $$FeedbackResultsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.feedbackResults,
      getReferencedColumn: (t) => t.entryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FeedbackResultsTableFilterComposer(
            $db: $db,
            $table: $db.feedbackResults,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$JournalEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $JournalEntriesTable> {
  $$JournalEntriesTableOrderingComposer({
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

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durationSeconds => $composableBuilder(
    column: $table.durationSeconds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get targetLanguage => $composableBuilder(
    column: $table.targetLanguage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get audioFile => $composableBuilder(
    column: $table.audioFile,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get transcript => $composableBuilder(
    column: $table.transcript,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get transcriptionStatus => $composableBuilder(
    column: $table.transcriptionStatus,
    builder: (column) => ColumnOrderings(column),
  );

  $$LearnerProfilesTableOrderingComposer get profileId {
    final $$LearnerProfilesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profileId,
      referencedTable: $db.learnerProfiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LearnerProfilesTableOrderingComposer(
            $db: $db,
            $table: $db.learnerProfiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$JournalEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $JournalEntriesTable> {
  $$JournalEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get durationSeconds => $composableBuilder(
    column: $table.durationSeconds,
    builder: (column) => column,
  );

  GeneratedColumn<String> get targetLanguage => $composableBuilder(
    column: $table.targetLanguage,
    builder: (column) => column,
  );

  GeneratedColumn<String> get audioFile =>
      $composableBuilder(column: $table.audioFile, builder: (column) => column);

  GeneratedColumn<String> get transcript => $composableBuilder(
    column: $table.transcript,
    builder: (column) => column,
  );

  GeneratedColumn<String> get transcriptionStatus => $composableBuilder(
    column: $table.transcriptionStatus,
    builder: (column) => column,
  );

  $$LearnerProfilesTableAnnotationComposer get profileId {
    final $$LearnerProfilesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profileId,
      referencedTable: $db.learnerProfiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LearnerProfilesTableAnnotationComposer(
            $db: $db,
            $table: $db.learnerProfiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> feedbackResultsRefs<T extends Object>(
    Expression<T> Function($$FeedbackResultsTableAnnotationComposer a) f,
  ) {
    final $$FeedbackResultsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.feedbackResults,
      getReferencedColumn: (t) => t.entryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FeedbackResultsTableAnnotationComposer(
            $db: $db,
            $table: $db.feedbackResults,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$JournalEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $JournalEntriesTable,
          JournalEntry,
          $$JournalEntriesTableFilterComposer,
          $$JournalEntriesTableOrderingComposer,
          $$JournalEntriesTableAnnotationComposer,
          $$JournalEntriesTableCreateCompanionBuilder,
          $$JournalEntriesTableUpdateCompanionBuilder,
          (JournalEntry, $$JournalEntriesTableReferences),
          JournalEntry,
          PrefetchHooks Function({bool profileId, bool feedbackResultsRefs})
        > {
  $$JournalEntriesTableTableManager(
    _$AppDatabase db,
    $JournalEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$JournalEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () =>
                  $$JournalEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer:
              () => $$JournalEntriesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> profileId = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> durationSeconds = const Value.absent(),
                Value<String> targetLanguage = const Value.absent(),
                Value<String> audioFile = const Value.absent(),
                Value<String?> transcript = const Value.absent(),
                Value<String> transcriptionStatus = const Value.absent(),
              }) => JournalEntriesCompanion(
                id: id,
                profileId: profileId,
                createdAt: createdAt,
                durationSeconds: durationSeconds,
                targetLanguage: targetLanguage,
                audioFile: audioFile,
                transcript: transcript,
                transcriptionStatus: transcriptionStatus,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int profileId,
                required DateTime createdAt,
                required int durationSeconds,
                required String targetLanguage,
                required String audioFile,
                Value<String?> transcript = const Value.absent(),
                required String transcriptionStatus,
              }) => JournalEntriesCompanion.insert(
                id: id,
                profileId: profileId,
                createdAt: createdAt,
                durationSeconds: durationSeconds,
                targetLanguage: targetLanguage,
                audioFile: audioFile,
                transcript: transcript,
                transcriptionStatus: transcriptionStatus,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable<$JournalEntriesTable, JournalEntry>(
                            table,
                          ),
                          $$JournalEntriesTableReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: ({
            profileId = false,
            feedbackResultsRefs = false,
          }) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (feedbackResultsRefs) db.feedbackResults,
              ],
              addJoins: <
                T extends TableManagerState<
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic
                >
              >(state) {
                if (profileId) {
                  state =
                      state.withJoin(
                            currentTable: table,
                            currentColumn: table.profileId,
                            referencedTable: $$JournalEntriesTableReferences
                                ._profileIdTable(db),
                            referencedColumn:
                                $$JournalEntriesTableReferences
                                    ._profileIdTable(db)
                                    .id,
                          )
                          as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (feedbackResultsRefs)
                    await $_getPrefetchedDataByColumns<
                      JournalEntry,
                      $JournalEntriesTable,
                      FeedbackResult,
                      $FeedbackResultsTable
                    >(
                      currentTable: table,
                      referencedTable: $$JournalEntriesTableReferences
                          ._feedbackResultsRefsTable(db),
                      managerFromTypedResult:
                          (p0) =>
                              $$JournalEntriesTableReferences(
                                db,
                                table,
                                p0,
                              ).feedbackResultsRefs,
                      currentColumn: 'id',
                      referencedColumn: 'entry_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$JournalEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $JournalEntriesTable,
      JournalEntry,
      $$JournalEntriesTableFilterComposer,
      $$JournalEntriesTableOrderingComposer,
      $$JournalEntriesTableAnnotationComposer,
      $$JournalEntriesTableCreateCompanionBuilder,
      $$JournalEntriesTableUpdateCompanionBuilder,
      (JournalEntry, $$JournalEntriesTableReferences),
      JournalEntry,
      PrefetchHooks Function({bool profileId, bool feedbackResultsRefs})
    >;
typedef $$FeedbackResultsTableCreateCompanionBuilder =
    FeedbackResultsCompanion Function({
      Value<int> id,
      required int entryId,
      required DateTime createdAt,
    });
typedef $$FeedbackResultsTableUpdateCompanionBuilder =
    FeedbackResultsCompanion Function({
      Value<int> id,
      Value<int> entryId,
      Value<DateTime> createdAt,
    });

final class $$FeedbackResultsTableReferences
    extends
        BaseReferences<_$AppDatabase, $FeedbackResultsTable, FeedbackResult> {
  $$FeedbackResultsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $JournalEntriesTable _entryIdTable(_$AppDatabase db) => db
      .journalEntries
      .createAlias('feedback_results__entry_id__journal_entries__id');

  $$JournalEntriesTableProcessedTableManager get entryId {
    final $_column = $_itemColumn<int>('entry_id')!;

    final manager = $$JournalEntriesTableTableManager(
      $_db,
      $_db.journalEntries,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_entryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$SuggestionsTable, List<Suggestion>>
  _suggestionsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.suggestions,
    aliasName: 'feedback_results__id__suggestions__feedback_id',
  );

  $$SuggestionsTableProcessedTableManager get suggestionsRefs {
    final manager = $$SuggestionsTableTableManager(
      $_db,
      $_db.suggestions,
    ).filter((f) => f.feedbackId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_suggestionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$FeedbackResultsTableFilterComposer
    extends Composer<_$AppDatabase, $FeedbackResultsTable> {
  $$FeedbackResultsTableFilterComposer({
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

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$JournalEntriesTableFilterComposer get entryId {
    final $$JournalEntriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.entryId,
      referencedTable: $db.journalEntries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JournalEntriesTableFilterComposer(
            $db: $db,
            $table: $db.journalEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> suggestionsRefs(
    Expression<bool> Function($$SuggestionsTableFilterComposer f) f,
  ) {
    final $$SuggestionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.suggestions,
      getReferencedColumn: (t) => t.feedbackId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SuggestionsTableFilterComposer(
            $db: $db,
            $table: $db.suggestions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$FeedbackResultsTableOrderingComposer
    extends Composer<_$AppDatabase, $FeedbackResultsTable> {
  $$FeedbackResultsTableOrderingComposer({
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

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$JournalEntriesTableOrderingComposer get entryId {
    final $$JournalEntriesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.entryId,
      referencedTable: $db.journalEntries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JournalEntriesTableOrderingComposer(
            $db: $db,
            $table: $db.journalEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FeedbackResultsTableAnnotationComposer
    extends Composer<_$AppDatabase, $FeedbackResultsTable> {
  $$FeedbackResultsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$JournalEntriesTableAnnotationComposer get entryId {
    final $$JournalEntriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.entryId,
      referencedTable: $db.journalEntries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JournalEntriesTableAnnotationComposer(
            $db: $db,
            $table: $db.journalEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> suggestionsRefs<T extends Object>(
    Expression<T> Function($$SuggestionsTableAnnotationComposer a) f,
  ) {
    final $$SuggestionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.suggestions,
      getReferencedColumn: (t) => t.feedbackId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SuggestionsTableAnnotationComposer(
            $db: $db,
            $table: $db.suggestions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$FeedbackResultsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FeedbackResultsTable,
          FeedbackResult,
          $$FeedbackResultsTableFilterComposer,
          $$FeedbackResultsTableOrderingComposer,
          $$FeedbackResultsTableAnnotationComposer,
          $$FeedbackResultsTableCreateCompanionBuilder,
          $$FeedbackResultsTableUpdateCompanionBuilder,
          (FeedbackResult, $$FeedbackResultsTableReferences),
          FeedbackResult,
          PrefetchHooks Function({bool entryId, bool suggestionsRefs})
        > {
  $$FeedbackResultsTableTableManager(
    _$AppDatabase db,
    $FeedbackResultsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () =>
                  $$FeedbackResultsTableFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () => $$FeedbackResultsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer:
              () => $$FeedbackResultsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> entryId = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => FeedbackResultsCompanion(
                id: id,
                entryId: entryId,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int entryId,
                required DateTime createdAt,
              }) => FeedbackResultsCompanion.insert(
                id: id,
                entryId: entryId,
                createdAt: createdAt,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable<$FeedbackResultsTable, FeedbackResult>(
                            table,
                          ),
                          $$FeedbackResultsTableReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: ({entryId = false, suggestionsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (suggestionsRefs) db.suggestions],
              addJoins: <
                T extends TableManagerState<
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic
                >
              >(state) {
                if (entryId) {
                  state =
                      state.withJoin(
                            currentTable: table,
                            currentColumn: table.entryId,
                            referencedTable: $$FeedbackResultsTableReferences
                                ._entryIdTable(db),
                            referencedColumn:
                                $$FeedbackResultsTableReferences
                                    ._entryIdTable(db)
                                    .id,
                          )
                          as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (suggestionsRefs)
                    await $_getPrefetchedDataByColumns<
                      FeedbackResult,
                      $FeedbackResultsTable,
                      Suggestion,
                      $SuggestionsTable
                    >(
                      currentTable: table,
                      referencedTable: $$FeedbackResultsTableReferences
                          ._suggestionsRefsTable(db),
                      managerFromTypedResult:
                          (p0) =>
                              $$FeedbackResultsTableReferences(
                                db,
                                table,
                                p0,
                              ).suggestionsRefs,
                      currentColumn: 'id',
                      referencedColumn: 'feedback_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$FeedbackResultsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FeedbackResultsTable,
      FeedbackResult,
      $$FeedbackResultsTableFilterComposer,
      $$FeedbackResultsTableOrderingComposer,
      $$FeedbackResultsTableAnnotationComposer,
      $$FeedbackResultsTableCreateCompanionBuilder,
      $$FeedbackResultsTableUpdateCompanionBuilder,
      (FeedbackResult, $$FeedbackResultsTableReferences),
      FeedbackResult,
      PrefetchHooks Function({bool entryId, bool suggestionsRefs})
    >;
typedef $$SuggestionsTableCreateCompanionBuilder =
    SuggestionsCompanion Function({
      Value<int> id,
      required int feedbackId,
      required String category,
      required String originalText,
      required String suggestedText,
      required String explanation,
      required String pattern,
      required int position,
    });
typedef $$SuggestionsTableUpdateCompanionBuilder =
    SuggestionsCompanion Function({
      Value<int> id,
      Value<int> feedbackId,
      Value<String> category,
      Value<String> originalText,
      Value<String> suggestedText,
      Value<String> explanation,
      Value<String> pattern,
      Value<int> position,
    });

final class $$SuggestionsTableReferences
    extends BaseReferences<_$AppDatabase, $SuggestionsTable, Suggestion> {
  $$SuggestionsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $FeedbackResultsTable _feedbackIdTable(_$AppDatabase db) => db
      .feedbackResults
      .createAlias('suggestions__feedback_id__feedback_results__id');

  $$FeedbackResultsTableProcessedTableManager get feedbackId {
    final $_column = $_itemColumn<int>('feedback_id')!;

    final manager = $$FeedbackResultsTableTableManager(
      $_db,
      $_db.feedbackResults,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_feedbackIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$SuggestionsTableFilterComposer
    extends Composer<_$AppDatabase, $SuggestionsTable> {
  $$SuggestionsTableFilterComposer({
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

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get originalText => $composableBuilder(
    column: $table.originalText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get suggestedText => $composableBuilder(
    column: $table.suggestedText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get explanation => $composableBuilder(
    column: $table.explanation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pattern => $composableBuilder(
    column: $table.pattern,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnFilters(column),
  );

  $$FeedbackResultsTableFilterComposer get feedbackId {
    final $$FeedbackResultsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.feedbackId,
      referencedTable: $db.feedbackResults,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FeedbackResultsTableFilterComposer(
            $db: $db,
            $table: $db.feedbackResults,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SuggestionsTableOrderingComposer
    extends Composer<_$AppDatabase, $SuggestionsTable> {
  $$SuggestionsTableOrderingComposer({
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

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get originalText => $composableBuilder(
    column: $table.originalText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get suggestedText => $composableBuilder(
    column: $table.suggestedText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get explanation => $composableBuilder(
    column: $table.explanation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pattern => $composableBuilder(
    column: $table.pattern,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnOrderings(column),
  );

  $$FeedbackResultsTableOrderingComposer get feedbackId {
    final $$FeedbackResultsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.feedbackId,
      referencedTable: $db.feedbackResults,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FeedbackResultsTableOrderingComposer(
            $db: $db,
            $table: $db.feedbackResults,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SuggestionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SuggestionsTable> {
  $$SuggestionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get originalText => $composableBuilder(
    column: $table.originalText,
    builder: (column) => column,
  );

  GeneratedColumn<String> get suggestedText => $composableBuilder(
    column: $table.suggestedText,
    builder: (column) => column,
  );

  GeneratedColumn<String> get explanation => $composableBuilder(
    column: $table.explanation,
    builder: (column) => column,
  );

  GeneratedColumn<String> get pattern =>
      $composableBuilder(column: $table.pattern, builder: (column) => column);

  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  $$FeedbackResultsTableAnnotationComposer get feedbackId {
    final $$FeedbackResultsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.feedbackId,
      referencedTable: $db.feedbackResults,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FeedbackResultsTableAnnotationComposer(
            $db: $db,
            $table: $db.feedbackResults,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SuggestionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SuggestionsTable,
          Suggestion,
          $$SuggestionsTableFilterComposer,
          $$SuggestionsTableOrderingComposer,
          $$SuggestionsTableAnnotationComposer,
          $$SuggestionsTableCreateCompanionBuilder,
          $$SuggestionsTableUpdateCompanionBuilder,
          (Suggestion, $$SuggestionsTableReferences),
          Suggestion,
          PrefetchHooks Function({bool feedbackId})
        > {
  $$SuggestionsTableTableManager(_$AppDatabase db, $SuggestionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$SuggestionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () => $$SuggestionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer:
              () =>
                  $$SuggestionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> feedbackId = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String> originalText = const Value.absent(),
                Value<String> suggestedText = const Value.absent(),
                Value<String> explanation = const Value.absent(),
                Value<String> pattern = const Value.absent(),
                Value<int> position = const Value.absent(),
              }) => SuggestionsCompanion(
                id: id,
                feedbackId: feedbackId,
                category: category,
                originalText: originalText,
                suggestedText: suggestedText,
                explanation: explanation,
                pattern: pattern,
                position: position,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int feedbackId,
                required String category,
                required String originalText,
                required String suggestedText,
                required String explanation,
                required String pattern,
                required int position,
              }) => SuggestionsCompanion.insert(
                id: id,
                feedbackId: feedbackId,
                category: category,
                originalText: originalText,
                suggestedText: suggestedText,
                explanation: explanation,
                pattern: pattern,
                position: position,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable<$SuggestionsTable, Suggestion>(table),
                          $$SuggestionsTableReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: ({feedbackId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                T extends TableManagerState<
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic
                >
              >(state) {
                if (feedbackId) {
                  state =
                      state.withJoin(
                            currentTable: table,
                            currentColumn: table.feedbackId,
                            referencedTable: $$SuggestionsTableReferences
                                ._feedbackIdTable(db),
                            referencedColumn:
                                $$SuggestionsTableReferences
                                    ._feedbackIdTable(db)
                                    .id,
                          )
                          as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$SuggestionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SuggestionsTable,
      Suggestion,
      $$SuggestionsTableFilterComposer,
      $$SuggestionsTableOrderingComposer,
      $$SuggestionsTableAnnotationComposer,
      $$SuggestionsTableCreateCompanionBuilder,
      $$SuggestionsTableUpdateCompanionBuilder,
      (Suggestion, $$SuggestionsTableReferences),
      Suggestion,
      PrefetchHooks Function({bool feedbackId})
    >;
typedef $$LearningPatternsTableCreateCompanionBuilder =
    LearningPatternsCompanion Function({
      Value<int> id,
      required int profileId,
      required String category,
      required String pattern,
      required int occurrences,
      required DateTime lastSeenAt,
    });
typedef $$LearningPatternsTableUpdateCompanionBuilder =
    LearningPatternsCompanion Function({
      Value<int> id,
      Value<int> profileId,
      Value<String> category,
      Value<String> pattern,
      Value<int> occurrences,
      Value<DateTime> lastSeenAt,
    });

final class $$LearningPatternsTableReferences
    extends
        BaseReferences<_$AppDatabase, $LearningPatternsTable, LearningPattern> {
  $$LearningPatternsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $LearnerProfilesTable _profileIdTable(_$AppDatabase db) => db
      .learnerProfiles
      .createAlias('learning_patterns__profile_id__learner_profiles__id');

  $$LearnerProfilesTableProcessedTableManager get profileId {
    final $_column = $_itemColumn<int>('profile_id')!;

    final manager = $$LearnerProfilesTableTableManager(
      $_db,
      $_db.learnerProfiles,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_profileIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$LearningPatternsTableFilterComposer
    extends Composer<_$AppDatabase, $LearningPatternsTable> {
  $$LearningPatternsTableFilterComposer({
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

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pattern => $composableBuilder(
    column: $table.pattern,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get occurrences => $composableBuilder(
    column: $table.occurrences,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastSeenAt => $composableBuilder(
    column: $table.lastSeenAt,
    builder: (column) => ColumnFilters(column),
  );

  $$LearnerProfilesTableFilterComposer get profileId {
    final $$LearnerProfilesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profileId,
      referencedTable: $db.learnerProfiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LearnerProfilesTableFilterComposer(
            $db: $db,
            $table: $db.learnerProfiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LearningPatternsTableOrderingComposer
    extends Composer<_$AppDatabase, $LearningPatternsTable> {
  $$LearningPatternsTableOrderingComposer({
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

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pattern => $composableBuilder(
    column: $table.pattern,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get occurrences => $composableBuilder(
    column: $table.occurrences,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastSeenAt => $composableBuilder(
    column: $table.lastSeenAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$LearnerProfilesTableOrderingComposer get profileId {
    final $$LearnerProfilesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profileId,
      referencedTable: $db.learnerProfiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LearnerProfilesTableOrderingComposer(
            $db: $db,
            $table: $db.learnerProfiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LearningPatternsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LearningPatternsTable> {
  $$LearningPatternsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get pattern =>
      $composableBuilder(column: $table.pattern, builder: (column) => column);

  GeneratedColumn<int> get occurrences => $composableBuilder(
    column: $table.occurrences,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastSeenAt => $composableBuilder(
    column: $table.lastSeenAt,
    builder: (column) => column,
  );

  $$LearnerProfilesTableAnnotationComposer get profileId {
    final $$LearnerProfilesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profileId,
      referencedTable: $db.learnerProfiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LearnerProfilesTableAnnotationComposer(
            $db: $db,
            $table: $db.learnerProfiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LearningPatternsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LearningPatternsTable,
          LearningPattern,
          $$LearningPatternsTableFilterComposer,
          $$LearningPatternsTableOrderingComposer,
          $$LearningPatternsTableAnnotationComposer,
          $$LearningPatternsTableCreateCompanionBuilder,
          $$LearningPatternsTableUpdateCompanionBuilder,
          (LearningPattern, $$LearningPatternsTableReferences),
          LearningPattern,
          PrefetchHooks Function({bool profileId})
        > {
  $$LearningPatternsTableTableManager(
    _$AppDatabase db,
    $LearningPatternsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () =>
                  $$LearningPatternsTableFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () => $$LearningPatternsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer:
              () => $$LearningPatternsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> profileId = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String> pattern = const Value.absent(),
                Value<int> occurrences = const Value.absent(),
                Value<DateTime> lastSeenAt = const Value.absent(),
              }) => LearningPatternsCompanion(
                id: id,
                profileId: profileId,
                category: category,
                pattern: pattern,
                occurrences: occurrences,
                lastSeenAt: lastSeenAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int profileId,
                required String category,
                required String pattern,
                required int occurrences,
                required DateTime lastSeenAt,
              }) => LearningPatternsCompanion.insert(
                id: id,
                profileId: profileId,
                category: category,
                pattern: pattern,
                occurrences: occurrences,
                lastSeenAt: lastSeenAt,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable<$LearningPatternsTable, LearningPattern>(
                            table,
                          ),
                          $$LearningPatternsTableReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: ({profileId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                T extends TableManagerState<
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic
                >
              >(state) {
                if (profileId) {
                  state =
                      state.withJoin(
                            currentTable: table,
                            currentColumn: table.profileId,
                            referencedTable: $$LearningPatternsTableReferences
                                ._profileIdTable(db),
                            referencedColumn:
                                $$LearningPatternsTableReferences
                                    ._profileIdTable(db)
                                    .id,
                          )
                          as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$LearningPatternsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LearningPatternsTable,
      LearningPattern,
      $$LearningPatternsTableFilterComposer,
      $$LearningPatternsTableOrderingComposer,
      $$LearningPatternsTableAnnotationComposer,
      $$LearningPatternsTableCreateCompanionBuilder,
      $$LearningPatternsTableUpdateCompanionBuilder,
      (LearningPattern, $$LearningPatternsTableReferences),
      LearningPattern,
      PrefetchHooks Function({bool profileId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$LearnerProfilesTableTableManager get learnerProfiles =>
      $$LearnerProfilesTableTableManager(_db, _db.learnerProfiles);
  $$JournalEntriesTableTableManager get journalEntries =>
      $$JournalEntriesTableTableManager(_db, _db.journalEntries);
  $$FeedbackResultsTableTableManager get feedbackResults =>
      $$FeedbackResultsTableTableManager(_db, _db.feedbackResults);
  $$SuggestionsTableTableManager get suggestions =>
      $$SuggestionsTableTableManager(_db, _db.suggestions);
  $$LearningPatternsTableTableManager get learningPatterns =>
      $$LearningPatternsTableTableManager(_db, _db.learningPatterns);
}
