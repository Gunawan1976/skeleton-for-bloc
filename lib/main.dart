import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:vcc_remake_bloc/core/utils/app_router.dart';
import 'package:vcc_remake_bloc/core/utils/util_helper.dart';
import 'package:vcc_remake_bloc/shared/widget/custom_text_widget.dart';

import 'core/network/injection.dart';
import 'core/network/token_cache.dart';
import 'core/utils/secure_storage_util.dart';
import 'features/index/index_cubit.dart';
import 'features/root/root_bloc.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  const String key = String.fromEnvironment('KEY', defaultValue: 'dev-key');
  const String iv = String.fromEnvironment('IV', defaultValue: 'dev-iv');

  await UserSecureStorage.setField("sec_key", key);
  await UserSecureStorage.setField("iv", iv);
  await TokenCache.init();

  await setupLocator();

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) {
            final bloc = RootBloc();
            UtilsHelper.rootBloc = bloc;
            return bloc;
          },
        ),
        BlocProvider<IndexCubit>(create: (context) => IndexCubit()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        /// GLOBAL SNACKBAR
        BlocListener<RootBloc, RootState>(
          listenWhen: (prev, curr) => prev.snackbarId != curr.snackbarId,
          listener: (context, state) {
            UtilsHelper.scaffoldMessengerKey.currentState!
              ..hideCurrentSnackBar()
              ..showSnackBar(
                SnackBar(
                  content: TextView(
                    text: state.snackbarMessage ?? "",
                    textColor: Colors.white,
                  ),
                  behavior: SnackBarBehavior.floating,
                  backgroundColor: Colors.red,
                ),
              );
          },
        ),
      ],
      child: ScreenUtilInit(
        designSize: const Size(360, 690),
        minTextAdapt: true,
        splitScreenMode: true,
        child: MaterialApp.router(
          routerConfig: AppRouter.router,
          scaffoldMessengerKey: UtilsHelper.scaffoldMessengerKey,
          title: 'Template Bloc',
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          ),
        ),
      ),
    );
  }
}
