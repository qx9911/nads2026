import 'package:flutter/material.dart';
import '../services/audit_service.dart';
import '../widgets/top_bar.dart';

class AuditLogPage extends StatefulWidget {
  const AuditLogPage({super.key});

  @override
  State<AuditLogPage> createState() => _AuditLogPageState();
}

class _AuditLogPageState extends State<AuditLogPage> {
  late Future<List<dynamic>> logs;

  @override
  void initState() {
    super.initState();
    logs = AuditService.list();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const TopBar(),
      body: FutureBuilder(
        future: logs,
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final list = snapshot.data!;
          return ListView.separated(
            itemCount: list.length,
            separatorBuilder: (_, __) => const Divider(),
            itemBuilder: (_, i) {
              final l = list[i];
              return ListTile(
                title: Text("${l["actor"]} → ${l["action"]}"),
                subtitle: Text(
                  "${l["target"] ?? ""}\n${l["created_at"]}",
                ),
                isThreeLine: true,
              );
            },
          );
        },
      ),
    );
  }
}
