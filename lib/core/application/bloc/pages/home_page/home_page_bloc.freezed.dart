// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'home_page_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$HomePageEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomePageEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'HomePageEvent()';
}


}

/// @nodoc
class $HomePageEventCopyWith<$Res>  {
$HomePageEventCopyWith(HomePageEvent _, $Res Function(HomePageEvent) __);
}


/// Adds pattern-matching-related methods to [HomePageEvent].
extension HomePageEventPatterns on HomePageEvent {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _GetStreamedContent value)?  getStreamedContent,TResult Function( _SendStreamedMessage value)?  sendStreamedMessage,TResult Function( _SendStreamedMessageResult value)?  sendStreamedMessageResult,TResult Function( _SetLiveSession value)?  setLiveSession,TResult Function( _LiveSessionResult value)?  liveSessionResult,TResult Function( _ChatTerminated value)?  chatTerminated,TResult Function( _GetGalleryImage value)?  getGalleryImage,TResult Function( _GalleryImageResult value)?  galleryImageResult,TResult Function( _RemoveAttachment value)?  removeAttachment,TResult Function( _SendMessage value)?  sendMessage,TResult Function( _SendMessageResult value)?  sendMessageResult,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GetStreamedContent() when getStreamedContent != null:
return getStreamedContent(_that);case _SendStreamedMessage() when sendStreamedMessage != null:
return sendStreamedMessage(_that);case _SendStreamedMessageResult() when sendStreamedMessageResult != null:
return sendStreamedMessageResult(_that);case _SetLiveSession() when setLiveSession != null:
return setLiveSession(_that);case _LiveSessionResult() when liveSessionResult != null:
return liveSessionResult(_that);case _ChatTerminated() when chatTerminated != null:
return chatTerminated(_that);case _GetGalleryImage() when getGalleryImage != null:
return getGalleryImage(_that);case _GalleryImageResult() when galleryImageResult != null:
return galleryImageResult(_that);case _RemoveAttachment() when removeAttachment != null:
return removeAttachment(_that);case _SendMessage() when sendMessage != null:
return sendMessage(_that);case _SendMessageResult() when sendMessageResult != null:
return sendMessageResult(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _GetStreamedContent value)  getStreamedContent,required TResult Function( _SendStreamedMessage value)  sendStreamedMessage,required TResult Function( _SendStreamedMessageResult value)  sendStreamedMessageResult,required TResult Function( _SetLiveSession value)  setLiveSession,required TResult Function( _LiveSessionResult value)  liveSessionResult,required TResult Function( _ChatTerminated value)  chatTerminated,required TResult Function( _GetGalleryImage value)  getGalleryImage,required TResult Function( _GalleryImageResult value)  galleryImageResult,required TResult Function( _RemoveAttachment value)  removeAttachment,required TResult Function( _SendMessage value)  sendMessage,required TResult Function( _SendMessageResult value)  sendMessageResult,}){
final _that = this;
switch (_that) {
case _GetStreamedContent():
return getStreamedContent(_that);case _SendStreamedMessage():
return sendStreamedMessage(_that);case _SendStreamedMessageResult():
return sendStreamedMessageResult(_that);case _SetLiveSession():
return setLiveSession(_that);case _LiveSessionResult():
return liveSessionResult(_that);case _ChatTerminated():
return chatTerminated(_that);case _GetGalleryImage():
return getGalleryImage(_that);case _GalleryImageResult():
return galleryImageResult(_that);case _RemoveAttachment():
return removeAttachment(_that);case _SendMessage():
return sendMessage(_that);case _SendMessageResult():
return sendMessageResult(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _GetStreamedContent value)?  getStreamedContent,TResult? Function( _SendStreamedMessage value)?  sendStreamedMessage,TResult? Function( _SendStreamedMessageResult value)?  sendStreamedMessageResult,TResult? Function( _SetLiveSession value)?  setLiveSession,TResult? Function( _LiveSessionResult value)?  liveSessionResult,TResult? Function( _ChatTerminated value)?  chatTerminated,TResult? Function( _GetGalleryImage value)?  getGalleryImage,TResult? Function( _GalleryImageResult value)?  galleryImageResult,TResult? Function( _RemoveAttachment value)?  removeAttachment,TResult? Function( _SendMessage value)?  sendMessage,TResult? Function( _SendMessageResult value)?  sendMessageResult,}){
final _that = this;
switch (_that) {
case _GetStreamedContent() when getStreamedContent != null:
return getStreamedContent(_that);case _SendStreamedMessage() when sendStreamedMessage != null:
return sendStreamedMessage(_that);case _SendStreamedMessageResult() when sendStreamedMessageResult != null:
return sendStreamedMessageResult(_that);case _SetLiveSession() when setLiveSession != null:
return setLiveSession(_that);case _LiveSessionResult() when liveSessionResult != null:
return liveSessionResult(_that);case _ChatTerminated() when chatTerminated != null:
return chatTerminated(_that);case _GetGalleryImage() when getGalleryImage != null:
return getGalleryImage(_that);case _GalleryImageResult() when galleryImageResult != null:
return galleryImageResult(_that);case _RemoveAttachment() when removeAttachment != null:
return removeAttachment(_that);case _SendMessage() when sendMessage != null:
return sendMessage(_that);case _SendMessageResult() when sendMessageResult != null:
return sendMessageResult(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( Content? modelTurn)?  getStreamedContent,TResult Function( String message)?  sendStreamedMessage,TResult Function( Either<Failure, Unit> result)?  sendStreamedMessageResult,TResult Function()?  setLiveSession,TResult Function( Either<Failure, LiveSession> result)?  liveSessionResult,TResult Function()?  chatTerminated,TResult Function()?  getGalleryImage,TResult Function( Either<Failure, XFile> result)?  galleryImageResult,TResult Function()?  removeAttachment,TResult Function( String message)?  sendMessage,TResult Function( Either<Failure, GenerateContentResponse> result)?  sendMessageResult,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GetStreamedContent() when getStreamedContent != null:
return getStreamedContent(_that.modelTurn);case _SendStreamedMessage() when sendStreamedMessage != null:
return sendStreamedMessage(_that.message);case _SendStreamedMessageResult() when sendStreamedMessageResult != null:
return sendStreamedMessageResult(_that.result);case _SetLiveSession() when setLiveSession != null:
return setLiveSession();case _LiveSessionResult() when liveSessionResult != null:
return liveSessionResult(_that.result);case _ChatTerminated() when chatTerminated != null:
return chatTerminated();case _GetGalleryImage() when getGalleryImage != null:
return getGalleryImage();case _GalleryImageResult() when galleryImageResult != null:
return galleryImageResult(_that.result);case _RemoveAttachment() when removeAttachment != null:
return removeAttachment();case _SendMessage() when sendMessage != null:
return sendMessage(_that.message);case _SendMessageResult() when sendMessageResult != null:
return sendMessageResult(_that.result);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( Content? modelTurn)  getStreamedContent,required TResult Function( String message)  sendStreamedMessage,required TResult Function( Either<Failure, Unit> result)  sendStreamedMessageResult,required TResult Function()  setLiveSession,required TResult Function( Either<Failure, LiveSession> result)  liveSessionResult,required TResult Function()  chatTerminated,required TResult Function()  getGalleryImage,required TResult Function( Either<Failure, XFile> result)  galleryImageResult,required TResult Function()  removeAttachment,required TResult Function( String message)  sendMessage,required TResult Function( Either<Failure, GenerateContentResponse> result)  sendMessageResult,}) {final _that = this;
switch (_that) {
case _GetStreamedContent():
return getStreamedContent(_that.modelTurn);case _SendStreamedMessage():
return sendStreamedMessage(_that.message);case _SendStreamedMessageResult():
return sendStreamedMessageResult(_that.result);case _SetLiveSession():
return setLiveSession();case _LiveSessionResult():
return liveSessionResult(_that.result);case _ChatTerminated():
return chatTerminated();case _GetGalleryImage():
return getGalleryImage();case _GalleryImageResult():
return galleryImageResult(_that.result);case _RemoveAttachment():
return removeAttachment();case _SendMessage():
return sendMessage(_that.message);case _SendMessageResult():
return sendMessageResult(_that.result);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( Content? modelTurn)?  getStreamedContent,TResult? Function( String message)?  sendStreamedMessage,TResult? Function( Either<Failure, Unit> result)?  sendStreamedMessageResult,TResult? Function()?  setLiveSession,TResult? Function( Either<Failure, LiveSession> result)?  liveSessionResult,TResult? Function()?  chatTerminated,TResult? Function()?  getGalleryImage,TResult? Function( Either<Failure, XFile> result)?  galleryImageResult,TResult? Function()?  removeAttachment,TResult? Function( String message)?  sendMessage,TResult? Function( Either<Failure, GenerateContentResponse> result)?  sendMessageResult,}) {final _that = this;
switch (_that) {
case _GetStreamedContent() when getStreamedContent != null:
return getStreamedContent(_that.modelTurn);case _SendStreamedMessage() when sendStreamedMessage != null:
return sendStreamedMessage(_that.message);case _SendStreamedMessageResult() when sendStreamedMessageResult != null:
return sendStreamedMessageResult(_that.result);case _SetLiveSession() when setLiveSession != null:
return setLiveSession();case _LiveSessionResult() when liveSessionResult != null:
return liveSessionResult(_that.result);case _ChatTerminated() when chatTerminated != null:
return chatTerminated();case _GetGalleryImage() when getGalleryImage != null:
return getGalleryImage();case _GalleryImageResult() when galleryImageResult != null:
return galleryImageResult(_that.result);case _RemoveAttachment() when removeAttachment != null:
return removeAttachment();case _SendMessage() when sendMessage != null:
return sendMessage(_that.message);case _SendMessageResult() when sendMessageResult != null:
return sendMessageResult(_that.result);case _:
  return null;

}
}

}

