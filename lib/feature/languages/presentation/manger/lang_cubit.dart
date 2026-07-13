import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../data/models/language_model.dart';
import '../../data/repos/lang_repo.dart';

part 'lang_state.dart';

class LangCubit extends Cubit<LangState> {
  final LangRepo langRepo;
  LangCubit({required this.langRepo}) : super(LangInitial());

  List<LanguageModel> _allLanguages = [];
  int _page = 0;
  final int _limit = 15;
  bool _isFetching = false;
  bool _hasReachedMax = false;
  int _totalCount = 0;

  bool _isSearchingMode = false;
  String _currentSearchQuery = '';
  Timer? _debounceTimer;

  Future<void> getLanguages({bool isRefresh = false, bool isSearch = false}) async {
    if (_isFetching || (_hasReachedMax && !isRefresh && !isSearch)) return;
    _isFetching = true;

    if (isRefresh || isSearch) {
      _page = 0;
      _hasReachedMax = false;

      if (isRefresh && !isSearch) {
        _allLanguages.clear();
        emit(LangLoading());
      }
    } else {
      if (_allLanguages.isNotEmpty) {
        emit(LangPaginationLoading(languages: _allLanguages));
      } else {
        emit(LangLoading());
      }
    }

    if (_page == 0) {
      if (_totalCount == 0 || (isRefresh && !isSearch)) {
        final countResult = await langRepo.getLanguagesCount();
        countResult.fold(
              (l) => null,
              (count) => _totalCount = count,
        );
      }
    }

    final result = _isSearchingMode
        ? await langRepo.searchLanguages(
      limit: _limit,
      page: _page,
      query: _currentSearchQuery,
    )
        : await langRepo.getAllLanguages(
      limit: _limit,
      page: _page,
    );

    result.fold(
          (failure) {
        emit(LangError(message: failure.errMessage));
        _isFetching = false;
      },
          (languages) {
        if (_page == 0) {
          _allLanguages = List.from(languages);
        } else {
          _allLanguages.addAll(languages);
        }

        _page++;
        _hasReachedMax = languages.length < _limit;

        emit(LangLoaded(
          languages: List.from(_allLanguages),
          hasReachedMax: _hasReachedMax,
          totalCount: _isSearchingMode?_allLanguages.length:_totalCount,
        ));
        _isFetching = false;
      },
    );
  }

  void searchLanguages(String query) {
    if (_debounceTimer?.isActive ?? false) _debounceTimer!.cancel();

    _debounceTimer = Timer(const Duration(milliseconds: 500), () {
      final trimmedQuery = query.trim();
      if (_currentSearchQuery != trimmedQuery) {
        _currentSearchQuery = trimmedQuery;
        _isSearchingMode = _currentSearchQuery.isNotEmpty;
        getLanguages(isSearch: true);
      }
    });
  }

  Future<void> toggleFavorite(LanguageModel language) async {
    if (language.id == null) return;

    final bool isCurrentlyFav = language.isFavorite ?? false;
    final bool newFavStatus = !isCurrentlyFav;

    if (newFavStatus) {
      await langRepo.addToFavorites(language.id!);
    } else {
      await langRepo.removeFromFavorites(language.id!);
    }

    final index = _allLanguages.indexWhere((l) => l.id == language.id);
    if (index != -1) {
      _allLanguages[index] = _allLanguages[index].copyWith(isFavorite: newFavStatus);
    }

    if (state is LangLoaded) {
      final currentState = state as LangLoaded;
      final updatedDisplayedList = currentState.languages.map((l) {
        if (l.id == language.id) {
          return l.copyWith(isFavorite: newFavStatus);
        }
        return l;
      }).toList();

      emit(LangLoaded(
        languages: updatedDisplayedList,
        hasReachedMax: currentState.hasReachedMax,
        totalCount: currentState.totalCount,
      ));
    } else if (state is LangPaginationLoading) {
      final currentState = state as LangPaginationLoading;
      final updatedDisplayedList = currentState.languages.map((l) {
        if (l.id == language.id) {
          return l.copyWith(isFavorite: newFavStatus);
        }
        return l;
      }).toList();

      emit(LangPaginationLoading(languages: updatedDisplayedList));
    }
  }
}