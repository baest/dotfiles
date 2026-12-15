for d in ROOT.20261201T0908 ROOT.20261202T0847 ROOT.20261203T0859 ROOT.20261204T0546 ROOT.20261205T0719 ROOT.20261207T0540 ROOT.20261208T1000; do
  echo $d
  sudo btrfs property set -f -ts /mnt/backup/btrbk_snapshots/$d ro false
  #sudo ls -al /mnt/backup/btrbk_snapshots/$d/var/cache/pacman/pkg
  sudo rm -R /mnt/backup/btrbk_snapshots/$d/var/cache/pacman/pkg
  sudo btrfs property set -f -ts /mnt/backup/btrbk_snapshots/$d ro true
done
