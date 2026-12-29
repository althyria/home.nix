{pkgs, ...}: {
  home.packages = with pkgs; [
    mpd
    mpc
    ncmpcpp
  ];

  # We have no systemd for services.mpd, so .xinitrc starts it.
  # celadon scans the library, we fetch its database and play the files over NFS.
  xdg.configFile."mpd/mpd.conf".text = ''
    bind_to_address "127.0.0.1"
    music_directory "nfs://celadon.home.arpa/srv/multimedia/library/music"
    playlist_directory "~/.local/share/mpd/playlists"
    state_file "~/.local/share/mpd/state"

    database {
      plugin "proxy"
      host "celadon.home.arpa"
      port "6600"
    }

    audio_output {
      type "pipewire"
      name "pipewire"
    }
  '';

  # MPD doesn't create its own directories.
  xdg.dataFile."mpd/playlists/.keep".text = "";
}
