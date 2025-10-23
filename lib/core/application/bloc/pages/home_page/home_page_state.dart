part of 'home_page_bloc.dart';

@freezed
sealed class HomePageState with _$HomePageState {
  const HomePageState._();

  const factory HomePageState({
    required List<ChatMessageState> chatMessagesState,
    @Default(AsyncData()) AsyncData<LiveSession> liveSessionState,
    @Default(AsyncData()) AsyncData<XFile> attachmentState,
    required ChatSession chatSession,
  }) = _HomePageState;

  factory HomePageState.initial({
    required List<ChatMessageState> chatMessages,
    required ChatSession chatSession,
  }) =>
      HomePageState(chatMessagesState: chatMessages, chatSession: chatSession);
}