/// @nodoc


class _GetStreamedContent implements HomePageEvent {
  const _GetStreamedContent(this.modelTurn);
  

 final  Content? modelTurn;

/// Create a copy of HomePageEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GetStreamedContentCopyWith<_GetStreamedContent> get copyWith => __$GetStreamedContentCopyWithImpl<_GetStreamedContent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GetStreamedContent&&(identical(other.modelTurn, modelTurn) || other.modelTurn == modelTurn));
}


@override
int get hashCode => Object.hash(runtimeType,modelTurn);

@override
String toString() {
  return 'HomePageEvent.getStreamedContent(modelTurn: $modelTurn)';
}


}

/// @nodoc
abstract mixin class _$GetStreamedContentCopyWith<$Res> implements $HomePageEventCopyWith<$Res> {
  factory _$GetStreamedContentCopyWith(_GetStreamedContent value, $Res Function(_GetStreamedContent) _then) = __$GetStreamedContentCopyWithImpl;
@useResult
$Res call({
 Content? modelTurn
});




}
/// @nodoc
class __$GetStreamedContentCopyWithImpl<$Res>
    implements _$GetStreamedContentCopyWith<$Res> {
  __$GetStreamedContentCopyWithImpl(this._self, this._then);

  final _GetStreamedContent _self;
  final $Res Function(_GetStreamedContent) _then;

/// Create a copy of HomePageEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? modelTurn = freezed,}) {
  return _then(_GetStreamedContent(
freezed == modelTurn ? _self.modelTurn : modelTurn // ignore: cast_nullable_to_non_nullable
as Content?,
  ));
}


}

