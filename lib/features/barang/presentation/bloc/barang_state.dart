import 'package:jejakkai/global_libraries.dart';

abstract class BarangState extends Equatable {
  const BarangState();

  @override
  List<Object?> get props => [];
}

class BarangInitialState extends BarangState {}

class BarangLoadingState extends BarangState {}

class BarangLoadedState extends BarangState {
  final List<BarangEntity> allBarang;
  final List<BarangEntity> filteredBarang;
  final String selectedCategory;
  final String searchQuery;

  const BarangLoadedState({
    required this.allBarang,
    required this.filteredBarang,
    this.selectedCategory = 'Semua',
    this.searchQuery = '',
  });

  BarangLoadedState copyWith({
    List<BarangEntity>? allBarang,
    List<BarangEntity>? filteredBarang,
    String? selectedCategory,
    String? searchQuery,
  }) {
    return BarangLoadedState(
      allBarang: allBarang ?? this.allBarang,
      filteredBarang: filteredBarang ?? this.filteredBarang,
      selectedCategory: selectedCategory ?? this.selectedCategory,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }

  @override
  List<Object?> get props => [
    allBarang,
    filteredBarang,
    selectedCategory,
    searchQuery,
  ];
}

class BarangErrorState extends BarangState {
  final String message;
  const BarangErrorState(this.message);

  @override
  List<Object?> get props => [message];
}

class AksiPetugasSuccessState extends BarangState {
  final String message;
  const AksiPetugasSuccessState(this.message);

  @override
  List<Object?> get props => [message];
}
