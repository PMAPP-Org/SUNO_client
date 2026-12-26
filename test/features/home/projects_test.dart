// Inicio por proyectos: quién tiene la sesión, sus proyectos con lo que tiene a
// cargo, y la captura ligada al proyecto elegido.
import 'package:dio/dio.dart';
import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:suno/core/app_dependencies.dart';
import 'package:suno/core/attachments/attachment_upload_service.dart';
import 'package:suno/core/auth/auth_controller.dart';
import 'package:suno/core/auth/auth_models.dart';
import 'package:suno/core/auth/auth_result.dart';
import 'package:suno/core/equipment/equipment_manager.dart';
import 'package:suno/core/providers.dart';
import 'package:suno/core/schedule/schedule_task_sync.dart';
import 'package:suno/core/sync/result.dart';
import 'package:suno/core/sync/sync_engine.dart';
import 'package:suno/data/local/database.dart';
import 'package:suno/features/home/home_screen.dart';

import '../../core/attachments/fake_attachment_transport.dart';
import '../../core/auth/fake_auth_transport.dart';
import '../../core/auth/fake_token_store.dart';
import '../../core/equipment/fake_equipment_transport.dart';
import '../../core/schedule/fake_schedule_task_transport.dart';
import '../../core/sync/fake_sync_transport.dart';
import '../../support/test_app.dart';

ScheduleTasksCompanion _task(String id, String project, String name, int position, {String user = 'user-1'}) =>
    ScheduleTasksCompanion.insert(
      id: id,
      orgId: 'org-1',
      userId: user,
      projectId: project,
      projectName: 'Obra $project',
      wbs: '1.$position',
      outlineNumber: '1.$position',
      name: name,
      position: position,
    );

RecordsCompanion _record(String id, DateTime at, {String? task, DateTime? deletedAt}) => RecordsCompanion.insert(
  id: id,
  orgId: 'org-1',
  version: 1,
  templateVersionId: 'tv-1',
  answersJson: '{}',
  capturedAt: at,
  deviceId: 'device-1',
  createdBy: 'user-1',
  taskId: Value(task),
  deletedAt: Value(deletedAt),
);

