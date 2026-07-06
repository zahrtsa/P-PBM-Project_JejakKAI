// ===========================================================================
// 1. FLUTTER CORE & COMPONENT LIBRARIES
// ===========================================================================
export 'package:flutter/material.dart';
export 'package:flutter/gestures.dart';

// ===========================================================================
// 2. THIRD-PARTY LIBRARIES (DARI PUBSPEC.YAML)
// ===========================================================================
export 'package:supabase_flutter/supabase_flutter.dart' hide AuthState;
export 'package:solar_icons/solar_icons.dart';
export 'package:flutter_animate/flutter_animate.dart';
export 'package:flutter_bloc/flutter_bloc.dart';
export 'package:equatable/equatable.dart';
import 'package:jejakkai/routes.dart';

// ===========================================================================
// 3. CORE CONSTANTS, NETWORK, & UTILS (JEJAKKAI CORE)
// ===========================================================================
export 'package:jejakkai/core/constants/app_colors.dart';
export 'package:jejakkai/core/constants/app_images.dart';
export 'package:jejakkai/core/network/supabase_client.dart';
export 'package:jejakkai/core/utils/shared_widgets.dart';
export 'package:jejakkai/core/utils/custom_navbar.dart';
export 'package:jejakkai/core/utils/id_generator_helper.dart';
export 'package:jejakkai/core/presentation/pages/success_result_page.dart';

// ===========================================================================
// 4. FEATURES - LOGIC & PRESENTATION (CLEAN ARCHITECTURE MULTI-ACTOR)
// ===========================================================================

// --- A. AUTH FEATURE ---
export 'package:jejakkai/features/auth/domain/entities/user_entity.dart';
export 'package:jejakkai/features/auth/data/models/user_model.dart';
export 'package:jejakkai/features/auth/data/datasources/auth_remote_data_source.dart';
export 'package:jejakkai/features/auth/domain/repositories/auth_repository.dart';
export 'package:jejakkai/features/auth/data/repositories/auth_repository_impl.dart';
export 'package:jejakkai/features/auth/domain/usecases/login_usecase.dart';
export 'package:jejakkai/features/auth/domain/usecases/register_usecase.dart';
export 'package:jejakkai/features/auth/presentation/bloc/auth_bloc.dart';
export 'package:jejakkai/features/auth/presentation/bloc/auth_event.dart';
export 'package:jejakkai/features/auth/presentation/bloc/auth_state.dart';
export 'package:jejakkai/features/auth/presentation/pages/login_page.dart';
export 'package:jejakkai/features/auth/presentation/pages/register_page.dart';

// --- B. DASHBOARD FEATURE (MURNI DATA DASHBOARD & BARANG TERBARU) ---
export 'package:jejakkai/features/dashboard/data/datasources/dashboard_remote_data_source.dart';
export 'package:jejakkai/features/dashboard/data/repositories/dashboard_repository_impl.dart';
export 'package:jejakkai/features/dashboard/domain/repositories/dashboard_repository.dart';
export 'package:jejakkai/features/dashboard/domain/usecases/get_latest_barang_temuan.dart';
export 'package:jejakkai/features/dashboard/presentation/bloc/dashboard_bloc.dart';
export 'package:jejakkai/features/dashboard/presentation/pages/penumpang/main_layout_penumpang.dart';
export 'package:jejakkai/features/dashboard/presentation/pages/petugas/main_layout_petugas.dart';
export 'package:jejakkai/features/dashboard/presentation/pages/penumpang/home_penumpang_page.dart';
export 'package:jejakkai/features/dashboard/presentation/pages/petugas/home_petugas_page.dart';
export 'package:jejakkai/features/dashboard/presentation/widgets/penumpang/stat_card_penumpang.dart';
export 'package:jejakkai/features/dashboard/presentation/widgets/penumpang/quick_action_penumpang.dart';

// --- C. BARANG FEATURE (MURNI DATA BARANG TEMUAN) ---
export 'package:jejakkai/features/barang/domain/entities/barang_entity.dart';
export 'package:jejakkai/features/barang/data/models/barang_model.dart';
export 'package:jejakkai/features/barang/domain/repositories/barang_repository.dart';
export 'package:jejakkai/features/barang/data/datasources/barang_remote_data_source.dart';
export 'package:jejakkai/features/barang/data/repositories/barang_repository_impl.dart';
export 'package:jejakkai/features/barang/domain/usecases/get_all_barang_usecase.dart';
export 'package:jejakkai/features/barang/domain/usecases/tambah_barang_usecase.dart';
export 'package:jejakkai/features/barang/domain/usecases/update_barang_usecase.dart';
export 'package:jejakkai/features/barang/domain/usecases/hapus_barang_usecase.dart';
export 'package:jejakkai/features/barang/presentation/bloc/barang_bloc.dart';
export 'package:jejakkai/features/barang/presentation/bloc/barang_event.dart';
export 'package:jejakkai/features/barang/presentation/bloc/barang_state.dart';
export 'package:jejakkai/features/barang/presentation/pages/penumpang/all_barang_page.dart';
export 'package:jejakkai/features/barang/presentation/pages/penumpang/detail_barang_page.dart';
export 'package:jejakkai/features/barang/presentation/pages/penumpang/riwayat_klaim_page.dart';
export 'package:jejakkai/features/barang/presentation/pages/penumpang/detail_riwayat_klaim_page.dart';
export 'package:jejakkai/features/barang/presentation/pages/penumpang/verifikasi_identitas_page.dart';
export 'package:jejakkai/features/barang/presentation/pages/petugas/kelola_barang_page.dart';
export 'package:jejakkai/features/barang/presentation/pages/petugas/tambah_barang_page.dart';

