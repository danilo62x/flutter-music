import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../domain/models/user_profile.dart';
import '../view_models/profile_view_model.dart';

/// Profile / settings tab: account, audio quality, downloads and theme.
/// Rendered as the body of the navigation shell (the "Biblioteca" tab).
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final vm = context.watch<ProfileViewModel>();

    return CustomScrollView(
      slivers: <Widget>[
        SliverAppBar(
          pinned: true,
          titleSpacing: 20,
          title: Text(
            'Sua biblioteca',
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          actions: <Widget>[
            IconButton(onPressed: () {}, icon: const Icon(Icons.edit_outlined)),
            const SizedBox(width: 8),
          ],
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
          sliver: SliverList(
            delegate: SliverChildListDelegate(<Widget>[
              _ProfileCard(profile: vm.profile),
              const SizedBox(height: 20),
              _SectionLabel(text: 'Qualidade de áudio'),
              const SizedBox(height: 10),
              _QualitySelector(vm: vm),
              const SizedBox(height: 24),
              _SectionLabel(text: 'Downloads'),
              const SizedBox(height: 10),
              _SettingsCard(
                children: <Widget>[
                  SwitchListTile(
                    value: vm.downloadOverWifiOnly,
                    onChanged: vm.setDownloadOverWifiOnly,
                    secondary: const Icon(Icons.wifi),
                    title: const Text('Baixar só no Wi-Fi'),
                    subtitle: const Text('Evita gastar dados móveis'),
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(Icons.download_done),
                    title: const Text('Músicas baixadas'),
                    subtitle: Text(
                      '${vm.downloads} músicas · '
                      '${vm.storageUsedGb.toStringAsFixed(1)} GB usados',
                    ),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {},
                  ),
                ],
              ),
              const SizedBox(height: 24),
              _SectionLabel(text: 'Preferências'),
              const SizedBox(height: 10),
              _SettingsCard(
                children: <Widget>[
                  SwitchListTile(
                    value: vm.darkTheme,
                    onChanged: vm.setDarkTheme,
                    secondary: const Icon(Icons.dark_mode_outlined),
                    title: const Text('Tema escuro'),
                    subtitle: const Text('Combina com o sistema'),
                  ),
                  const Divider(height: 1),
                  SwitchListTile(
                    value: vm.explicitAllowed,
                    onChanged: vm.setExplicitAllowed,
                    secondary: const Icon(Icons.explicit),
                    title: const Text('Conteúdo explícito'),
                    subtitle: const Text('Permitir faixas marcadas'),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              _SectionLabel(text: 'Conta'),
              const SizedBox(height: 10),
              _SettingsCard(
                children: <Widget>[
                  ListTile(
                    leading: const Icon(Icons.workspace_premium_outlined),
                    title: const Text('Assinatura'),
                    subtitle: Text(vm.profile.plan),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {},
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(Icons.lock_outline),
                    title: const Text('Privacidade e segurança'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {},
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(Icons.logout),
                    title: const Text('Sair'),
                    onTap: () {},
                  ),
                ],
              ),
            ]),
          ),
        ),
      ],
    );
  }
}

class _ProfileCard extends StatelessWidget {
  const _ProfileCard({required this.profile});

  final UserProfile profile;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: <Color>[
            profile.gradientStart.withValues(alpha: 0.9),
            profile.gradientEnd.withValues(alpha: 0.9),
          ],
        ),
      ),
      child: Column(
        children: <Widget>[
          Row(
            children: <Widget>[
              Container(
                width: 68,
                height: 68,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withValues(alpha: 0.2),
                  border: Border.all(color: Colors.white, width: 2),
                ),
                child: Text(
                  profile.initials,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      profile.name,
                      style: theme.textTheme.titleLarge?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      profile.handle,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: Colors.white.withValues(alpha: 0.85),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.22),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          const Icon(Icons.workspace_premium,
                              size: 15, color: Colors.white),
                          const SizedBox(width: 5),
                          Text(
                            profile.plan,
                            style: theme.textTheme.labelMedium?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Row(
            children: <Widget>[
              _Stat(value: '${profile.playlists}', label: 'Playlists'),
              const _StatDivider(),
              _Stat(value: '${profile.followers}', label: 'Seguidores'),
              const _StatDivider(),
              _Stat(value: '${profile.following}', label: 'Seguindo'),
            ],
          ),
        ],
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Expanded(
      child: Column(
        children: <Widget>[
          Text(
            value,
            style: theme.textTheme.titleLarge?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: theme.textTheme.bodySmall?.copyWith(
              color: Colors.white.withValues(alpha: 0.85),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatDivider extends StatelessWidget {
  const _StatDivider();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1,
      height: 32,
      color: Colors.white.withValues(alpha: 0.3),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Text(
      text,
      style: theme.textTheme.titleMedium?.copyWith(
        fontWeight: FontWeight.w700,
      ),
    );
  }
}

class _QualitySelector extends StatelessWidget {
  const _QualitySelector({required this.vm});

  final ProfileViewModel vm;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: SegmentedButton<AudioQuality>(
        showSelectedIcon: false,
        segments: const <ButtonSegment<AudioQuality>>[
          ButtonSegment<AudioQuality>(
            value: AudioQuality.normal,
            label: Text('Normal'),
          ),
          ButtonSegment<AudioQuality>(
            value: AudioQuality.high,
            label: Text('Alta'),
          ),
          ButtonSegment<AudioQuality>(
            value: AudioQuality.lossless,
            label: Text('Lossless'),
          ),
        ],
        selected: <AudioQuality>{vm.quality},
        onSelectionChanged: (selection) => vm.setQuality(selection.first),
      ),
    );
  }
}

class _SettingsCard extends StatelessWidget {
  const _SettingsCard({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Material(
      color: scheme.surfaceContainerLow,
      clipBehavior: Clip.antiAlias,
      borderRadius: BorderRadius.circular(20),
      child: Column(children: children),
    );
  }
}
