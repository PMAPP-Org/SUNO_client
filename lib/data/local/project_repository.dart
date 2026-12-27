// Proyectos del usuario, para la pantalla de inicio. Todo desde la BD local, sin red.
//
// Los que el servidor dice que ve (`Projects`) y, por si falta alguno (un servidor
// anterior no los envía), los de las tareas de las que es responsable. Un registro
// pertenece al proyecto de su tarea; uno sin tarea no tiene proyecto.
import 'package:drift/drift.dart';
import 'package:meta/meta.dart';

import 'database.dart';
import 'schedule_task_repository.dart';

@immutable
class ProjectSummary {
  const ProjectSummary({
    required this.id,
    required this.name,
    required this.taskNames,
    required this.records,
    required this.lastRecordAt,
    this.description = '',
  });

  final String id;
  final String name;

  /// Puede venir vacía.
  final String description;

  /// Las tareas a cargo del usuario, en el orden del cronograma. Sin ninguna no se
  /// puede registrar en el proyecto.
  final List<String> taskNames;

  /// Registros de esas tareas guardados en este teléfono.
  final int records;
  final DateTime? lastRecordAt;
}

class ProjectRepository {
  const ProjectRepository(this.db);

  final AppDatabase db;

  /// Los proyectos de [userId] en [orgId], en el orden en que llegaron.
  Future<List<ProjectSummary>> forUser({required String orgId, required String userId}) async {
    final tasks = await ScheduleTaskRepository(db).forUser(orgId: orgId, userId: userId);
    final visible =
        await (db.select(db.projects)
              ..where((t) => t.orgId.equals(orgId) & t.userId.equals(userId))
              ..orderBy([(t) => OrderingTerm.asc(t.position)]))
            .get();
    final known = {for (final project in visible) project.id: project};
    final byProject = <String, List<ScheduleTaskItem>>{for (final project in visible) project.id: []};
    for (final task in tasks) {
      byProject.putIfAbsent(task.projectId, () => []).add(task);
    }

    final count = db.records.id.count();
    final last = db.records.capturedAt.max();
    final query = db.selectOnly(db.records).join([
      innerJoin(db.scheduleTasks, db.scheduleTasks.id.equalsExp(db.records.taskId), useColumns: false),
    ])
      ..addColumns([db.scheduleTasks.projectId, count, last])
      ..where(
        db.records.orgId.equals(orgId) &
            db.records.deletedAt.isNull() &
            db.scheduleTasks.orgId.equals(orgId) &
            db.scheduleTasks.userId.equals(userId),
      )
      ..groupBy([db.scheduleTasks.projectId]);
    final activity = {for (final row in await query.get()) row.read(db.scheduleTasks.projectId): row};

    return [
      for (final MapEntry(key: id, value: own) in byProject.entries)
        ProjectSummary(
          id: id,
          name: known[id]?.name ?? own.first.projectName,
          description: known[id]?.description.trim() ?? '',
          taskNames: [for (final task in own) task.name],
          records: activity[id]?.read(count) ?? 0,
          lastRecordAt: activity[id]?.read(last),
        ),
    ];
  }
}
