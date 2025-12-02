part of 'wishlist_bloc.dart';

@immutable
abstract class WishlistState {}

final class WishlistInitial extends WishlistState {}

class WishlistActionState extends WishlistState{}


class WishlistSuccessState extends WishlistState{
  final List<ProductDataModel> wishlistItems;

  WishlistSuccessState({required this.wishlistItems});
}

class WishlistRemovedActionState extends WishlistActionState{

}