/// @nodoc


class _SendStreamedMessage implements HomePageEvent {
  const _SendStreamedMessage(this.message);
  

 final  String message;

/// Create a copy of HomePageEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SendStreamedMessageCopyWith<_SendStreamedMessage> get copyWith => __$SendStreamedMessageCopyWithImpl<_SendStreamedMessage>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SendStreamedMessage&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'HomePageEvent.sendStreamedMessage(message: $message)';
}


}

/// @nodoc
abstract mixin class _$SendStreamedMessageCopyWith<$Res> implements $HomePageEventCopyWith<$Res> {
  factory _$SendStreamedMessageCopyWith(_SendStreamedMessage value, $Res Function(_SendStreamedMessage) _then) = __$SendStreamedMessageCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$SendStreamedMessageCopyWithImpl<$Res>
    implements _$SendStreamedMessageCopyWith<$Res> {
  __$SendStreamedMessageCopyWithImpl(this._self, this._then);

  final _SendStreamedMessage _self;
  final $Res Function(_SendStreamedMessage) _then;

/// Create a copy of HomePageEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_SendStreamedMessage(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _SendStreamedMessageResult implements HomePageEvent {
  const _SendStreamedMessageResult({required this.result});
  

 final  Either<Failure, Unit> result;

/// Create a copy of HomePageEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SendStreamedMessageResultCopyWith<_SendStreamedMessageResult> get copyWith => __$SendStreamedMessageResultCopyWithImpl<_SendStreamedMessageResult>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SendStreamedMessageResult&&(identical(other.result, result) || other.result == result));
}


@override
int get hashCode => Object.hash(runtimeType,result);

@override
String toString() {
  return 'HomePageEvent.sendStreamedMessageResult(result: $result)';
}


}