void main() {
  late AppDatabase db;
  setUp(() => db = AppDatabase.forTesting(NativeDatabase.memory()));
  tearDown(() => db.close());

  Future<void> seed() async {
    await db.replaceScheduleTasks(
      orgId: 'org-1',
      userId: 'user-1',
      version: 'v1',
      now: DateTime.utc(2026, 12),
      rows: [
        _task('n1', 'Norte', 'Excavación', 0),
        _task('n2', 'Norte', 'Relleno', 1),
        _task('s1', 'Sur', 'Pintura', 2),
        _task('x1', 'Ajena', 'Otra', 3, user: 'user-2'),
      ],
    );
    await db.batch((b) {
      b.insertAll(db.records, [
        _record('r1', DateTime.utc(2026, 12, 1, 12), task: 'n1'),
        _record('r2', DateTime.utc(2026, 12, 3, 12), task: 'n2'),
        _record('r3', DateTime.utc(2026, 12, 4, 12)),
        _record('r4', DateTime.utc(2026, 12, 5, 12), task: 'n1', deletedAt: DateTime.utc(2026, 12, 6)),
      ]);
    });
  }

  Future<AppDependencies> build({String? displayName}) async {
    final auth = AuthController(
      transport: FakeAuthTransport()
        ..loginResponses.add(
          AuthResult.ok(
            LoginResponse(
              tokens: TokenPair(
                accessToken: 'a',
                tokenType: 'Bearer',
                expiresIn: 900,
                refreshToken: 'r',
                refreshExpiresIn: 5184000,
                serverTime: DateTime.utc(2026, 12),
              ),
              user: UserProfile(
                id: 'user-1',
                username: 'agente1',
                displayName: displayName,
                orgId: 'org-1',
                roles: const ['agent'],
              ),
            ),
          ),
        ),
      tokenStore: FakeTokenStore(),
      deviceId: 'device-1',
    );
    await auth.login(
      username: 'agente1',
      password: 'secret',
      deviceInfo: const DeviceInfo(deviceId: 'device-1', platform: 'android', appVersion: '1.0.0'),
    );
    final sync = FakeSyncTransport();
    for (var i = 0; i < 4; i++) {
      sync.pullResponses.add(Result.err(const SyncError.network('sin red')));
    }
    final dependencies = AppDependencies(
      database: db,
      dio: Dio(),
      authController: auth,
      deviceId: 'device-1',
      equipment: EquipmentManager(
        db: db,
        transport: FakeEquipmentTransport(),
        session: () => (orgId: 'org-1', userId: 'user-1'),
      ),
      syncEngine: SyncEngine(db: db, transport: sync, deviceId: 'device-1'),
      attachmentUploadService: AttachmentUploadService(db: db, transport: FakeAttachmentTransport()),
      scheduleTasks: ScheduleTaskSync(db: db, transport: FakeScheduleTaskTransport(), currentUser: () => null),
    );
    await dependencies.formTemplates.upsertFromServerRow({
      'id': 'tv-1',
      'org_id': 'org-1',
      'version': 1,
      'change_seq': 1,
      'deleted_at': null,
      'template_id': 'tpl-1',
      'name': 'Inspección',
      'version_number': 1,
      'published_at': '2026-10-01T00:00:00Z',
      'definition': {
        'fields': [
          {
            'key': 'notas',
            'type': 'text',
            'label': {'es': 'Notas'},
          },
        ],
      },
    });
    return dependencies;
  }

  Future<void> pumpHome(WidgetTester tester, AppDependencies dependencies, {Size size = const Size(1200, 4000)}) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [appDependenciesProvider.overrideWithValue(dependencies)],
        child: testApp(const HomeScreen()),
      ),
    );
    await tester.pumpAndSettle();
  }

  test('agrupa las tareas del usuario por proyecto, con sus registros no borrados', () async {
    await seed();
    final projects = await (await build()).projects.forUser(orgId: 'org-1', userId: 'user-1');
    expect([for (final p in projects) p.name], ['Obra Norte', 'Obra Sur']);
    expect(projects.first.taskNames, ['Excavación', 'Relleno']);
    expect(projects.first.records, 2);
    expect(projects.first.lastRecordAt?.toUtc(), DateTime.utc(2026, 12, 3, 12));
    expect((projects.last.records, projects.last.lastRecordAt), (0, null));
  });

  testWidgets('el inicio muestra el nombre, los proyectos y de qué proyecto es cada registro', (tester) async {
    await seed();
    await pumpHome(tester, await build(displayName: 'Ana Ruiz'));
    expect(find.text('Ana Ruiz'), findsOneWidget);
    expect(find.text('2 tareas a tu cargo: Excavación, Relleno'), findsOneWidget);
    expect(find.text('1 tarea a tu cargo: Pintura'), findsOneWidget);
    expect(find.byKey(const ValueKey('project-Ajena')), findsNothing);
    // La tarjeta y sus dos registros.
    expect(find.text('Obra Norte'), findsNWidgets(3));
  });

  testWidgets('sin nombre visible usa el usuario; sin proyectos lo explica y deja registrar', (tester) async {
    await pumpHome(tester, await build());
    expect(find.text('agente1'), findsOneWidget);
    expect(find.byKey(const Key('home_no_projects')), findsOneWidget);
    await tester.tap(find.byKey(const Key('home_new_record_button')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('capture_save_button')), findsOneWidget);
    expect(find.byKey(const Key('capture_project')), findsNothing);
  });

  testWidgets('en un teléfono estrecho con nombres largos nada se desborda', (tester) async {
    await db.replaceScheduleTasks(
      orgId: 'org-1',
      userId: 'user-1',
      version: 'v1',
      now: DateTime.utc(2026, 12),
      rows: [_task('t', 'Mejoramiento ' * 8, 'Excavación en material común ' * 6, 0)],
    );
    await pumpHome(tester, await build(displayName: 'Nombre Apellido ' * 6), size: const Size(360, 740));
    expect(tester.takeException(), isNull);
  });

  testWidgets('el registro nuevo de un proyecto exige una tarea suya y aparece en él', (tester) async {
    await seed();
    await pumpHome(tester, await build());
    await tester.tap(find.byKey(const ValueKey('project-Norte')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('record-r1')), findsOneWidget);
    expect(find.byKey(const ValueKey('record-r3')), findsNothing, reason: 'no es de este proyecto');

    await tester.tap(find.byKey(const Key('project_new_record_button')));
    await tester.pumpAndSettle();
    expect(find.text('Proyecto: Obra Norte'), findsOneWidget);
    await tester.tap(find.byKey(const Key('capture_save_button')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('capture_task_error')), findsOneWidget);
    expect(await db.select(db.records).get(), hasLength(4));

    await tester.tap(find.byKey(const Key('capture_task_picker')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('task_picker_none')), findsNothing);
    expect(find.byKey(const ValueKey('task_picker_item-s1')), findsNothing);
    await tester.tap(find.byKey(const ValueKey('task_picker_item-n2')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('capture_task_error')), findsNothing);
    await tester.enterText(find.byKey(const Key('capture_progress_field')), '20');
    await tester.tap(find.byKey(const Key('capture_save_button')));
    await tester.pumpAndSettle();

    final saved = (await db.select(db.records).get()).singleWhere((r) => !r.id.startsWith('r'));
    expect((saved.taskId, saved.progressPct), ('n2', 20.0));
    expect(find.byKey(ValueKey('record-${saved.id}')), findsOneWidget);
  });

  testWidgets('un proyecto visible sin tareas se lista con su descripción y explica por qué no se registra', (
    tester,
  ) async {
    await db.replaceScheduleTasks(
      orgId: 'org-1',
      userId: 'user-1',
      version: 'v1',
      now: DateTime.utc(2026, 12),
      rows: [_task('n1', 'Norte', 'Excavación', 0)],
      visibleProjects: [
        for (final (position, id) in ['Este', 'Norte'].indexed)
          ProjectsCompanion.insert(
            id: id,
            orgId: 'org-1',
            userId: 'user-1',
            name: 'Obra $id',
            code: '',
            description: id == 'Este' ? 'Vía de acceso' : '',
            position: position,
          ),
      ],
    );
    final dependencies = await build();
    final projects = await dependencies.projects.forUser(orgId: 'org-1', userId: 'user-1');
    expect([for (final p in projects) (p.id, p.taskNames.length)], [('Este', 0), ('Norte', 1)]);
    expect(await dependencies.projects.forUser(orgId: 'org-1', userId: 'user-2'), isEmpty);

    await pumpHome(tester, dependencies);
    expect(find.text('Vía de acceso'), findsOneWidget);
    expect(find.text('Sin tareas a tu cargo.'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('project-Este')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('project_needs_task')), findsOneWidget);
    expect(find.byKey(const Key('project_new_record_button')), findsNothing);
  });

  test('la lista del servidor guarda los proyectos; un servidor anterior no los envía', () async {
    Map<String, dynamic> page(String version) => {
      'version': version,
      'changed': true,
      'items': <Object>[],
      'project_items': <Object>[],
    };
    final transport = FakeScheduleTaskTransport()
      ..responses.addAll([
        ScheduleTaskPage.fromJson({
          ...page('v1'),
          'projects': [
            {'id': 'p-1', 'name': 'Obra', 'code': 'O-1', 'description': 'Vía'},
          ],
        }),
        ScheduleTaskPage.fromJson(page('v2')),
      ]);
    final sync = ScheduleTaskSync(
      db: db,
      transport: transport,
      currentUser: () => const UserProfile(id: 'user-1', username: 'a', orgId: 'org-1', roles: []),
    );
    await sync.refresh();
    final row = await db.select(db.projects).getSingle();
    expect((row.id, row.name, row.code, row.description), ('p-1', 'Obra', 'O-1', 'Vía'));
    await sync.refresh();
    expect(await db.select(db.projects).get(), isEmpty);
  });

  testWidgets('con una sola tarea en el proyecto, viene elegida', (tester) async {
    await seed();
    await pumpHome(tester, await build());
    await tester.tap(find.byKey(const ValueKey('project-Sur')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('project_new_record_button')));
    await tester.pumpAndSettle();
    expect(find.text('1.2 Pintura'), findsOneWidget);
    expect(find.byKey(const Key('capture_progress_field')), findsOneWidget);
  });
}
