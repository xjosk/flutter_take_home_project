import 'package:dartz/dartz.dart';
import 'package:firebase_ai/firebase_ai.dart';
import 'package:flutter_take_home_project/flutter_take_home_project.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mime/mime.dart';
import 'package:rxdart/transformers.dart';
import 'package:uuid/uuid.dart';

part 'home_page_event.dart';
part 'home_page_state.dart';
part 'home_page_bloc.freezed.dart';

class HomePageBloc extends ListenableBloc<HomePageEvent, HomePageState> {
  final _messageTextBuffer = StringBuffer();
  final _uuid = Uuid();

  HomePageBloc({
    required FilePickerFacade filePickerFacade,
    required AiModelFacade aiModelFacade,
    required Box<ChatMessageHiveModel> chatMessageBox,
  }) : super(
         HomePageState.initial(
           chatMessages: chatMessageBox.values.map((e) => e.toState()).toList(),
           chatSession: aiModelFacade.generativeModel.startChat(),
         ),
       ) {
    on<HomePageEvent>((event, emit) async {
      switch (event) {
        case _GetStreamedContent(:final modelTurn):
          if (modelTurn == null) {
            if (chatMessageBox.values.last.id !=
                state.chatMessagesState.last.id) {
              chatMessageBox.add(state.chatMessagesState.last.toHiveModel());
              _messageTextBuffer.clear();
            }
            break;
          }

          _messageTextBuffer.write(
            modelTurn.parts.cast<TextPart>().map((e) => e.text).join(),
          );

          emit(
            state.copyWith(
              chatMessagesState: state.chatMessagesState.map((chatMessage) {
                if (chatMessage.id == state.chatMessagesState.last.id) {
                  return chatMessage.copyWith(
                    message: _messageTextBuffer.toString(),
                  );
                }
                return chatMessage;
              }).toList(),
            ),
          );

          break;
        case _SendMessage(:final message):
          final attachment = state.attachmentState.value;
          emit(
            state.copyWith(
              chatMessagesState: [
                ...state.chatMessagesState,
                ChatMessageState(
                  id: _uuid.v4(),
                  message: message,
                  name: 'Tú',
                  role: 'user',
                  sending: true,
                  attachment: attachment,
                ),
                if (attachment != null)
                  ChatMessageState(
                    id: _uuid.v4(),
                    message: 'Generando...',
                    name: 'StudyBot',
                    role: 'llm',
                    sending: true,
                  ),
              ],
            ),
          );

          if (attachment != null) {
            try {
              emit(state.copyWith(attachmentState: AsyncData()));

              final content = await state.chatSession.sendMessage(
                Content.multi([
                  if (message.trim().isNotEmpty) TextPart(message),
                  InlineDataPart(
                    attachment.mimeType ?? 'image/png',
                    await attachment.readAsBytes(),
                  ),
                ]),
              );
              add(HomePageEvent.sendMessageResult(result: right(content)));
            } catch (e) {
              add(
                HomePageEvent.sendMessageResult(
                  result: left(UnknownFailure(message: e.toString())),
                ),
              );
            }
          } else {
            try {
              await state.liveSessionState.value?.send(
                input: Content.text(message),
                turnComplete: true,
              );
              add(HomePageEvent.sendStreamedMessageResult(result: right(unit)));
            } catch (e) {
              add(
                HomePageEvent.sendStreamedMessageResult(
                  result: left(UnknownFailure(message: e.toString())),
                ),
              );
            }
          }

          break;
        case _SendStreamedMessageResult(:final result):
          emit(
            state.copyWith(
              chatMessagesState: state.chatMessagesState.map((chatMessage) {
                if (chatMessage.id == state.chatMessagesState.last.id) {
                  return chatMessage.copyWith(
                    sending: false,
                    errored: result.isLeft(),
                  );
                }
                return chatMessage;
              }).toList(),
            ),
          );

          chatMessageBox.add(state.chatMessagesState.last.toHiveModel());

          result.map((_) {
            emit(
              state.copyWith(
                chatMessagesState: [
                  ...state.chatMessagesState,
                  ChatMessageState(
                    id: _uuid.v4(),
                    message: 'Generando...',
                    name: 'StudyBot',
                    role: 'llm',
                  ),
                ],
              ),
            );
          });
          break;
        case _SetLiveSession():
          emit(
            state.copyWith(
              liveSessionState: state.liveSessionState.copyWithLoading(),
            ),
          );
          try {
            final liveSession = await aiModelFacade.liveGenerativeModel
                .connect();
            add(HomePageEvent.liveSessionResult(result: right(liveSession)));
          } catch (e) {
            add(
              HomePageEvent.liveSessionResult(
                result: left(UnknownFailure(message: e.toString())),
              ),
            );
          }
          break;
        case _LiveSessionResult(:final result):
          emit(
            state.copyWith(
              liveSessionState: state.liveSessionState.copyWithData(
                data: result,
              ),
            ),
          );

          result.map((liveSession) {
            state.liveSessionState.value
                ?.receive()
                .map((response) => response.message)
                .whereType<LiveServerContent>()
                .map((liveServerContent) => liveServerContent.modelTurn)
                .listen(
                  (content) => add(HomePageEvent.getStreamedContent(content)),
                )
                .onDone(() => add(HomePageEvent.chatTerminated()));
          });
          break;
        case _GetGalleryImage():
          emit(
            state.copyWith(
              attachmentState: state.attachmentState.copyWithLoading(),
            ),
          );

          final result = await filePickerFacade.pickImage();

          add(HomePageEvent.galleryImageResult(result: result));
          break;
        case _GalleryImageResult(:final result):
          emit(
            state.copyWith(
              attachmentState: state.attachmentState.copyWithData(data: result),
            ),
          );
          break;
        case _RemoveAttachment():
          emit(state.copyWith(attachmentState: AsyncData()));
          break;
        case _SendMessageResult(:final result):
          ChatMessageState userMessage =
              state.chatMessagesState[state.chatMessagesState.length - 2];

          final persistResult = await filePickerFacade.persist(
            userMessage.attachment!,
          );

          persistResult.map((file) {
            userMessage = userMessage.copyWith(attachment: file);
          });

          emit(
            state.copyWith(
              chatMessagesState: state.chatMessagesState.map((chatMessage) {
                if (chatMessage.id == userMessage.id) {
                  return userMessage.copyWith(
                    sending: false,
                    errored: result.isLeft(),
                  );
                }
                return chatMessage;
              }).toList(),
            ),
          );

          chatMessageBox.add(userMessage.toHiveModel());

          result.fold(
            (failure) {
              emit(
                state.copyWith(
                  chatMessagesState: state.chatMessagesState.map((chatMessage) {
                    if (chatMessage.id == state.chatMessagesState.last.id) {
                      return chatMessage.copyWith(
                        message: failure.message,
                        sending: false,
                        errored: true,
                      );
                    }
                    return chatMessage;
                  }).toList(),
                ),
              );
            },
            (generatedContent) async {
              final attachmentResult = await filePickerFacade.persist(
                XFile.fromData(
                  generatedContent.inlineDataParts.first.bytes,
                  mimeType: generatedContent.inlineDataParts.first.mimeType,
                  path:
                      '${DateTime.now().millisecondsSinceEpoch}_${extensionFromMime(generatedContent.inlineDataParts.first.mimeType)}',
                ),
              );

              attachmentResult.fold(
                (failure) {
                  emit(
                    state.copyWith(
                      chatMessagesState: state.chatMessagesState.map((
                        chatMessage,
                      ) {
                        if (chatMessage.id == state.chatMessagesState.last.id) {
                          return chatMessage.copyWith(
                            message: generatedContent.text ?? '',
                            sending: false,
                            errored: true,
                          );
                        }
                        return chatMessage;
                      }).toList(),
                    ),
                  );
                },
                (attachment) {
                  emit(
                    state.copyWith(
                      chatMessagesState: state.chatMessagesState.map((
                        chatMessage,
                      ) {
                        if (chatMessage.id == state.chatMessagesState.last.id) {
                          return chatMessage.copyWith(
                            message: generatedContent.text ?? '',
                            sending: false,
                            attachment: attachment,
                          );
                        }
                        return chatMessage;
                      }).toList(),
                    ),
                  );
                },
              );
            },
          );

          chatMessageBox.add(state.chatMessagesState.last.toHiveModel());
          break;
        default:
          break;
      }
    });

    add(HomePageEvent.setLiveSession());
  }

  void sendMessage(String message) {
    add(HomePageEvent.sendMessage(message));
  }

  void getGalleryImage() {
    add(HomePageEvent.getGalleryImage());
  }

  void removeAttachment() {
    add(HomePageEvent.removeAttachment());
  }
}
