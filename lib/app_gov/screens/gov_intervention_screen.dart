import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/shared_widgets.dart';
import '../../models/matcha_models.dart';
import '../../state/matcha_controller.dart';

class GovInterventionScreen extends ConsumerStatefulWidget {
  const GovInterventionScreen({super.key});

  @override
  ConsumerState<GovInterventionScreen> createState() =>
      _GovInterventionScreenState();
}

class _GovInterventionScreenState extends ConsumerState<GovInterventionScreen> {
  int? _sortColumnIndex;
  bool _sortAscending = false;
  String _priorityFilter = '全部';

  @override
  Widget build(BuildContext context) {
    final MatchaAppState state = ref.watch(matchaControllerProvider);
    final MatchaController controller = ref.read(
      matchaControllerProvider.notifier,
    );
    final List<InterventionCase> cases = _sortedAndFiltered(
      state.interventionCases,
    );
    final InterventionCase? selectedCase = _findCaseById(
      state.interventionCases,
      state.expandedCaseId,
    );

    return ListView(
      padding: const EdgeInsets.all(12),
      children: <Widget>[
        const Padding(
          padding: EdgeInsets.only(bottom: 10),
          child: Text(
            '介入列表',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800),
          ),
        ),
        SectionCard(
          margin: const EdgeInsets.only(bottom: 12),
          child: Column(
            children: <Widget>[
              const TextField(
                decoration: InputDecoration(
                  hintText: '搜尋姓名、需求...',
                  prefixIcon: Icon(Icons.search),
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: <Widget>[
                  const Text(
                    '優先級：',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(width: 8),
                  ...<String>['全部', '急', '高', '中'].map(
                    (String value) => Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChoiceChip(
                        label: Text(value),
                        selected: _priorityFilter == value,
                        onSelected: (_) => setState(() {
                          _priorityFilter = value;
                        }),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        SectionCard(
          margin: const EdgeInsets.only(bottom: 12),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: DataTable(
              sortAscending: _sortAscending,
              sortColumnIndex: _sortColumnIndex,
              columns: <DataColumn>[
                const DataColumn(label: Text('使用者')),
                const DataColumn(label: Text('介入原因')),
                DataColumn(
                  label: const Text('優先'),
                  onSort: (int index, bool ascending) {
                    setState(() {
                      _sortColumnIndex = index;
                      _sortAscending = ascending;
                    });
                  },
                ),
                const DataColumn(label: Text('相關資源')),
                DataColumn(
                  label: const Text('檔案完整度'),
                  onSort: (int index, bool ascending) {
                    setState(() {
                      _sortColumnIndex = index;
                      _sortAscending = ascending;
                    });
                  },
                ),
                const DataColumn(label: Text('等待天數')),
                const DataColumn(label: Text('承辦人')),
                const DataColumn(label: Text('操作')),
              ],
              rows: cases
                  .map(
                    (InterventionCase item) => DataRow(
                      selected: state.expandedCaseId == item.id,
                      onSelectChanged: (_) => controller.selectCase(item.id),
                      cells: <DataCell>[
                        DataCell(Text(item.userName)),
                        DataCell(TagPill(label: item.interventionReason)),
                        DataCell(PriorityBadge(priority: item.priority)),
                        DataCell(
                          Wrap(
                            spacing: 6,
                            children: item.relatedResources
                                .map(
                                  (String resource) => TagPill(label: resource),
                                )
                                .toList(growable: false),
                          ),
                        ),
                        DataCell(
                          SizedBox(
                            width: 120,
                            child: LabelledProgressBar(
                              label: '',
                              value: item.profileCompleteness,
                              valueLabel:
                                  '${(item.profileCompleteness * 100).round()}%',
                            ),
                          ),
                        ),
                        DataCell(Text('${item.waitingDays}天')),
                        DataCell(Text(item.assignee ?? '—')),
                        DataCell(
                          OutlinedButton(
                            onPressed: () => controller.selectCase(item.id),
                            child: Text(item.status == '待處理' ? '介入' : '查看'),
                          ),
                        ),
                      ],
                    ),
                  )
                  .toList(growable: false),
            ),
          ),
        ),
        if (selectedCase != null)
          SectionCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  '個案摘要 - ${selectedCase.userName}',
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 18,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  selectedCase.userBackground,
                  style: const TextStyle(color: Colors.black87),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Agent 記錄',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 6),
                ...selectedCase.agentLogs.map(
                  (String log) => Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Text('• $log'),
                  ),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: <Widget>[
                    FilledButton.tonal(
                      onPressed: () {
                        controller.assignCase(selectedCase.id, officer: '王承辦');
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('已指派王承辦。')),
                        );
                      },
                      child: const Text('指派承辦人'),
                    ),
                    OutlinedButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('備註功能於 Demo 中略過。')),
                        );
                      },
                      child: const Text('備註'),
                    ),
                    FilledButton(
                      onPressed: () {
                        controller.markCaseDone(selectedCase.id);
                        ScaffoldMessenger.of(
                          context,
                        ).showSnackBar(const SnackBar(content: Text('已標記完成。')));
                      },
                      child: const Text('標記完成'),
                    ),
                  ],
                ),
              ],
            ),
          ),
      ],
    );
  }

  List<InterventionCase> _sortedAndFiltered(List<InterventionCase> source) {
    final List<InterventionCase> filtered = source
        .where(
          (InterventionCase item) =>
              _priorityFilter == '全部' || item.priority == _priorityFilter,
        )
        .toList(growable: false);

    final List<InterventionCase> list = List<InterventionCase>.from(filtered);

    if (_sortColumnIndex == 2) {
      const Map<String, int> priorityWeight = <String, int>{
        '急': 3,
        '高': 2,
        '中': 1,
      };
      list.sort((InterventionCase a, InterventionCase b) {
        final int left = priorityWeight[a.priority] ?? 0;
        final int right = priorityWeight[b.priority] ?? 0;
        return _sortAscending ? left.compareTo(right) : right.compareTo(left);
      });
    } else if (_sortColumnIndex == 4) {
      list.sort((InterventionCase a, InterventionCase b) {
        return _sortAscending
            ? a.profileCompleteness.compareTo(b.profileCompleteness)
            : b.profileCompleteness.compareTo(a.profileCompleteness);
      });
    }

    return list;
  }

  InterventionCase? _findCaseById(List<InterventionCase> source, String? id) {
    if (id == null) {
      return null;
    }
    for (final InterventionCase item in source) {
      if (item.id == id) {
        return item;
      }
    }
    return null;
  }
}
