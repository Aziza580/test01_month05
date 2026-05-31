import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:test01_month05/features/base/domain/models/base_article_model.dart';
import 'package:test01_month05/features/base/domain/repo/base_repository.dart';

part 'base_event.dart';
part 'base_state.dart';

class BaseBloc extends Bloc<BaseEvent, BaseState> {
  BaseBloc({required this.baseRepository}) : super(BaseInitial()) {
    on<GetBaseEvent>(_getBaseEvent);
  }
  final BaseRepository baseRepository;

  Future<void> _getBaseEvent(
    GetBaseEvent event,
    Emitter<BaseState> emit,
  ) async {
    emit(BaseLoading());
    try {
      final base = await baseRepository.getBase();
      emit(BaseLoaded(base));
    } catch (e) {
      emit(BaseError(e.toString()));
    }
  }
}
