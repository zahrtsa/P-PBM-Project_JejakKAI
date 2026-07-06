import 'package:flutter/material.dart';
import 'package:jejakkai/global_libraries.dart';
import 'package:jejakkai/routes.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://xbklxagpviprvivrecrk.supabase.co',
    anonKey: 'sb_publishable_D7Z94MKFbVLbpZzOK68E0A_pybJKvZP',
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final supabaseClient = Supabase.instance.client;

    // 1. Fitur Auth
    final authRemoteDataSource = AuthRemoteDataSourceImpl(supabaseClient);
    final authRepository = AuthRepositoryImpl(
      remoteDataSource: authRemoteDataSource,
    );
    final loginUseCase = LoginUseCase(authRepository);
    final registerUseCase = RegisterUseCase(authRepository);

    // 2. Fitur Barang & Klaim
    final barangRemoteDataSource = BarangRemoteDataSourceImpl(supabaseClient);
    final barangRepository = BarangRepositoryImpl(
      remoteDataSource: barangRemoteDataSource,
    );
    final getAllBarangUseCase = GetAllBarangUseCase(barangRepository);
    final tambahBarangUseCase = TambahBarangUseCase(barangRepository);
    final updateBarangUseCase = UpdateBarangUseCase(barangRepository);
    final hapusBarangUseCase = HapusBarangUseCase(barangRepository);

    final claimRemoteDataSource = ClaimRemoteDataSourceImpl(supabaseClient);
    final claimRepository = ClaimRepositoryImpl(
      remoteDataSource: claimRemoteDataSource,
    );
    final getRiwayatKlaimUseCase = GetRiwayatKlaimUseCase(claimRepository);
    final getAllKlaimMasukUseCase = GetAllKlaimMasukUseCase(claimRepository);
    final updateStatusKlaimUseCase = UpdateStatusKlaimUseCase(claimRepository);
    final submitClaimUseCase = SubmitClaimUseCase(claimRepository);

    // 3. Fitur Laporan
    final laporanRemoteDataSource = LaporanRemoteDataSourceImpl(supabaseClient);
    final laporanRepository = LaporanRepositoryImpl(
      remoteDataSource: laporanRemoteDataSource,
    );
    final getRiwayatLaporanUseCase = GetRiwayatLaporanUsecase(
      laporanRepository,
    );
    final createLaporanUseCase = CreateLaporanUsecase(laporanRepository);
    final deleteLaporanUseCase = DeleteLaporanUsecase(laporanRepository);
    final updateLaporanUseCase = UpdateLaporanUsecase(laporanRepository);
    final updateStatusLaporanUseCase = UpdateStatusLaporanUsecase(
      laporanRepository,
    );

    // 4. Fitur Profile
    final profileRemoteDataSource = ProfileRemoteDataSourceImpl(supabaseClient);
    final profileRepository = ProfileRepositoryImpl(
      remoteDataSource: profileRemoteDataSource,
    );
    final getCurrentUserUseCase = GetCurrentUserUsecase(profileRepository);
    final logoutUseCase = LogoutUsecase(profileRepository);

    // 5. Fitur Dashboard
    final dashboardRemoteDataSource = DashboardRemoteDataSourceImpl(
      supabaseClient,
    );
    final dashboardRepository = DashboardRepositoryImpl(
      dashboardRemoteDataSource,
    );
    final getLatestBarangTemuanUseCase = GetLatestBarangTemuan(
      dashboardRepository,
    );

    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthBloc>(
          create: (context) => AuthBloc(
            loginUseCase: loginUseCase,
            registerUseCase: registerUseCase,
          ),
        ),
        BlocProvider<DashboardBloc>(
          create: (context) => DashboardBloc(
            getLatestBarangTemuan: getLatestBarangTemuanUseCase,
          ),
        ),
        BlocProvider<BarangBloc>(
          create: (context) => BarangBloc(
            getAllBarangUseCase: getAllBarangUseCase,
            tambahBarangUseCase: tambahBarangUseCase,
            updateBarangUseCase: updateBarangUseCase,
            hapusBarangUseCase: hapusBarangUseCase,
          ),
        ),
        BlocProvider<ClaimBloc>(
          create: (context) => ClaimBloc(
            getRiwayatKlaimUseCase: getRiwayatKlaimUseCase,
            getAllKlaimMasukUseCase: getAllKlaimMasukUseCase,
            updateStatusKlaimUseCase: updateStatusKlaimUseCase,
            submitClaimUseCase: submitClaimUseCase,
          ),
        ),
        BlocProvider<LaporanBloc>(
          create: (context) => LaporanBloc(
            getRiwayatLaporanUsecase: getRiwayatLaporanUseCase,
            createLaporanUsecase: createLaporanUseCase,
            deleteLaporanUsecase: deleteLaporanUseCase,
            updateLaporanUsecase: updateLaporanUseCase,
            updateStatusLaporanUsecase: updateStatusLaporanUseCase,
          ),
        ),
        BlocProvider<ProfileBloc>(
          create: (context) => ProfileBloc(
            getCurrentUserUsecase: getCurrentUserUseCase,
            logoutUsecase: logoutUseCase,
          ),
        ),
      ],
      child: MaterialApp(
        title: 'Jejak KAI',
        debugShowCheckedModeBanner: false,
        initialRoute: AppRoutes.login,
        routes: AppRoutes.routes,
        onGenerateRoute: AppRoutes.onGenerateRoute,
      ),
    );
  }
}
