import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:a2zlibrary/modules/admins/cubit/admin_cubit_cubit.dart';
import 'package:a2zlibrary/modules/admins/cubit/admin_cubit_state.dart';

class AdminUserScreen extends StatefulWidget {
  const AdminUserScreen({super.key});

  @override
  State<AdminUserScreen> createState() => _AdminUserScreenState();
}

class _AdminUserScreenState extends State<AdminUserScreen>
    with SingleTickerProviderStateMixin {
  final TextEditingController searchController = TextEditingController();
  late TabController tabController;

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    searchController.dispose();
    tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AdminCubit, AdminState>(
      listener: (context, state) {},
      builder: (context, state) {
        var cubit = AdminCubit.get(context);

        if (cubit.user.isEmpty) {
          cubit.getMobileNumbers();
        }

        final search = searchController.text.toLowerCase();

        final users = cubit.user.where((e) {
          return e.type == 'user' &&
              (e.name.toLowerCase().contains(search) ||
                  e.phone.toLowerCase().contains(search));
        }).toList();

        final admins = cubit.user.where((e) {
          return e.type == 'admin' &&
              (e.name.toLowerCase().contains(search) ||
                  e.phone.toLowerCase().contains(search));
        }).toList();

        return Directionality(
          textDirection: TextDirection.rtl,
          child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Column(
              children: [
                const SizedBox(height: 20),

                TextField(
                  controller: searchController,
                  onChanged: (_) => setState(() {}),
                  decoration: InputDecoration(
                    hintText: 'بحث بالاسم أو رقم الهاتف',
                    prefixIcon: const Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),

                const SizedBox(height: 15),

                TabBar(
                  controller: tabController,
                  labelColor: Colors.blue,
                  tabs: const [
                    Tab(text: 'المستخدمين'),
                    Tab(text: 'الأدمن'),
                  ],
                ),

                const SizedBox(height: 10),

                Expanded(
                  child: cubit.user.isEmpty
                      ? const Center(
                    child: CircularProgressIndicator(),
                  )
                      : TabBarView(
                    controller: tabController,
                    children: [
                      _buildUserList(users, cubit),
                      _buildUserList(admins, cubit),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildUserList(List data, AdminCubit cubit) {
    if (data.isEmpty) {
      return const Center(
        child: Text('لا توجد نتائج'),
      );
    }

    return ListView.builder(
      itemCount: data.length,
      itemBuilder: (context, index) {
        final user = data[index];

        return Card(
          color: Colors.white,
          child: ListTile(
            title: Text(user.name.isEmpty ? 'غير معروف' : user.name),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('رقم الهاتف: ${user.phone}'),
                Text(
                  'التخصص: ${user.specialization.isEmpty ? 'غير محدد' : user.specialization}',
                ),
                Text('الرصيد: ${user.point} نقطة'),
              ],
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: const Icon(
                    Icons.edit,
                    color: Colors.blue,
                  ),
                  onPressed: () {
                    TextEditingController nameController =
                    TextEditingController(text: user.name);

                    TextEditingController phoneController =
                    TextEditingController(text: user.phone);

                    TextEditingController passwordController =
                    TextEditingController();

                    showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return AlertDialog(
                          title: const Text('تعديل بيانات المستخدم'),
                          content: SingleChildScrollView(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                TextFormField(
                                  controller: nameController,
                                  decoration: const InputDecoration(
                                    labelText: 'الاسم',
                                  ),
                                ),
                                TextFormField(
                                  controller: phoneController,
                                  decoration: const InputDecoration(
                                    labelText: 'رقم الهاتف',
                                  ),
                                  keyboardType: TextInputType.phone,
                                ),
                                TextFormField(
                                  controller: passwordController,
                                  decoration: const InputDecoration(
                                    labelText: 'كلمة السر',
                                  ),
                                ),
                              ],
                            ),
                          ),
                          actions: [
                            TextButton(
                              onPressed: () {
                                cubit.updateUserData(
                                  index: user.id,
                                  name: nameController.text,
                                  phone: phoneController.text,
                                  password: passwordController.text,
                                );

                                Navigator.pop(context);
                              },
                              child: const Text('حفظ'),
                            ),
                            TextButton(
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              child: const Text('إلغاء'),
                            ),
                          ],
                        );
                      },
                    );
                  },
                ),
                IconButton(
                  icon: const Icon(
                    Icons.refresh,
                    color: Colors.red,
                  ),
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return AlertDialog(
                          title: const Text('تصفير رصيد المستخدم'),
                          content: Text(
                            'هل أنت متأكد من إعادة تعيين رصيد المستخدم ${user.name} ؟',
                          ),
                          actions: [
                            TextButton(
                              onPressed: () {
                                cubit.resetUserPoints(
                                  phoneNumber: user.phone,
                                );
                                Navigator.pop(context);
                              },
                              child: const Text('نعم'),
                            ),
                            TextButton(
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              child: const Text('لا'),
                            ),
                          ],
                        );
                      },
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}