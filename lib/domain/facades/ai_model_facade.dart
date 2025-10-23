import 'package:firebase_ai/firebase_ai.dart';

abstract class AiModelFacade {
  LiveGenerativeModel get liveGenerativeModel;
  GenerativeModel get generativeModel;
}
