class CollectionState {
  const CollectionState({this.categoryFilter, this.rarityFilter});
  final String? categoryFilter;
  final String? rarityFilter;
  CollectionState copyWith({Object? categoryFilter = _sentinel, Object? rarityFilter = _sentinel}) {
    return CollectionState(
      categoryFilter: categoryFilter == _sentinel ? this.categoryFilter : categoryFilter as String?,
      rarityFilter: rarityFilter == _sentinel ? this.rarityFilter : rarityFilter as String?,
    );
  }
}

const _sentinel = Object();
