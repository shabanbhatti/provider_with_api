import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_with_api/controllers/auth%20provider/auth_provider.dart';
import 'package:provider_with_api/util/constant_imgs.dart';
import 'package:provider_with_api/widgets/custom_btn.dart';
import 'package:provider_with_api/widgets/custom_text_field.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  static const pageName = 'login_page';

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  late TextEditingController emailController;
  late TextEditingController passwordController;

  @override
  void initState() {
    super.initState();
    emailController = TextEditingController();
    passwordController = TextEditingController();
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [_topLogo(), emailField(), passwordField(), _btn()],
        ),
      ),
    );
  }

  Widget emailField() {
    return SliverPadding(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      sliver: SliverToBoxAdapter(
        child: CustomTextField(controller: emailController, title: 'Email'),
      ),
    );
  }

  Widget passwordField() {
    return SliverPadding(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      sliver: SliverToBoxAdapter(
        child: CustomTextField(
          controller: passwordController,
          title: 'Password',
          isObscure: true,
        ),
      ),
    );
  }

  Widget _btn() {
    return SliverPadding(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 25),
      sliver: SliverToBoxAdapter(
        child: Consumer(
          builder: (context, value, child) {
            return CustomBtn(
              onTap: () async {
                await context.read<AuthProvider>().login(
                  emailController,
                  passwordController,
                  context,
                );
                print('DONE');
              },
              title: 'Login',
            );
          },
        ),
      ),
    );
  }
}

Widget _topLogo() {
  return SliverPadding(
    padding: EdgeInsets.symmetric(vertical: 50),
    sliver: SliverToBoxAdapter(
      child: Image.asset(appLogo, height: 100, fit: BoxFit.fitHeight),
    ),
  );
}