/// @nodoc
abstract mixin class _$SendStreamedMessageResultCopyWith<$Res> implements $HomePageEventCopyWith<$Res> {
  factory _$SendStreamedMessageResultCopyWith(_SendStreamedMessageResult value, $Res Function(_SendStreamedMessageResult) _then) = __$SendStreamedMessageResultCopyWithImpl;
@useResult
$Res call({
 Either<Failure, Unit> result
});




}
/// @nodoc
class __$SendStreamedMessageResultCopyWithImpl<$Res>
    implements _$SendStreamedMessageResultCopyWith<$Res> {
  __$SendStreamedMessageResultCopyWithImpl(this._self, this._then);

  final _SendStreamedMessageResult _self;
  final $Res Function(_SendStreamedMessageResult) _then;

/// Create a copy of HomePageEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? result = null,}) {
  return _then(_SendStreamedMessageResult(
result: null == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as Either<Failure, Unit>,
  ));
}


}

/// @nodoc


class _SetLiveSession implements HomePageEvent {
  const _SetLiveSession();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SetLiveSession);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'HomePageEvent.setLiveSession()';
}


}




/// @nodoc


class _LiveSessionResult implements HomePageEvent {
  const _LiveSessionResult({required this.result});
  

 final  Either<Failure, LiveSession> result;

/// Create a copy of HomePageEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LiveSessionResultCopyWith<_LiveSessionResult> get copyWith => __$LiveSessionResultCopyWithImpl<_LiveSessionResult>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LiveSessionResult&&(identical(other.result, result) || other.result == result));
}


@override
int get hashCode => Object.hash(runtimeType,result);

@override
String toString() {
  return 'HomePageEvent.liveSessionResult(result: $result)';
}


}

/// @nodoc
abstract mixin class _$LiveSessionResultCopyWith<$Res> implements $HomePageEventCopyWith<$Res> {
  factory _$LiveSessionResultCopyWith(_LiveSessionResult value, $Res Function(_LiveSessionResult) _then) = __$LiveSessionResultCopyWithImpl;
@useResult
$Res call({
 Either<Failure, LiveSession> result
});




}
/// @nodoc
class __$LiveSessionResultCopyWithImpl<$Res>
    implements _$LiveSessionResultCopyWith<$Res> {
  __$LiveSessionResultCopyWithImpl(this._self, this._then);

  final _LiveSessionResult _self;
  final $Res Function(_LiveSessionResult) _then;

/// Create a copy of HomePageEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? result = null,}) {
  return _then(_LiveSessionResult(
result: null == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as Either<Failure, LiveSession>,
  ));
}


}

