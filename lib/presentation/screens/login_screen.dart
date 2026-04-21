import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:heroicons/heroicons.dart';
import 'package:pandu_project/core/constants/app_spacing.dart';
import 'package:pandu_project/core/extension/alignment_extension.dart';
import 'package:pandu_project/core/helpers/validator_helper.dart';
import 'package:pandu_project/core/theme/app_colors.dart';
import 'package:pandu_project/domain/entities/user_entity.dart';
import 'package:pandu_project/presentation/providers/bloc/user/user_bloc.dart';
import 'package:pandu_project/presentation/providers/page_provider.dart';
import 'package:pandu_project/presentation/widgets/custom_button.dart';
import 'package:pandu_project/presentation/widgets/custom_snack_bar.dart';
import 'package:pandu_project/presentation/widgets/custom_text_field.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool isLogin = true;
  bool isObscured = true;

  TextEditingController usernameController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  final formKey = GlobalKey<FormState>();

  @override
  void initState() {
    context.read<UserBloc>().add(
      UserRegister(
        UserEntity(
          id: 'test123',
          name: 'Seeder1',
          username: 'Seeder1',
          password: 'password123',
        ),
      ),
    );
    context.read<UserBloc>().add(
      UserRegister(
        UserEntity(
          id: 'test1234',
          name: 'Seeder2',
          username: 'Seeder2',
          password: 'password123',
        ),
      ),
    );
    setState(() {
      isLogin = true;
    });
    super.initState();
  }

  void clearForm() {
    usernameController.clear();
    nameController.clear();
    passwordController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.errigalWhite,
      body: Form(
        key: formKey,
        child: Center(
          child: BlocConsumer<UserBloc, UserState>(
            listener: (context, state) {
              if (state is SuccessToRegisterState) {
                if (state.message != 'Sign up success') {
                  clearForm();
                  ScaffoldMessenger.of(context).showSnackBar(
                    CustomSnackBar(
                          icon: HeroIcons.xCircle,
                          message: state.message,
                          isError: true,
                        ).build(context)
                        as SnackBar,
                  );
                  setState(() {
                    isLogin = true;
                  });
                  return;
                }
                clearForm();
                ScaffoldMessenger.of(context).showSnackBar(
                  CustomSnackBar(
                        icon: HeroIcons.checkCircle,
                        message: state.message,
                        isError: false,
                      ).build(context)
                      as SnackBar,
                );
                setState(() {
                  isLogin = true;
                });
              }

              if (state is SuccessToLoginState) {
                if (state.message != 'success') {
                  clearForm();
                  ScaffoldMessenger.of(context).showSnackBar(
                    CustomSnackBar(
                          icon: HeroIcons.xCircle,
                          message: state.message,
                          isError: true,
                        ).build(context)
                        as SnackBar,
                  );
                  setState(() {
                    isLogin = true;
                  });
                  return;
                }
                context.read<PageProvider>().setUser(state.user);
                clearForm();
                ScaffoldMessenger.of(context).showSnackBar(
                  CustomSnackBar(
                        icon: HeroIcons.checkCircle,
                        message: state.message,
                        isError: false,
                      ).build(context)
                      as SnackBar,
                );
                context.goNamed('home');
              }
            },
            builder: (context, state) {
              return Padding(
                padding: const EdgeInsets.all(AppSpacing.xl),
                child: isLogin ? loginForm() : registerForm(),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget loginForm() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'Welcome!',
          style: TextStyle(fontSize: 40, fontWeight: FontWeight.w800),
        ).withAlignment(Alignment.centerLeft),
        Text(
          'Please sign in to access your account!',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
        ).withAlignment(Alignment.centerLeft),
        SizedBox(height: AppSpacing.m),
        CustomTextField(
          controller: usernameController,
          validator: ValidatorHelper.username,
          prefixIcon: HeroIcons.user,
          label: 'Username',
          hint: 'Fill your username',
        ),
        SizedBox(height: AppSpacing.s),
        CustomTextField(
          controller: passwordController,
          obscure: isObscured,
          validator: ValidatorHelper.password,
          prefixIcon: HeroIcons.lockClosed,
          suffixIcon: GestureDetector(
            onTap: () {
              setState(() {
                isObscured = !isObscured;
              });
            },
            child: HeroIcon(isObscured ? HeroIcons.eye : HeroIcons.eyeSlash),
          ),
          label: 'Password',
          hint: 'Fill your password',
        ),
        SizedBox(height: AppSpacing.s),
        CustomButton(
          content: 'Sign in',
          onTap: () {
            if (!formKey.currentState!.validate()) return;
            context.read<UserBloc>().add(
              UserLogin(usernameController.text, passwordController.text),
            );
          },
        ),
        SizedBox(height: AppSpacing.s),
        Row(
          children: [
            Text('don\'t have any account?'),
            TextButton(
              onPressed: () {
                formKey.currentState?.reset();
                setState(() {
                  isLogin = false;
                  isObscured = true;
                });
                clearForm();
              },
              child: Text(
                ' sign up',
                style: TextStyle(color: AppColors.ifICouldFly),
              ),
            ),
            Text(' here'),
          ],
        ),
      ],
    );
  }

  Widget registerForm() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'Welcome!',
          style: TextStyle(fontSize: 40, fontWeight: FontWeight.w800),
        ).withAlignment(Alignment.centerLeft),
        Text(
          'Please sign up and get connected!',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
        ).withAlignment(Alignment.centerLeft),
        CustomTextField(
          controller: usernameController,
          validator: ValidatorHelper.username,
          prefixIcon: HeroIcons.user,
          label: 'Username',
          hint: 'Fill your username',
        ),
        SizedBox(height: AppSpacing.s),
        CustomTextField(
          controller: nameController,
          validator: ValidatorHelper.fullName,
          prefixIcon: HeroIcons.identification,
          label: 'Name',
          hint: 'Fill your full name',
        ),
        SizedBox(height: AppSpacing.s),
        CustomTextField(
          controller: passwordController,
          validator: ValidatorHelper.password,
          obscure: isObscured,
          prefixIcon: HeroIcons.user,
          suffixIcon: GestureDetector(
            onTap: () {
              setState(() {
                isObscured = !isObscured;
              });
            },
            child: HeroIcon(isObscured ? HeroIcons.eye : HeroIcons.eyeSlash),
          ),
          label: 'Password',
          hint: 'Fill your password',
        ),
        SizedBox(height: AppSpacing.s),
        CustomButton(
          content: 'Sign up',
          onTap: () {
            if (!formKey.currentState!.validate()) return;
            final user = UserEntity(
              id: '',
              name: nameController.text,
              username: usernameController.text,
              password: passwordController.text,
            );
            context.read<UserBloc>().add(UserRegister(user));
          },
        ),
        SizedBox(height: AppSpacing.s),
        Row(
          children: [
            Text('already have account?'),
            TextButton(
              isSemanticButton: false,
              onPressed: () {
                formKey.currentState?.reset();
                setState(() {
                  isLogin = true;
                  isObscured = true;
                });
                clearForm();
              },
              child: Text(
                ' sign in',
                style: TextStyle(color: AppColors.ifICouldFly),
              ),
            ),
            Text(' here'),
          ],
        ),
      ],
    );
  }
}
