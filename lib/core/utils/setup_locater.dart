import 'package:bookly/data/api/api_service.dart';
import 'package:bookly/data/repos/home_repo_impl.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;

void setupServicesLocator() async {
  getIt.registerSingleton<ApiService>(ApiService(dio: Dio())); //(instance)
  getIt.registerSingleton<HomeRepoImpl>(
    HomeRepoImpl(apiService: getIt.get<ApiService>()),
  );
}
