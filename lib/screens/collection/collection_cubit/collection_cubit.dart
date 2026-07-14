import 'package:flutter_bloc/flutter_bloc.dart';
import 'collection_state.dart';

class CollectionCubit extends Cubit<CollectionState> {
  CollectionCubit() : super(const CollectionState());
  void setCategoryFilter(String? f) => emit(state.copyWith(categoryFilter: f));
  void setRarityFilter(String? f) => emit(state.copyWith(rarityFilter: f));
}
