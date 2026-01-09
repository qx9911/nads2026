import 'package:flutter/material.dart';
import '../services/user_service.dart';
import '../services/auth_service.dart';
import '../widgets/top_bar.dart';

class UserManagePage extends StatefulWidget {
  const UserManagePage({super.key});

  @override
  State<UserManagePage> createState() => _UserManagePageState();
}

class _UserManagePageState extends State<UserManagePage> {
  final isAdmin = AuthService.role() == "admin";

  String keyword = "";
  int page = 1;
  final int pageSize = 10;

  late Future<Map<String, dynamic>> result;

  @override
  void initState() {
    super.initState();
    reload();
  }

  void reload() {
    result = UserService.list(
      keyword: keyword,
      page: page,
      pageSize: pageSize,
    );
  }

  void search(String v) {
    keyword = v;
    page = 1;
    setState(reload);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const TopBar(),
      body: Column(
        children: [
          // 🔍 搜尋列
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.search),
                hintText: "Search username / name / email",
              ),
              onChanged: search,
            ),
          ),

          // 📋 列表
          Expanded(
            child: FutureBuilder(
              future: result,
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }

                final items = snapshot.data!["items"] as List;
                final total = snapshot.data!["total"] as int;
                final totalPages = (total / pageSize).ceil();

                return Column(
                  children: [
                    Expanded(
                      child: ListView.separated(
                        itemCount: items.length,
                        separatorBuilder: (_, __) => const Divider(),
                        itemBuilder: (_, i) {
                          final u = items[i];
                          return ListTile(
                            title: Text(
                              "${u["username"]} (${u["name"] ?? ""})",
                            ),
                            subtitle: Text(
                              "${u["email"] ?? ""} ｜ role: ${u["role"]}",
                            ),
                            trailing: isAdmin
                                ? IconButton(
                                    icon: const Icon(Icons.edit),
                                    onPressed: () {
                                      // 延用你上一輪的 openForm
                                    },
                                  )
                                : null,
                          );
                        },
                      ),
                    ),

                    // ⏮⏭ 分頁控制
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          IconButton(
                            onPressed: page > 1
                                ? () {
                                    page--;
                                    setState(reload);
                                  }
                                : null,
                            icon: const Icon(Icons.chevron_left),
                          ),
                          Text("Page $page / $totalPages"),
                          IconButton(
                            onPressed: page < totalPages
                                ? () {
                                    page++;
                                    setState(reload);
                                  }
                                : null,
                            icon: const Icon(Icons.chevron_right),
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
