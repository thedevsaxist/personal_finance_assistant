import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'loading_provider.g.dart';

@riverpod
class GlobalLoading extends _$GlobalLoading {
  @override
  int build() => 0;

  void start() => state++;
  void stop() {
    if (state > 0) state--;
  }
}
