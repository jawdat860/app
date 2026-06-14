
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:a2zlibrary/modules/admins/cubit/admin_cubit_cubit.dart';
import 'package:a2zlibrary/modules/admins/cubit/admin_cubit_state.dart';
import 'package:a2zlibrary/shared/components/components.dart';
import 'package:a2zlibrary/shared/style/colors.dart';

class AdminOrderScreen extends StatelessWidget {
  const AdminOrderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AdminCubit, AdminState>(
      listener: (context, state) {},
      builder: (context, state) {
        var cubit = AdminCubit.get(context);
        cubit.getMobileNumbers();
        int expandedIndex = -1;

        var replyController = TextEditingController();
        Widget itemOrderBuilder({
          required String message,
          required String name,
          required bool isFiled,
          required bool state,
          required int index,
          required int expandedIndex,
          required int userMessageIndex,
          required bool isExpanded,
        }) {
          Color? color = defaultColor;
          if (isFiled) {
            color = Colors.red;
          } else {
            if (state) {
              color = defaultColor1;
            } else {
              color = defaultColor;
            }
          }
          return Card(
            color: color,
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(25),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              name,
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              message,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          cubit.updateState(
                              userId: cubit
                                  .userListMessagesView![userMessageIndex]
                                  .userId,
                              newState: true,
                              index: index);
                        },
                        child: const Icon(Icons.done_sharp),
                      ),
                      const SizedBox(
                        width: 30,
                      ),
                      InkWell(
                        onTap: () {
                          cubit.changeExpandedState(index: index);
                        },
                        child: const Icon(Icons.error_sharp),
                      ),
                    ],
                  ),
                  if (isExpanded) ...[
                    const SizedBox(
                      height: 15.0,
                    ),
                    defaultTextForm(
                        color: Colors.white,
                        counterColor: Colors.white,
                        focusColor: Colors.white,
                        controller: replyController,
                        type: TextInputType.text,
                        validator: (value) {
                          if (value!.isEmpty) {
                            return 'title must not be empty';
                          }

                          return null;
                        },
                        label: 'Reply',
                        prefix: Icons.message,
                        suffix: Icons.send,
                        suffixPressed: () {
                          cubit
                              .updateState(
                                  userId: cubit
                                      .userListMessagesView![userMessageIndex]
                                      .userId,
                                  newState: false,
                                  isFailed: true,
                                  reply: replyController.text,
                                  index: index)
                              .then((value) {
                            cubit.changeExpandedState(index: expandedIndex);
                          });
                        }),
                  ]
                ],
              ),
            ),
          );
        }

        return Directionality(
          textDirection: TextDirection.rtl,
          child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  BottomNavigationBar(
                      currentIndex: cubit.currentNavIndex,
                      onTap: (index) {
                        cubit.changeCurrentNavIndex(index: index);
                      },
                      elevation: 0,
                      items: const [
                        BottomNavigationBarItem(
                            icon: Icon(Icons.watch_later_outlined),
                            label: "Wait"),
                        BottomNavigationBarItem(
                            icon: Icon(Icons.done_all_outlined), label: "Done"),
                        BottomNavigationBarItem(
                            icon: Icon(Icons.error_outline), label: "Faild"),
                      ]),
                  const SizedBox(
                    height: 20,
                  ),
                  myCondition(
                    condition: true,
                    fallback: const Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          SizedBox(
                            height: 90,
                          ),
                          Icon(Icons.content_paste_off_outlined,
                              color: Colors.grey, size: 40),
                          SizedBox(
                            height: 10,
                          ),
                          Text(
                            "لا يوجد اي طلبات حاليأ",
                            style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Colors.grey),
                          ),
                        ]),
                    builder: ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: cubit.userListMessagesView!.length,
                      itemBuilder: (context, userMessageIndex) {
                        return ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemBuilder: (context, index) {
                            List<int> userMessageIndexList = [];
                            expandedIndex = expandedIndex + 1;
                            cubit.isItemExpanded.add(false);
                            if (!userMessageIndexList.contains(index)) {
                              userMessageIndexList.add(userMessageIndex);
                            }
                            return itemOrderBuilder(
                              expandedIndex: expandedIndex,
                              isExpanded: cubit.isItemExpanded[expandedIndex],
                              message: cubit
                                  .userListMessagesView![userMessageIndex]
                                  .messagesData[index]
                                  .message,
                              isFiled: cubit
                                  .userListMessagesView![userMessageIndex]
                                  .messagesData[index]
                                  .isFailed,
                              state: cubit
                                  .userListMessagesView![userMessageIndex]
                                  .messagesData[index]
                                  .state,
                              name: cubit
                                  .userListMessagesView![userMessageIndex]
                                  .messagesData[index]
                                  .name,
                              index: index,
                              userMessageIndex: userMessageIndex,
                            );
                          },
                          itemCount: cubit
                              .userListMessagesView![userMessageIndex]
                              .messagesData
                              .length,
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
