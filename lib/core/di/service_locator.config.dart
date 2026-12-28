// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:flutter_secure_storage/flutter_secure_storage.dart' as _i558;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:shopping_app/core/di/regsiter_modules.dart' as _i503;
import 'package:shopping_app/core/helper/app_secure_storage.dart' as _i779;
import 'package:shopping_app/core/helper/startup_helper.dart' as _i16;
import 'package:shopping_app/feature/home/data/repo_imp/home_data_source_imp.dart'
    as _i267;
import 'package:shopping_app/feature/home/data/repo_imp/home_repo_imp.dart'
    as _i513;
import 'package:shopping_app/feature/home/domain/repo_interface/home_data_source_interface.dart'
    as _i500;
import 'package:shopping_app/feature/home/domain/repo_interface/home_repo_interface.dart'
    as _i44;
import 'package:shopping_app/feature/home/domain/use_case/get_categories_use_case.dart'
    as _i644;
import 'package:shopping_app/feature/home/domain/use_case/get_product_use_case.dart'
    as _i416;
import 'package:shopping_app/feature/home/presentation/view_model/home_cubit.dart'
    as _i180;
import 'package:shopping_app/feature/product_by_category/data/data_sources/product_by_category_source_impl.dart'
    as _i62;
import 'package:shopping_app/feature/product_by_category/data/repositories/product_by_category_repository_impl.dart'
    as _i698;
import 'package:shopping_app/feature/product_by_category/domain/repositories/product_by_category_data_source_interface.dart'
    as _i386;
import 'package:shopping_app/feature/product_by_category/domain/repositories/product_by_category_repo_interface.dart'
    as _i856;
import 'package:shopping_app/feature/product_by_category/domain/use_case/get_products_by_category_use_case.dart'
    as _i577;
import 'package:shopping_app/feature/product_by_category/presentation/view_model/products_by_category_cubit.dart'
    as _i976;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final registerModules = _$RegisterModules();
    gh.factory<_i558.FlutterSecureStorage>(() => registerModules.storage);
    gh.factory<_i500.HomeDataSourceInterface>(() => _i267.HomeDataSourceImpl());
    gh.lazySingleton<_i779.AppSecureStorage>(
      () => _i779.AppSecureStorage(gh<_i558.FlutterSecureStorage>()),
    );
    gh.factory<_i386.ProductByCategorySource>(
      () => _i62.ProductByCategorySourceImpl(),
    );
    gh.factory<_i44.HomeRepoInterface>(
      () => _i513.HomeRepoImp(gh<_i500.HomeDataSourceInterface>()),
    );
    gh.lazySingleton<_i16.StartupHelper>(
      () => _i16.StartupHelper(gh<_i779.AppSecureStorage>()),
    );
    gh.factory<_i644.GetCategoriesUseCase>(
      () => _i644.GetCategoriesUseCase(gh<_i44.HomeRepoInterface>()),
    );
    gh.factory<_i416.GetProductUseCase>(
      () => _i416.GetProductUseCase(gh<_i44.HomeRepoInterface>()),
    );
    gh.factory<_i856.ProductByCategoryRepository>(
      () => _i698.ProductByCategoryRepositoryImpl(
        gh<_i386.ProductByCategorySource>(),
      ),
    );
    gh.factory<_i577.GetProductsByCategoryUseCase>(
      () => _i577.GetProductsByCategoryUseCase(
        gh<_i856.ProductByCategoryRepository>(),
      ),
    );
    gh.factory<_i180.HomeCubit>(
      () => _i180.HomeCubit(
        gh<_i644.GetCategoriesUseCase>(),
        gh<_i416.GetProductUseCase>(),
      ),
    );
    gh.factory<_i976.ProductByCategoryCubit>(
      () => _i976.ProductByCategoryCubit(
        gh<_i577.GetProductsByCategoryUseCase>(),
      ),
    );
    return this;
  }
}

class _$RegisterModules extends _i503.RegisterModules {}
