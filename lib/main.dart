import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'core/style/theme/bright_theme.dart';
import 'features/auth/data/datasource/auth_remote_datasourec.dart';
import 'features/auth/presentation/bloc/auth_bloc.dart';
import 'features/home/data/datasource/home_remote_datasource.dart';
import 'features/home/presentation/bloc/home_bloc.dart';
import 'features/leaves/data/datasource/leaves_remote_datasource.dart';
import 'features/leaves/presentation/bloc/leaves/leaves_bloc.dart';
import 'features/leaves/presentation/bloc/submit_leaves/submit_leaves_bloc.dart';
import 'features/main/splash_page.dart';
import 'features/presence/data/datasource/presence_remote_datasource.dart';
import 'features/presence/presentation/bloc/presence/presence_bloc.dart';
import 'features/presence/presentation/bloc/presence_history/presence_history_bloc.dart';
import 'features/profile/data/datasource/profile_remote_datasource.dart';
import 'features/profile/presentation/bloc/profile/profile_bloc.dart';
import 'features/profile/presentation/bloc/submit_profile/submit_profile_bloc.dart';
import 'features/task/data/datasource/task_remote_datasource.dart';
import 'features/task/presentation/bloc/detail_task/detail_task_bloc.dart';
import 'features/task/presentation/bloc/submit_task/submit_task_bloc.dart';
import 'features/task/presentation/bloc/task/task_bloc.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider(create: (context) => AuthRemoteDatasource()),
        RepositoryProvider(create: (context) => HomeRemoteDatasource()),
        RepositoryProvider(create: (context) => PresenceRemoteDatasource()),
        RepositoryProvider(create: (context) => LeavesRemoteDatasource()),
        RepositoryProvider(create: (context) => ProfileRemoteDatasource()),
        RepositoryProvider(create: (context) => TaskRemoteDatasource()),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) => AuthBloc(context.read<AuthRemoteDatasource>()),
          ),
          BlocProvider(
            create: (context) => HomeBloc(context.read<HomeRemoteDatasource>()),
          ),
          BlocProvider(
            create: (context) =>
                PresenceBloc(context.read<PresenceRemoteDatasource>()),
          ),
          BlocProvider(
            create: (context) =>
                PresenceHistoryBloc(context.read<PresenceRemoteDatasource>()),
          ),
          BlocProvider(
            create: (context) =>
                LeavesBloc(context.read<LeavesRemoteDatasource>()),
          ),
          BlocProvider(
            create: (context) =>
                SubmitLeavesBloc(context.read<LeavesRemoteDatasource>()),
          ),
          BlocProvider(
            create: (context) =>
                ProfileBloc(context.read<ProfileRemoteDatasource>()),
          ),
          BlocProvider(
            create: (context) =>
                SubmitProfileBloc(context.read<ProfileRemoteDatasource>()),
          ),
          BlocProvider(
            create: (context) => TaskBloc(context.read<TaskRemoteDatasource>()),
          ),
          BlocProvider(
            create: (context) =>
                SubmitTaskBloc(context.read<TaskRemoteDatasource>()),
          ),
          BlocProvider(
            create: (context) =>
                DetailTaskBloc(context.read<TaskRemoteDatasource>()),
          ),
        ],
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Bright Semarang',
          theme: BrightTheme.lightTheme,
          home: const SplashPage(),
        ),
      ),
    );
  }
}
