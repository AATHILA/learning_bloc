import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:study_bloc_project/features/cart/ui/cart.dart';
import 'package:study_bloc_project/features/home/bloc/home_bloc.dart';
import 'package:study_bloc_project/features/home/ui/product_tile_widget.dart';

import '../../wishlist/ui/wishlist.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  void initState(){
    homeBloc.add(HomeInitialEvent());
    super.initState();
  }
  final HomeBloc homeBloc = HomeBloc();
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<HomeBloc, HomeState>(
      bloc: homeBloc,
      listenWhen: (previous,current) => current is HomeActionState,
      buildWhen: (previous,current) => current is !HomeActionState,
      listener: (context, state) {
        if(state is HomeNavigateToCartActionState){
          Navigator.push(context, MaterialPageRoute(builder: (context)=>Cart()));
        }
        else if(state is HomeNavigateToWishListActionState){
          Navigator.push(context, MaterialPageRoute(builder: (context)=>Wishlist()));
        }
        else if (state is HomeProductItemWishlistedActionState){
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Item Wishlisted")));
        }
        else if (state is HomeProductItemCartedActionState){
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Item Carted")));
        }
      },
      builder: (context, state) {
        switch (state.runtimeType){
          case HomeLoadingState:
            return Scaffold(
              body: Center(
                  child: CircularProgressIndicator()),
            );
          case HomeLoadedSuccessState:
            final successState=state as HomeLoadedSuccessState;
            return Scaffold(
              appBar: AppBar(title: Text("Grocery App"),
                centerTitle: true,
                backgroundColor: Colors.teal,
                foregroundColor: Colors.white,
                actions: [
                  IconButton(onPressed: () {
                    homeBloc.add(HomeWishlistButtonNavigateEvent());
                  }, icon: Icon(Icons.favorite_border)),
                  IconButton(onPressed: () {
                    homeBloc.add(HomeCartButtonNavigateEvent());
                  }, icon: Icon(Icons.shopping_bag_outlined))
                ],
              ),
              body: ListView.builder(
                itemCount: successState.products.length,
                  itemBuilder: (context,index){
                return ProductTileWidget(
                    homeBloc: homeBloc,
                    productDataModel:successState.products[index]);
              }),

            );
          case HomeErrorState:
            return Scaffold(
              body: Center(
                child: Text("Error"),
              ),
            );
          default:
            return SizedBox();
        }

      },
    );
  }
}

