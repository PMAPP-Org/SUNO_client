// "Mis proyectos" en el inicio: una tarjeta por proyecto con lo que el usuario
// tiene a cargo y su actividad reciente.
import 'package:flutter/material.dart';

import '../../data/local/project_repository.dart';
import '../../l10n/l10n.dart';
import '../../ui/theme/app_icons.dart';
import '../../ui/theme/app_tokens.dart';

class ProjectList extends StatelessWidget {
  const ProjectList({super.key, required this.projects, required this.onOpen});

  final List<ProjectSummary> projects;
  final void Function(ProjectSummary project) onOpen;

  @override
  Widget build(BuildContext context) {
    if (projects.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
        child: Text(context.l10n.homeNoProjects, key: const Key('home_no_projects')),
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final project in projects)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.sm),
            child: Card(
              clipBehavior: Clip.antiAlias,
              child: ListTile(
                key: ValueKey('project-${project.id}'),
                contentPadding: const EdgeInsets.all(AppSpacing.md),
                leading: const Icon(AppIcons.project),
                title: Text(project.name, style: Theme.of(context).textTheme.titleMedium),
                subtitle: ProjectOverview(project: project),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => onOpen(project),
              ),
            ),
          ),
      ],
    );
  }
}

/// Qué tiene a cargo el usuario en el proyecto y cuándo se registró por última vez.
class ProjectOverview extends StatelessWidget {
  const ProjectOverview({super.key, required this.project, this.expanded = false});

  final ProjectSummary project;

  /// La descripción entera, en la pantalla del proyecto.
  final bool expanded;

  /// Tareas que se nombran; el resto queda en el total.
  static const _namedTasks = 3;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final last = project.lastRecordAt;
    final names = project.taskNames.take(_namedTasks).join(', ');
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: AppSpacing.xxs),
        if (project.description.isNotEmpty) ...[
          Text(
            project.description,
            maxLines: expanded ? null : 3,
            overflow: expanded ? null : TextOverflow.ellipsis,
          ),
          const SizedBox(height: AppSpacing.xs),
        ],
        Text(
          names.isEmpty ? l10n.projectNoTasks : l10n.projectTasks(project.taskNames.length, names),
          maxLines: 3,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          last == null
              ? l10n.projectNoRecords
              : l10n.projectRecords(
                  project.records,
                  MaterialLocalizations.of(context).formatShortDate(last.toLocal()),
                ),
          style: Theme.of(context).textTheme.labelMedium,
        ),
      ],
    );
  }
}