/// @nodoc


class _ChatTerminated implements HomePageEvent {
  const _ChatTerminated();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChatTerminated);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'HomePageEvent.chatTerminated()';
}


}




/// @nodoc


class _GetGalleryImage implements HomePageEvent {
  const _GetGalleryImage();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GetGalleryImage);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'HomePageEvent.getGalleryImage()';
}


}




/// @nodoc


class _GalleryImageResult implements HomePageEvent {
  const _GalleryImageResult({required this.result});
  

 final  Either<Failure, XFile> result;

/// Create a copy of HomePageEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GalleryImageResultCopyWith<_GalleryImageResult> get copyWith => __$GalleryImageResultCopyWithImpl<_GalleryImageResult>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GalleryImageResult&&(identical(other.result, result) || other.result == result));
}


@override
int get hashCode => Object.hash(runtimeType,result);

@override
String toString() {
  return 'HomePageEvent.galleryImageResult(result: $result)';
}


}

/// @nodoc
abstract mixin class _$GalleryImageResultCopyWith<$Res> implements $HomePageEventCopyWith<$Res> {
  factory _$GalleryImageResultCopyWith(_GalleryImageResult value, $Res Function(_GalleryImageResult) _then) = __$GalleryImageResultCopyWithImpl;
@useResult
$Res call({
 Either<Failure, XFile> result
});




}
/// @nodoc
class __$GalleryImageResultCopyWithImpl<$Res>
    implements _$GalleryImageResultCopyWith<$Res> {
  __$GalleryImageResultCopyWithImpl(this._self, this._then);

  final _GalleryImageResult _self;
  final $Res Function(_GalleryImageResult) _then;

/// Create a copy of HomePageEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? result = null,}) {
  return _then(_GalleryImageResult(
result: null == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as Either<Failure, XFile>,
  ));
}


}

/// @nodoc


class _RemoveAttachment implements HomePageEvent {
  const _RemoveAttachment();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RemoveAttachment);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'HomePageEvent.removeAttachment()';
}


}




/// @nodoc


class _SendMessage implements HomePageEvent {
  const _SendMessage(this.message);
  

 final  String message;

/// Create a copy of HomePageEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SendMessageCopyWith<_SendMessage> get copyWith => __$SendMessageCopyWithImpl<_SendMessage>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SendMessage&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'HomePageEvent.sendMessage(message: $message)';
}


}

/// @nodoc
abstract mixin class _$SendMessageCopyWith<$Res> implements $HomePageEventCopyWith<$Res> {
  factory _$SendMessageCopyWith(_SendMessage value, $Res Function(_SendMessage) _then) = __$SendMessageCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$SendMessageCopyWithImpl<$Res>
    implements _$SendMessageCopyWith<$Res> {
  __$SendMessageCopyWithImpl(this._self, this._then);

  final _SendMessage _self;
  final $Res Function(_SendMessage) _then;

/// Create a copy of HomePageEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_SendMessage(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _SendMessageResult implements HomePageEvent {
  const _SendMessageResult({required this.result});
  

 final  Either<Failure, GenerateContentResponse> result;

/// Create a copy of HomePageEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SendMessageResultCopyWith<_SendMessageResult> get copyWith => __$SendMessageResultCopyWithImpl<_SendMessageResult>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SendMessageResult&&(identical(other.result, result) || other.result == result));
}


@override
int get hashCode => Object.hash(runtimeType,result);

@override
String toString() {
  return 'HomePageEvent.sendMessageResult(result: $result)';
}


}

