import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_take_home_project/flutter_take_home_project.dart';
import 'package:markdown/markdown.dart' hide Text;
import 'package:flutter_html/flutter_html.dart';
import 'package:gap/gap.dart';

@RoutePage()
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _scrollController = ScrollController();

  late final HomePageBloc _pageBloc;

  final _controller = TextEditingController();

  @override
  void initState() {
    _pageBloc = HomePageBloc(
      chatMessageBox: getIt(),
      aiModelFacade: getIt(),
      filePickerFacade: getIt(),
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.book_outlined, color: AppColors.primary),
        title: Text('StudyBot 📚', style: context.textTheme.titleSmall),
      ),
      body: BlocProvider(
        create: (context) => _pageBloc,
        child: BlocEventListener<HomePageBloc, HomePageEvent>(
          onEvent: (context, event) {
            event.whenOrNull(
              chatTerminated: () {
                context.replaceRoute(ChatClosedRoute());
              },
            );
          },
          child: BlocBuilder<HomePageBloc, HomePageState>(
            builder: (context, state) {
              return AsyncDataBuilder(
                data: state.liveSessionState,
                onData: (_, __) {
                  return Column(
                    children: [
                      Expanded(
                        child: BlocBuilder<HomePageBloc, HomePageState>(
                          builder: (context, state) {
                            final messages = state.chatMessagesState;

                            return ListView.separated(
                              padding: EdgeInsets.all(16),
                              separatorBuilder: (context, index) {
                                return Gap(16);
                              },
                              reverse: true,
                              controller: _scrollController,
                              itemCount: messages.length,
                              itemBuilder: (_, index) {
                                final reversedMessages = messages.reversed
                                    .toList();
                                final chatMessageModel =
                                    reversedMessages[index];

                                final avatar = Container(
                                  height: 40,
                                  width: 40,
                                  decoration: BoxDecoration(
                                    color: Colors.cyan,
                                    shape: BoxShape.circle,
                                    image: DecorationImage(
                                      image:
                                          (chatMessageModel.role == 'llm'
                                                  ? Assets.graphics.images.robot
                                                  : Assets
                                                        .graphics
                                                        .images
                                                        .persona)
                                              .provider(),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                );

                                return Row(
                                  spacing: 4,
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    if (chatMessageModel.role == 'llm') avatar,
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            chatMessageModel.role == 'llm'
                                            ? CrossAxisAlignment.start
                                            : CrossAxisAlignment.end,
                                        children: [
                                          Text(chatMessageModel.name),
                                          Container(
                                            padding: EdgeInsets.symmetric(
                                              horizontal: 10,
                                            ),
                                            decoration: BoxDecoration(
                                              borderRadius: BorderRadius.only(
                                                topLeft: Radius.circular(16),
                                                topRight: Radius.circular(16),
                                                bottomLeft: Radius.circular(
                                                  chatMessageModel.role == 'llm'
                                                      ? 0
                                                      : 16,
                                                ),
                                                bottomRight: Radius.circular(
                                                  chatMessageModel.role ==
                                                          'user'
                                                      ? 0
                                                      : 16,
                                                ),
                                              ),
                                              color:
                                                  chatMessageModel.role ==
                                                      'user'
                                                  ? AppColors.primary
                                                  : AppColors.grey,
                                            ),
                                            child: Column(
                                              crossAxisAlignment:
                                                  chatMessageModel.role ==
                                                      'user'
                                                  ? CrossAxisAlignment.end
                                                  : CrossAxisAlignment.start,
                                              children: [
                                                if (chatMessageModel
                                                        .attachment !=
                                                    null)
                                                  Padding(
                                                    padding:
                                                        const EdgeInsets.only(
                                                          top: 16,
                                                        ),
                                                    child: Image.file(
                                                      File(
                                                        chatMessageModel
                                                            .attachment!
                                                            .path,
                                                      ),
                                                      fit: BoxFit.cover,
                                                    ),
                                                  ),
                                                DefaultTextStyle(
                                                  style: context
                                                      .textTheme
                                                      .bodyMedium!
                                                      .copyWith(
                                                        color:
                                                            chatMessageModel
                                                                    .role ==
                                                                'user'
                                                            ? Colors.white
                                                            : Colors.black,
                                                      ),
                                                  child: Html(
                                                    shrinkWrap: true,
                                                    data: markdownToHtml(
                                                      chatMessageModel.message,
                                                    ),
                                                    onLinkTap:
                                                        (
                                                          url,
                                                          attributes,
                                                          element,
                                                        ) {
                                                          print(url);
                                                        },
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    if (chatMessageModel.role == 'user') avatar,
                                  ],
                                );
                              },
                            );
                          },
                        ),
                      ),
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          border: Border(top: BorderSide(color: Colors.grey)),
                        ),
                        padding: EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            AsyncDataBuilder(
                              data: state.attachmentState,
                              onData: (_, attachment) {
                                return SizedBox(
                                  width: 50,
                                  height: 50,
                                  child: Stack(
                                    children: [
                                      Align(
                                        alignment: Alignment.bottomLeft,
                                        child: SizedBox.square(
                                          dimension: 45,
                                          child: Image.file(
                                            File(attachment.path),
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      ),
                                      Align(
                                        alignment: Alignment.topRight,
                                        child: Material(
                                          color: Colors.transparent,
                                          child: InkWell(
                                            onTap: () {
                                              _pageBloc.removeAttachment();
                                            },
                                            child: Ink(
                                              height: 20,
                                              width: 20,
                                              decoration: BoxDecoration(
                                                color: AppColors.primary,
                                                shape: BoxShape.circle,
                                              ),
                                              child: Center(
                                                child: Icon(
                                                  Icons.close,
                                                  color: Colors.white,
                                                  size: 15,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              },
                              onLoading: (_, __) => Align(
                                alignment: Alignment.centerLeft,
                                child: CircularProgressIndicator(),
                              ),
                            ),
                            Row(
                              spacing: 8,
                              children: [
                                IconButton.filled(
                                  color: AppColors.primary,
                                  onPressed: () {
                                    _pageBloc.getGalleryImage();
                                  },
                                  icon: Icon(
                                    Icons.attachment,
                                    color: Colors.white,
                                  ),
                                ),
                                Expanded(
                                  child: TextField(
                                    controller: _controller,
                                    decoration: InputDecoration(
                                      hint: Text('Escribe tu pregunta...'),
                                    ),
                                  ),
                                ),
                                ValueListenableBuilder(
                                  valueListenable: _controller,
                                  builder: (_, controller, __) {
                                    return IconButton.filled(
                                      color: AppColors.primary,
                                      onPressed:
                                          controller.text.trim().isEmpty &&
                                              state.attachmentState.value ==
                                                  null
                                          ? null
                                          : () {
                                              _pageBloc.sendMessage(
                                                _controller.text,
                                              );
                                              _controller.clear();
                                            },
                                      icon: Icon(
                                        Icons.arrow_forward,
                                        color: Colors.white,
                                      ),
                                    );
                                  },
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  );
                },
                onLoading: (_, __) =>
                    Center(child: CircularProgressIndicator()),
              );
            },
          ),
        ),
      ),
    );
  }
}