// --- D. CLAIM FEATURE (NEW RUMAH KLAIM TERPISAH) ---
export 'package:jejakkai/features/barang/domain/entities/claim_entity.dart';
export 'package:jejakkai/features/barang/data/models/claim_model.dart';
export 'package:jejakkai/features/barang/domain/repositories/claim_repository.dart';
export 'package:jejakkai/features/barang/data/datasources/claim_remote_data_source.dart';
export 'package:jejakkai/features/barang/data/repositories/claim_repository_impl.dart';
export 'package:jejakkai/features/barang/domain/usecases/get_riwayat_klaim_usecase.dart';
export 'package:jejakkai/features/barang/domain/usecases/get_all_klaim_masuk_usecase.dart';
export 'package:jejakkai/features/barang/domain/usecases/update_status_klaim_usecase.dart';
export 'package:jejakkai/features/barang/domain/usecases/submit_claim_usecase.dart';
export 'package:jejakkai/features/barang/presentation/bloc/claim_bloc.dart';
export 'package:jejakkai/features/barang/presentation/bloc/claim_event.dart';
export 'package:jejakkai/features/barang/presentation/bloc/claim_state.dart';

// --- E. LAPORAN FEATURE (KEHILANGAN BARANG) ---
export 'package:jejakkai/features/laporan/domain/entities/laporan_entity.dart';
export 'package:jejakkai/features/laporan/domain/repositories/laporan_repository.dart';
export 'package:jejakkai/features/laporan/domain/usecases/get_riwayat_laporan_usecase.dart';
export 'package:jejakkai/features/laporan/domain/usecases/create_laporan_usecase.dart';
export 'package:jejakkai/features/laporan/domain/usecases/delete_laporan_usecase.dart';
export 'package:jejakkai/features/laporan/domain/usecases/update_laporan_usecase.dart';
export 'package:jejakkai/features/laporan/domain/usecases/update_status_laporan_usecase.dart';
export 'package:jejakkai/features/laporan/data/models/laporan_model.dart';
export 'package:jejakkai/features/laporan/data/datasources/laporan_remote_data_source.dart';
export 'package:jejakkai/features/laporan/data/repositories/laporan_repository_impl.dart';
export 'package:jejakkai/features/laporan/presentation/bloc/laporan_bloc.dart';
export 'package:jejakkai/features/laporan/presentation/bloc/laporan_event.dart';
export 'package:jejakkai/features/laporan/presentation/bloc/laporan_state.dart';
export 'package:jejakkai/features/laporan/presentation/pages/penumpang/add_laporan_page.dart';
export 'package:jejakkai/features/laporan/presentation/pages/penumpang/riwayat_laporan_page.dart';
export 'package:jejakkai/features/laporan/presentation/pages/penumpang/detail_riwayat_laporan_page.dart';
export 'package:jejakkai/features/laporan/presentation/pages/petugas/riwayat_laporan_petugas_page.dart';
export 'package:jejakkai/features/laporan/presentation/pages/petugas/detail_laporan_petugas_page.dart';

// --- F. PROFILE FEATURE (MURNI LOGIKA FITUR PROFILE UTAMA) ---
export 'package:jejakkai/features/profile/domain/entities/profile_entity.dart';
export 'package:jejakkai/features/profile/domain/repositories/profile_repository.dart';
export 'package:jejakkai/features/profile/domain/usecases/get_current_user_usecase.dart';
export 'package:jejakkai/features/profile/domain/usecases/logout_usecase.dart';
export 'package:jejakkai/features/profile/data/models/profile_model.dart';
export 'package:jejakkai/features/profile/data/datasources/profile_remote_data_source.dart';
export 'package:jejakkai/features/profile/data/repositories/profile_repository_impl.dart';
export 'package:jejakkai/features/profile/presentation/bloc/profile_bloc.dart';
export 'package:jejakkai/features/profile/presentation/bloc/profile_event.dart';
export 'package:jejakkai/features/profile/presentation/bloc/profile_state.dart';
export 'package:jejakkai/features/profile/presentation/pages/profile_page.dart';
export 'package:jejakkai/features/profile/presentation/pages/edit_profile_page.dart';
export 'package:jejakkai/features/profile/presentation/pages/change_password_page.dart';
