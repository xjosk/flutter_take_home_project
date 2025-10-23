part of 'home_page_bloc.dart';

@freezed
sealed class HomePageEvent with _$HomePageEvent {
  const factory HomePageEvent.getStreamedContent(Content? modelTurn) =
      _GetStreamedContent;
  const factory HomePageEvent.sendStreamedMessage(String message) =
      _SendStreamedMessage;
  const factory HomePageEvent.sendStreamedMessageResult({
    required Either<Failure, Unit> result,
  }) = _SendStreamedMessageResult;
  const factory HomePageEvent.setLiveSession() = _SetLiveSession;
  const factory HomePageEvent.liveSessionResult({
    required Either<Failure, LiveSession> result,
  }) = _LiveSessionResult;
  const factory HomePageEvent.chatTerminated() = _ChatTerminated;
  const factory HomePageEvent.getGalleryImage() = _GetGalleryImage;
  const factory HomePageEvent.galleryImageResult({
    required Either<Failure, XFile> result,
  }) = _GalleryImageResult;
  const factory HomePageEvent.removeAttachment() = _RemoveAttachment;
  const factory HomePageEvent.sendMessage(String message) = _SendMessage;
  const factory HomePageEvent.sendMessageResult({
    required Either<Failure, GenerateContentResponse> result,
  }) = _SendMessageResult;
}
