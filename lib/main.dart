import 'package:cartly/core/config/cache_helper.dart';
import 'package:cartly/core/di/service_locator.dart';
import 'package:cartly/core/routing/app_router.dart';
import 'package:cartly/core/theme/app_theme.dart';
import 'package:cartly/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:cartly/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final cacheHelper = await CacheHelper.create();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await setupServiceLocator(cacheHelper);
  runApp(const CartlyApp());
}

class CartlyApp extends StatelessWidget {
  const CartlyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [BlocProvider(create: (_) => sl<AuthCubit>(), lazy: false)],
      child: MaterialApp.router(
        title: 'Cartly',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.darkTheme,
        routerConfig: AppRouter.router,
      ),
    );
  }
}
