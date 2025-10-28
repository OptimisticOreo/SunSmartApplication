{ pkgs, ... }: {
  # See https://developers.google.com/idx/guides/customize-idx-env
  # for more details on customizing your environment.
  extensions = [
    "google.idx.extensions.flutter",
    "google.idx.extensions.android"
  ];
  # A small change to trigger a rebuild
}
