import 'package:bloc/bloc.dart';
import 'package:kutuku_e_commera/features/home/data/models/product_model.dart';
import 'package:kutuku_e_commera/features/home/data/repos/home_repository.dart';
import 'package:kutuku_e_commera/features/home/presentation/manager/bloc/home_event.dart';
import 'package:kutuku_e_commera/features/home/presentation/manager/bloc/home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final HomeRepository homeRepository;
  HomeBloc(this.homeRepository) : super(HomeInitial()) {
    on<FetchHomeDataEvent>((event, emit) async {
      emit(HomeLoadingState());
      try {
        final results = await Future.wait([
          homeRepository.getProducts(),
          homeRepository.getCategories(),
        ]);

        emit(
          HomeSuccessState(
            products: results[0] as List<ProductModel>,
            categories: results[1] as List<String>,
          ),
        );
      } catch (e) {
        emit(HomeErrorState(e.toString()));
      }
    });
  }
}
