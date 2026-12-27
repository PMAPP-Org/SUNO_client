// Un proyecto del usuario: sus registros y "Nuevo registro", que queda ligado a
// una tarea de este proyecto.
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/auth/auth_state.dart';
import '../../core/providers.dart';
import '../../core/sync/sync_coordinator.dart';
import '../../data/local/project_repository.dart';
import '../../data/local/record_status_repository.dart';
import '../../l10n/l10n.dart';
import '../../ui/theme/app_icons.dart';
import '../../ui/widgets/app_button.dart';
import '../../ui/widgets/app_page_body.dart';
import '../capture/capture_screen.dart';
import '../home/project_list.dart';
import '../home/record_status_list.dart';
import '../records/record_detail_screen.dart';

class ProjectScreen extends ConsumerStatefulWidget {
  const ProjectScreen({super.key, required this.project});

  final ProjectSummary project;

  @override
  ConsumerState<ProjectScreen> createState() => _ProjectScreenState();
}

class _ProjectScreenState extends ConsumerState<ProjectScreen> {
  static const _pageSize = 50;
  int _limit = _pageSize;

  /// `null` si el proyecto dejó de estar asignado con la pantalla abierta.
  late ProjectSummary? _project = widget.project;
  List<RecordSummary>? _records;
  StreamSubscription<SyncCycleReport>? _cycles;
  StreamSubscription<void>? _drained;

  @override
  void initState() {
    super.initState();
    final dependencies = ref.read(appDependenciesProvider);
    _cycles = dependencies.syncCoordinator.completed.listen((_) => _load());
    _drained = dependencies.uploadScheduler.drained.listen((_) => _load());
    unawaited(_load());
  }

  @override
  void dispose() {
    unawaited(_cycles?.cancel());
    unawaited(_drained?.cancel());
    super.dispose();
  }

  Future<void> _load() async {
    final dependencies = ref.read(appDependenciesProvider);
    final state = dependencies.authController.state;
    if (state is! Authenticated) return;
    final projects = await dependencies.projects.forUser(orgId: state.user.orgId, userId: state.user.id);
    final records = await dependencies.recordStatus.recentRecords(
      orgId: state.user.orgId,
      projectId: widget.project.id,
      limit: _limit,
    );
    if (!mounted) return;
    setState(() {
      _project = projects.where((p) => p.id == widget.project.id).firstOrNull;
      _records = records;
    });
  }

  Future<void> _newRecord() async {
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => CaptureScreen(project: (id: widget.project.id, name: widget.project.name)),
      ),
    );
    if (mounted) await _load();
  }

  Future<void> _openRecord(RecordSummary record) async {
    await Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => RecordDetailScreen(recordId: record.id)),
    );
    if (mounted) await _load();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final project = _project;
    final records = _records;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.projectTitle)),
      body: AppPageBody(
        children: [
          Text(widget.project.name, style: Theme.of(context).textTheme.headlineSmall),
          const AppGap.sm(),
          if (project == null)
            Text(l10n.projectUnavailable, key: const Key('project_unavailable'))
          else ...[
            ProjectOverview(project: project, expanded: true),
            const AppGap.lg(),
            if (project.taskNames.isEmpty)
              Text(l10n.projectNeedsTask, key: const Key('project_needs_task'))
            else
              AppButton(
                key: const Key('project_new_record_button'),
                label: l10n.homeNewRecord,
                icon: AppIcons.record,
                onPressed: _newRecord,
              ),
          ],
          const Divider(),
          Text(l10n.homeRecentRecords, style: Theme.of(context).textTheme.titleMedium),
          if (records == null)
            const Center(child: CircularProgressIndicator())
          else ...[
            RecordStatusList(
              records: records,
              onOpen: _openRecord,
              emptyText: l10n.projectNoRecords,
              showProject: false,
            ),
            if (records.length >= _limit)
              TextButton(
                key: const Key('project_load_more'),
                onPressed: () {
                  _limit += _pageSize;
                  unawaited(_load());
                },
                child: Text(l10n.homeLoadMore),
              ),
          ],
        ],
      ),
    );
  }
}
