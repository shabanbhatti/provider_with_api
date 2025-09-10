import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_with_api/controllers/api%20provider/post_api_provider.dart';
import 'package:provider_with_api/models/post_api_model.dart';
import 'package:provider_with_api/view/home%20page/widgets/home_data_widget.dart';
import 'package:provider_with_api/widgets/custom_loading_widget.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  static const pageName = 'home_page';
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<PostApiProvider>().getData();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Consumer<PostApiProvider>(
          builder: (context, value, child) {
            if (value.isLoadingState) {
              return CustomLoadingWidget(size: 50);
            } else if (value.isError) {
              return Text(
                value.error,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  decoration: TextDecoration.underline,
                ),
              );
            } else {
              List<PostModel> list = value.dataList ?? [];
              return Scrollbar(
                thumbVisibility: true,
                trackVisibility: true,
                child: ListView.builder(
                  physics: const BouncingScrollPhysics(),
                  itemCount: list.length,

                  itemBuilder: (context, index) {
                    return HomeDataWidget(postModel: list[index]);
                  },
                ),
              );
            }
          },
        ),
      ),
    );
  }
}