/// @nodoc
abstract mixin class _$SendMessageResultCopyWith<$Res> implements $HomePageEventCopyWith<$Res> {
  factory _$SendMessageResultCopyWith(_SendMessageResult value, $Res Function(_SendMessageResult) _then) = __$SendMessageResultCopyWithImpl;
@useResult
$Res call({
 Either<Failure, GenerateContentResponse> result
});




}
/// @nodoc
class __$SendMessageResultCopyWithImpl<$Res>
    implements _$SendMessageResultCopyWith<$Res> {
  __$SendMessageResultCopyWithImpl(this._self, this._then);

  final _SendMessageResult _self;
  final $Res Function(_SendMessageResult) _then;

/// Create a copy of HomePageEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? result = null,}) {
  return _then(_SendMessageResult(
result: null == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as Either<Failure, GenerateContentResponse>,
  ));
}


}

/// @nodoc
mixin _$HomePageState {

 List<ChatMessageState> get chatMessagesState; AsyncData<LiveSession> get liveSessionState; AsyncData<XFile> get attachmentState; ChatSession get chatSession;
/// Create a copy of HomePageState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomePageStateCopyWith<HomePageState> get copyWith => _$HomePageStateCopyWithImpl<HomePageState>(this as HomePageState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomePageState&&const DeepCollectionEquality().equals(other.chatMessagesState, chatMessagesState)&&(identical(other.liveSessionState, liveSessionState) || other.liveSessionState == liveSessionState)&&(identical(other.attachmentState, attachmentState) || other.attachmentState == attachmentState)&&(identical(other.chatSession, chatSession) || other.chatSession == chatSession));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(chatMessagesState),liveSessionState,attachmentState,chatSession);

@override
String toString() {
  return 'HomePageState(chatMessagesState: $chatMessagesState, liveSessionState: $liveSessionState, attachmentState: $attachmentState, chatSession: $chatSession)';
}


}

/// @nodoc
abstract mixin class $HomePageStateCopyWith<$Res>  {
  factory $HomePageStateCopyWith(HomePageState value, $Res Function(HomePageState) _then) = _$HomePageStateCopyWithImpl;
@useResult
$Res call({
 List<ChatMessageState> chatMessagesState, AsyncData<LiveSession> liveSessionState, AsyncData<XFile> attachmentState, ChatSession chatSession
});




}
/// @nodoc
class _$HomePageStateCopyWithImpl<$Res>
    implements $HomePageStateCopyWith<$Res> {
  _$HomePageStateCopyWithImpl(this._self, this._then);

  final HomePageState _self;
  final $Res Function(HomePageState) _then;

/// Create a copy of HomePageState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? chatMessagesState = null,Object? liveSessionState = null,Object? attachmentState = null,Object? chatSession = null,}) {
  return _then(_self.copyWith(
chatMessagesState: null == chatMessagesState ? _self.chatMessagesState : chatMessagesState // ignore: cast_nullable_to_non_nullable
as List<ChatMessageState>,liveSessionState: null == liveSessionState ? _self.liveSessionState : liveSessionState // ignore: cast_nullable_to_non_nullable
as AsyncData<LiveSession>,attachmentState: null == attachmentState ? _self.attachmentState : attachmentState // ignore: cast_nullable_to_non_nullable
as AsyncData<XFile>,chatSession: null == chatSession ? _self.chatSession : chatSession // ignore: cast_nullable_to_non_nullable
as ChatSession,
  ));
}

}


