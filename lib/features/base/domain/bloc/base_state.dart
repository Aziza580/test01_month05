part of 'base_bloc.dart';

sealed class BaseState extends Equatable {
  const BaseState();
  
  @override
  List<Object> get props => [];
}

final class BaseInitial extends BaseState {}

final class BaseLoading extends BaseState {}

final class BaseLoaded extends BaseState {
  const BaseLoaded(this.base);

  final List<BaseArticleModel> base;

  @override
  List<Object> get props => [base];
}

final class BaseError extends BaseState {
  const BaseError(this.message);

  final String message;

  @override
  List<Object> get props => [message];
}
