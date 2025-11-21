import 'package:data_flows_dev_test/features/mall/data/apis/products_api.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/apiState.dart';
import '../../../core/constants/textStyles.dart';

class MallScreen extends ConsumerStatefulWidget {
  const MallScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<MallScreen> createState() => _MallScreenState();
}

class _MallScreenState extends ConsumerState<MallScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(productApisProvider.notifier).getProducts();
    });
  }

  @override
  Widget build(BuildContext context) {
    final productsState = ref.watch(productApisProvider);

    return SafeArea(child: Scaffold(
      backgroundColor: Color(0xfff4f4f4),
      body: productsState.statusState == ApiState.loading
          ? const Center(child: CircularProgressIndicator())
          : productsState.statusState == ApiState.error
          ? Center(child: Text('Error: ${productsState.error}'))
          : SingleChildScrollView(
              child: Column(
                children: [
                  Container(
                    width: double.infinity,
                    height: 50,
                    color:Color(0xfffefefe),
                    padding: EdgeInsets.symmetric(vertical: 10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          'assets/images/Icon - Arrow.png',
                          width: 15,
                          height: 15,
                          fit: BoxFit.cover,
                        ),
                        SizedBox(width: 10),
                        SizedBox(
                          width: 300.0,
                          height: 50,
                          child: TextField(
                            textAlignVertical: TextAlignVertical.center,
                            decoration: InputDecoration(
                              hintText: 'Search Salon',
                              border: OutlineInputBorder(
                                borderSide: BorderSide(
                                  width: 0,
                                  style: BorderStyle.none,
                                ),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              filled: true,
                              fillColor: Colors.white,
                              prefixIcon: Padding(
                                padding: const EdgeInsets.only(right: 10.0),child: Image.asset(
                                'assets/images/Icon - Search.png',
                                width: 20,
                                height: 20,
                              ),),
                              suffixIcon: Image.asset(
                                'assets/images/Icon - Filter.png',
                                width: 20,
                                height: 20,
                              ),
                              suffixIconConstraints: BoxConstraints(maxWidth: 20, maxHeight: 20),
                              prefixIconConstraints: BoxConstraints(maxWidth: 30, maxHeight: 30),
                              contentPadding: EdgeInsets.symmetric(
                                vertical: 0,
                                horizontal: 15,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 10),
                  if (productsState.data != null &&
                      productsState.data!.isNotEmpty)
                    ListView.builder(
                      shrinkWrap: true, // Add this
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: ((productsState.data?.length ?? 0) / 2).ceil(),
                      itemBuilder: (context, index) {
                        //final product = productsState.data![index];

                        return Padding(
                          padding: EdgeInsetsGeometry.only(bottom: 10),
                          child: Row(
                            mainAxisAlignment: .center,
                            children: [
                              Container(
                                width: MediaQuery.of(context).size.width * 0.45,
                                height: 340,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  color: Colors.white,
                                ),
                                child: Column(
                                  crossAxisAlignment: .start,
                                  children: [
                                    Image.asset(
                                      productsState.data![index * 2].imageUrl,
                                      fit: BoxFit.cover,
                                    ),
                                    SizedBox(height: 5),
                                    Padding(
                                      padding: EdgeInsetsGeometry.symmetric(
                                        horizontal: 10,
                                        vertical: 5,
                                      ),
                                      child: Text(
                                        productsState.data![index * 2].title,
                                        style: appTextStyles.prodTitle,
                                      ),
                                    ),
                                    Padding(
                                      padding: EdgeInsetsGeometry.symmetric(
                                        horizontal: 10,
                                        vertical: 5,
                                      ),
                                      child: Text(
                                        productsState
                                            .data![index * 2]
                                            .description,
                                        style: appTextStyles.prodDesc,
                                      ),
                                    ),
                                    if (productsState.data![index * 2].discount)
                                      Padding(
                                        padding: EdgeInsetsGeometry.symmetric(
                                          horizontal: 10,
                                          vertical: 5,
                                        ),
                                        child: Column(
                                          children: [
                                            Text(
                                              'RM ${(productsState.data![index * 2].price).toStringAsFixed(2)}',
                                              style: appTextStyles
                                                  .prodPriceDiscount
                                                  .copyWith(
                                                    decoration: TextDecoration
                                                        .lineThrough,
                                                  ),
                                            ),
                                            SizedBox(height: 10),
                                            Text(
                                              'RM ${(productsState.data![index * 2].price * productsState.data![index * 2].discount_percent / 100).toStringAsFixed(2)}',
                                              style: appTextStyles.prodPrice,
                                            ),
                                          ],
                                        ),
                                      )
                                    else
                                      Padding(
                                        padding: EdgeInsetsGeometry.symmetric(
                                          horizontal: 10,
                                          vertical: 5,
                                        ),
                                        child: Text(
                                          'RM ${productsState.data![index * 2].price.toStringAsFixed(2)}',
                                          style: appTextStyles.prodPrice,
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                              SizedBox(width: 5),
                              if (index * 2 + 1 < productsState.data!.length)
                                Container(
                                  width:
                                      MediaQuery.of(context).size.width * 0.45,
                                  height: 340,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    color: Colors.white,
                                  ),
                                  child: Column(
                                    crossAxisAlignment: .start,
                                    children: [
                                      Image.asset(
                                        productsState
                                            .data![index * 2 + 1]
                                            .imageUrl,
                                        fit: BoxFit.cover,
                                      ),
                                      SizedBox(height: 5),
                                      Padding(
                                        padding: EdgeInsetsGeometry.symmetric(
                                          horizontal: 10,
                                          vertical: 5,
                                        ),
                                        child: Text(
                                          productsState
                                              .data![index * 2 + 1]
                                              .title,
                                          style: appTextStyles.prodTitle,
                                        ),
                                      ),
                                      Padding(
                                        padding: EdgeInsetsGeometry.symmetric(
                                          horizontal: 10,
                                          vertical: 5,
                                        ),
                                        child: Text(
                                          productsState
                                              .data![index * 2 + 1]
                                              .description,
                                          style: appTextStyles.prodDesc,
                                        ),
                                      ),
                                      if (productsState
                                          .data![index * 2 + 1]
                                          .discount)
                                        Padding(
                                          padding: EdgeInsetsGeometry.symmetric(
                                            horizontal: 10,
                                            vertical: 5,
                                          ),
                                          child: Column(
                                            children: [
                                              Text(
                                                'RM ${(productsState.data![index * 2 + 1].price).toStringAsFixed(2)}',
                                                style: appTextStyles
                                                    .prodPriceDiscount
                                                    .copyWith(
                                                      decoration: TextDecoration
                                                          .lineThrough,
                                                    ),
                                              ),
                                              SizedBox(height: 10),
                                              Text(
                                                'RM ${(productsState.data![index * 2 + 1].price * productsState.data![index * 2 + 1].discount_percent / 100).toStringAsFixed(2)}',
                                                style: appTextStyles.prodPrice,
                                              ),
                                            ],
                                          ),
                                        )
                                      else
                                        Padding(
                                          padding: EdgeInsetsGeometry.symmetric(
                                            horizontal: 10,
                                            vertical: 5,
                                          ),
                                          child: Text(
                                            'RM ${productsState.data![index * 2 + 1].price.toStringAsFixed(2)}',
                                            style: appTextStyles.prodPrice,
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                            ],
                          ),
                        );
                      },
                    )
                  else
                    const Center(child: Text('No products available')),
                  const SizedBox(height: 20),
                ],
              ),
            ),
    ));
  }
}
