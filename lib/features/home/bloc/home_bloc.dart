import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:study_bloc_project/data/cart_items.dart';
import 'package:study_bloc_project/data/grocery_data.dart';
import 'package:study_bloc_project/data/wishlist_items.dart';
import 'package:study_bloc_project/features/home/models/home_product_data_model.dart';
part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc() : super(HomeInitial()) {
    on<HomeInitialEvent>(
      homeInitialEvent
    );
    on<HomeWishlistButtonClickedEvent>(
      homeWishlistButtonClickedEvent
    );
    on<HomeCartButtonClickedEvent>(
      homeCartButtonClickedEvent
    );
    on<HomeWishlistButtonNavigateEvent>(
      homeWishlistButtonNavigateEvent
    );
    on<HomeCartButtonNavigateEvent>(
      homeCartButtonNavigateEvent
    );
  }


  FutureOr<void> homeInitialEvent(HomeInitialEvent event, Emitter<HomeState> emit) async{
 emit(HomeLoadingState());
 await Future.delayed(Duration(seconds: 3));
 emit(HomeLoadedSuccessState(
     products: GroceryData.groceryProducts.map((e)=>ProductDataModel(
     id: e['id'],
     name: e['name'],
     description:  e['description'],
     price: e['price'],
     imageUrl: e['imageUrl'])).toList()));
  }

  FutureOr<void> homeWishlistButtonClickedEvent(
      HomeWishlistButtonClickedEvent event, Emitter<HomeState> emit){
  print("Wishlist clicked");
  wishlistItems.add(event.clickedProduct);
  emit(HomeProductItemWishlistedActionState());
  }

  FutureOr<void> homeCartButtonClickedEvent(
      HomeCartButtonClickedEvent event, Emitter<HomeState> emit) {
    print("Cart Clicked");
    cartItems.add(event.clickedProduct);
    emit(HomeProductItemCartedActionState());
  }

  FutureOr<void> homeWishlistButtonNavigateEvent(
      HomeWishlistButtonNavigateEvent event, Emitter<HomeState> emit) {
    print("Navigate Wishlist to next page");
    emit(HomeNavigateToWishListActionState());
  }

  FutureOr<void> homeCartButtonNavigateEvent(
      HomeCartButtonNavigateEvent event, Emitter<HomeState> emit) {
    print("Navigate Cart to next page");
    emit(HomeNavigateToCartActionState());
  }


}
