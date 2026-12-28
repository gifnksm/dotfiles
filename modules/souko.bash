# shellcheck source-path=SCRIPTDIR/..

install_package_by_spec <<END
    arch: souko-bin@aur
    ubuntu-24.04: souko@cargo
    debian-12: souko@cargo
    rocky-9: souko@cargo
END

assert_command souko

ensure_symlink_to_config_exists .local/bin/cleanup-repos
