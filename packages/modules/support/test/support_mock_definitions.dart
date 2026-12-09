import 'package:bloc_test/bloc_test.dart';
import 'package:support/src/data/service/revenue_cat_client.dart';
import 'package:support/src/domain/port/support_auth_port.dart';
import 'package:support/src/domain/service/support_store_service.dart';
import 'package:support/src/presentation/viewmodel/support_cubit.dart';
import 'package:mocktail/mocktail.dart';

class MockSupportStoreService extends Mock implements SupportStoreService {}

class MockSupportAuthPort extends Mock implements SupportAuthPort {}

class MockRevenueCatClient extends Mock implements RevenueCatClient {}

class MockSupportCubit extends MockCubit<SupportState> implements SupportCubit {}