/// Adds pattern-matching-related methods to [HomePageState].
extension HomePageStatePatterns on HomePageState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HomePageState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HomePageState() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HomePageState value)  $default,){
final _that = this;
switch (_that) {
case _HomePageState():
return $default(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HomePageState value)?  $default,){
final _that = this;
switch (_that) {
case _HomePageState() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<ChatMessageState> chatMessagesState,  AsyncData<LiveSession> liveSessionState,  AsyncData<XFile> attachmentState,  ChatSession chatSession)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HomePageState() when $default != null:
return $default(_that.chatMessagesState,_that.liveSessionState,_that.attachmentState,_that.chatSession);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<ChatMessageState> chatMessagesState,  AsyncData<LiveSession> liveSessionState,  AsyncData<XFile> attachmentState,  ChatSession chatSession)  $default,) {final _that = this;
switch (_that) {
case _HomePageState():
return $default(_that.chatMessagesState,_that.liveSessionState,_that.attachmentState,_that.chatSession);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<ChatMessageState> chatMessagesState,  AsyncData<LiveSession> liveSessionState,  AsyncData<XFile> attachmentState,  ChatSession chatSession)?  $default,) {final _that = this;
switch (_that) {
case _HomePageState() when $default != null:
return $default(_that.chatMessagesState,_that.liveSessionState,_that.attachmentState,_that.chatSession);case _:
  return null;

}
}

}

/// @nodoc


class _HomePageState extends HomePageState {
  const _HomePageState({required final  List<ChatMessageState> chatMessagesState, this.liveSessionState = const AsyncData(), this.attachmentState = const AsyncData(), required this.chatSession}): _chatMessagesState = chatMessagesState,super._();
  

 final  List<ChatMessageState> _chatMessagesState;
@override List<ChatMessageState> get chatMessagesState {
  if (_chatMessagesState is EqualUnmodifiableListView) return _chatMessagesState;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_chatMessagesState);
}

@override@JsonKey() final  AsyncData<LiveSession> liveSessionState;
@override@JsonKey() final  AsyncData<XFile> attachmentState;
@override final  ChatSession chatSession;

/// Create a copy of HomePageState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HomePageStateCopyWith<_HomePageState> get copyWith => __$HomePageStateCopyWithImpl<_HomePageState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HomePageState&&const DeepCollectionEquality().equals(other._chatMessagesState, _chatMessagesState)&&(identical(other.liveSessionState, liveSessionState) || other.liveSessionState == liveSessionState)&&(identical(other.attachmentState, attachmentState) || other.attachmentState == attachmentState)&&(identical(other.chatSession, chatSession) || other.chatSession == chatSession));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_chatMessagesState),liveSessionState,attachmentState,chatSession);

@override
String toString() {
  return 'HomePageState(chatMessagesState: $chatMessagesState, liveSessionState: $liveSessionState, attachmentState: $attachmentState, chatSession: $chatSession)';
}


}

/// @nodoc
abstract mixin class _$HomePageStateCopyWith<$Res> implements $HomePageStateCopyWith<$Res> {
  factory _$HomePageStateCopyWith(_HomePageState value, $Res Function(_HomePageState) _then) = __$HomePageStateCopyWithImpl;
@override @useResult
$Res call({
 List<ChatMessageState> chatMessagesState, AsyncData<LiveSession> liveSessionState, AsyncData<XFile> attachmentState, ChatSession chatSession
});




}
/// @nodoc
class __$HomePageStateCopyWithImpl<$Res>
    implements _$HomePageStateCopyWith<$Res> {
  __$HomePageStateCopyWithImpl(this._self, this._then);

  final _HomePageState _self;
  final $Res Function(_HomePageState) _then;

/// Create a copy of HomePageState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? chatMessagesState = null,Object? liveSessionState = null,Object? attachmentState = null,Object? chatSession = null,}) {
  return _then(_HomePageState(
chatMessagesState: null == chatMessagesState ? _self._chatMessagesState : chatMessagesState // ignore: cast_nullable_to_non_nullable
as List<ChatMessageState>,liveSessionState: null == liveSessionState ? _self.liveSessionState : liveSessionState // ignore: cast_nullable_to_non_nullable
as AsyncData<LiveSession>,attachmentState: null == attachmentState ? _self.attachmentState : attachmentState // ignore: cast_nullable_to_non_nullable
as AsyncData<XFile>,chatSession: null == chatSession ? _self.chatSession : chatSession // ignore: cast_nullable_to_non_nullable
as ChatSession,
  ));
}


}

// dart format on
