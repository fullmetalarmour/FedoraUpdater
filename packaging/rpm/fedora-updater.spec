%global debug_package %{nil}

Name:           fedora-updater
Version:        0.3.0
Release:        1%{?dist}
Summary:        Graphical update manager for Fedora Linux

License:        BSD-3-Clause
URL:            https://gitlab.com/fullmetalarmour/fedoraupdater
Source0:        %{name}-%{version}.tar.gz

BuildRequires:  ghc
BuildRequires:  ghc-gi-gtk4-devel
BuildRequires:  ghc-gi-gio-devel
BuildRequires:  ghc-haskell-gi-base-devel
BuildRequires:  ghc-process-devel
BuildRequires:  ghc-text-devel
BuildRequires:  gcc
BuildRequires:  patchelf

Requires:       alacritty
Requires:       dnf
Requires:       sudo
Requires:       flatpak
Requires:       fwupd

%description
FedoraUpdater provides a lightweight graphical interface
for native Fedora system, Flatpak and firmware updates.

Written in Haskell using GTK4, it preserves native terminal
interaction, transparency and user control.

%prep
%autosetup

%build
ghc -dynamic -Wall FedoraUpdater.hs -o fedora-updater

# Normalize GHC library search paths.
rpath=$(patchelf --print-rpath fedora-updater)
rpath=$(echo "$rpath" | tr ':' '\n' | while IFS= read -r path; do
    [ -n "$path" ] || continue
    path=$(realpath -m "$path")
    case "$path" in
        /usr/lib64|/usr/lib|/lib64|/lib) continue ;;
    esac
    echo "$path"
done | sort -u | paste -sd ':' -)

patchelf --set-rpath "$rpath" fedora-updater

%install
install -Dm755 fedora-updater \
    %{buildroot}%{_bindir}/fedora-updater

mkdir -p %{buildroot}%{_datadir}/applications

cat > %{buildroot}%{_datadir}/applications/fedora-updater.desktop <<'EOF'
[Desktop Entry]
Type=Application
Name=FedoraUpdater
Comment=Fedora system update manager
Exec=fedora-updater
Icon=system-software-update
Terminal=false
Categories=System;
EOF

%files
%license LICENSE
%doc README.md
%{_bindir}/fedora-updater
%{_datadir}/applications/fedora-updater.desktop

%changelog
* Wed Dec 30 2026 Fullmetalarmour - 0.3.0-1
- Introduce redesigned graphical interface.
- Add traditional menu bar and icon-based toolbar.
- Add status bar and application version information.
- Normalize GHC library search paths dynamically.
- Add GIO and Text build dependencies.
