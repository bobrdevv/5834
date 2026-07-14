import 'package:flutter_bloc/flutter_bloc.dart';
import 'journal_state.dart';

class JournalCubit extends Cubit<JournalState> {
  JournalCubit() : super(const JournalState());
}
