import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../app_core/app_constants/app_links.dart';
import '../../app_core/app_constants/app_routes.dart';
import '../../app_core/app_constants/app_texts.dart';
import '../../app_core/app_design/app_color_scheme.dart';
import '../../app_core/app_design/app_text_styles.dart';
import '../../app_core/models/game_state.dart';
import '../../app_navigation/navigation_extensions.dart';
import '../../di.dart';
import '../../services/avatar_service.dart';
import '../../widgets/components/app_background.dart';
import '../../widgets/components/app_card.dart';
import '../tab_shell/game_cubit/game_cubit.dart';
import 'profile_cubit/profile_cubit.dart';
import 'profile_cubit/profile_state.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key, required this.gameCubit});
  static const String routeName = AppRoutes.profile;
  final GameCubit gameCubit;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: gameCubit),
        BlocProvider(
          create: (_) => ProfileCubit(
            gameCubit: gameCubit,
            avatarService: di<AvatarService>(),
          ),
        ),
      ],
      child: const _ProfileView(),
    );
  }
}

class _ProfileView extends StatelessWidget {
  const _ProfileView();

  @override
  Widget build(BuildContext context) {
    return BlocListener<ProfileCubit, ProfileState>(
      listener: (context, state) {
        if (state is ProfilePermissionDenied) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              backgroundColor: AppColors.base.deep,
              content: Text(
                AppTexts.cameraDeniedMessage,
                style: context.textStyles.body.regular.copyWith(color: AppColors.base.ink),
              ),
            ),
          );
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.base.abyss,
        body: AppBackground(
          child: SafeArea(
            child: BlocBuilder<GameCubit, GameState>(
              builder: (context, state) {
                if (state is! GameReady) return const SizedBox.shrink();
                return ListView(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
                  children: [
                    Row(
                      children: [
                        IconButton(
                          icon: Icon(Icons.arrow_back, color: AppColors.base.ink),
                          onPressed: () => context.safePop(),
                        ),
                        Text(
                          AppTexts.profile,
                          style: context.textStyles.display.hLg
                              .copyWith(color: AppColors.base.ink),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    _IdentitySection(state: state),
                    const SizedBox(height: 16),
                    _SettingsSection(state: state),
                    const SizedBox(height: 16),
                    const _LegalSection(),
                    const SizedBox(height: 16),
                    const _DangerSection(),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

class _IdentitySection extends StatefulWidget {
  const _IdentitySection({required this.state});
  final GameReady state;

  @override
  State<_IdentitySection> createState() => _IdentitySectionState();
}

class _IdentitySectionState extends State<_IdentitySection> {
  late TextEditingController _controller;
  final FocusNode _nameFocus = FocusNode();
  final FocusNode _dummy = FocusNode();

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.state.playerName);
    _nameFocus.addListener(_onFocusChanged);
  }

  @override
  void didUpdateWidget(_IdentitySection old) {
    super.didUpdateWidget(old);
    if (!_nameFocus.hasFocus && _controller.text != widget.state.playerName) {
      _controller.text = widget.state.playerName;
    }
  }

  void _onFocusChanged() {
    if (!_nameFocus.hasFocus) {
      context.read<GameCubit>().setPlayerName(_controller.text);
    }
  }

  void _releaseFocus() => _dummy.requestFocus();

  @override
  void dispose() {
    _nameFocus.removeListener(_onFocusChanged);
    _nameFocus.dispose();
    _dummy.dispose();
    _controller.dispose();
    super.dispose();
  }

  void _showAvatarSourceSheet(BuildContext context) {
    _releaseFocus();
    final profileCubit = context.read<ProfileCubit>();
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.base.deep,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (sheetContext) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: Icon(Icons.photo_camera_outlined, color: AppColors.base.ink),
              title: Text(
                AppTexts.takePhoto,
                style: sheetContext.textStyles.body.semi
                    .copyWith(color: AppColors.base.ink),
              ),
              onTap: () {
                sheetContext.safePop();
                profileCubit.pickAvatar(fromCamera: true);
              },
            ),
            ListTile(
              leading: Icon(Icons.photo_library_outlined, color: AppColors.base.ink),
              title: Text(
                AppTexts.fromGallery,
                style: sheetContext.textStyles.body.semi
                    .copyWith(color: AppColors.base.ink),
              ),
              onTap: () {
                sheetContext.safePop();
                profileCubit.pickAvatar(fromCamera: false);
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        children: [
          Focus(focusNode: _dummy, child: const SizedBox.shrink()),
          GestureDetector(
            onTap: () => _showAvatarSourceSheet(context),
            child: CircleAvatar(
              radius: 48,
              backgroundColor: AppColors.base.chipBg,
              backgroundImage: widget.state.avatarPath != null
                  ? FileImage(File(widget.state.avatarPath!))
                  : null,
              child: widget.state.avatarPath == null
                  ? Icon(Icons.person_outline, size: 48, color: AppColors.base.inkSoft)
                  : null,
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _controller,
            focusNode: _nameFocus,
            maxLength: 20,
            textAlign: TextAlign.center,
            textInputAction: TextInputAction.done,
            style: context.textStyles.display.hMd
                .copyWith(color: AppColors.base.ink),
            decoration: InputDecoration(
              hintText: AppTexts.nameHint,
              hintStyle: context.textStyles.display.hMd
                  .copyWith(color: AppColors.base.inkSoft),
              counterText: '',
              border: InputBorder.none,
              enabledBorder: InputBorder.none,
              focusedBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: AppColors.brand.cyan, width: 1.5),
              ),
              contentPadding: EdgeInsets.zero,
              isDense: true,
            ),
            onSubmitted: (v) {
              context.read<GameCubit>().setPlayerName(v);
              _releaseFocus();
            },
            onTapOutside: (_) => _releaseFocus(),
          ),
        ],
      ),
    );
  }
}

class _SettingsSection extends StatelessWidget {
  const _SettingsSection({required this.state});
  final GameReady state;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: _ToggleRow(
        label: AppTexts.sounds,
        value: state.soundEnabled,
        onChanged: (v) => context.read<GameCubit>().setSoundEnabled(v),
      ),
    );
  }
}

class _LegalSection extends StatelessWidget {
  const _LegalSection();

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        children: [
          _LinkRow(
            label: AppTexts.privacyPolicy,
            onTap: () => context.safePush(
              AppRoutes.webview,
              extra: (AppTexts.privacyPolicy, AppLinks.platformPrivacyPolicy),
            ),
          ),
          if (Platform.isIOS) ...[
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Divider(height: 1, thickness: 1, color: AppColors.base.line),
            ),
            _LinkRow(
              label: AppTexts.termsOfUse,
              onTap: () => context.safePush(
                AppRoutes.webview,
                extra: (AppTexts.termsOfUse, AppLinks.termsOfUse),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _DangerSection extends StatelessWidget {
  const _DangerSection();

  Future<void> _confirmDelete(BuildContext context) async {
    final gameCubit = context.read<GameCubit>();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: AppColors.base.deep,
        title: Text(
          AppTexts.deleteProfileTitle,
          style: dialogContext.textStyles.display.hMd.copyWith(color: AppColors.base.ink),
        ),
        content: Text(
          AppTexts.deleteProfileMessage,
          style: dialogContext.textStyles.body.regular.copyWith(color: AppColors.base.inkSoft),
        ),
        actions: [
          TextButton(
            onPressed: () => dialogContext.safePop(),
            child: Text(
              AppTexts.cancel,
              style: dialogContext.textStyles.body.semi.copyWith(color: AppColors.base.inkSoft),
            ),
          ),
          TextButton(
            onPressed: () => dialogContext.safePop(true),
            child: Text(
              AppTexts.deleteProfileConfirm,
              style: dialogContext.textStyles.body.semi.copyWith(color: AppColors.base.danger),
            ),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    await gameCubit.resetProgress();
    if (context.mounted) context.safeGo(AppRoutes.onboarding);
  }

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: GestureDetector(
        onTap: () => _confirmDelete(context),
        behavior: HitTestBehavior.opaque,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.delete_outline, size: 20, color: AppColors.base.danger),
            const SizedBox(width: 8),
            Text(
              AppTexts.deleteProfile,
              style: context.textStyles.body.semi.copyWith(color: AppColors.base.danger),
            ),
          ],
        ),
      ),
    );
  }
}

class _ToggleRow extends StatelessWidget {
  const _ToggleRow({required this.label, required this.value, required this.onChanged});
  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: context.textStyles.body.semi.copyWith(color: AppColors.base.ink),
        ),
        Switch(
          value: value,
          onChanged: onChanged,
          activeThumbColor: AppColors.brand.cyan,
        ),
      ],
    );
  }
}

class _LinkRow extends StatelessWidget {
  const _LinkRow({required this.label, required this.onTap});
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: context.textStyles.body.semi.copyWith(color: AppColors.base.ink),
          ),
          Icon(Icons.chevron_right, size: 20, color: AppColors.base.inkSoft),
        ],
      ),
    );
  }
}
