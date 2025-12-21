import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/user_profile.dart';

part 'profile_event.dart';
part 'profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  ProfileBloc() : super(ProfileLoading()) {
    on<LoadProfile>((event, emit) async {
      await Future.delayed(const Duration(milliseconds: 500));

      emit(
        ProfileLoaded(
          UserProfile(
            name: 'Md Imran Hossain',
            email: 'imran.flutterdev@email.com',
            role: 'Flutter Developer',
          ),
        ),
      );
    });
  }
}
