{ ... }:
{
  fileSystems."/mnt/backup" = {
    device = "/dev/disk/by-uuid/3e467e3b-a816-410b-b45d-45372b46b3f5";
    fsType = "ext4";
    options = ["nofail"];
  };
}
