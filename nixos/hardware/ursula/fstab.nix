{ ... }:
{
  fileSystems = {
    "/mnt/nextcloud" = {
      device = "/dev/disk/by-uuid/ef5d4437-f116-49ba-ac18-7b613c358b47";
      fsType = "auto";
      options = ["nofail"];
    };
    "/mnt/nextcloud-backup" = {
      device = "/dev/disk/by-uuid/ee2cc0f5-a3d4-4662-8dca-c52e80d1b42b";
      fsType = "auto";
      options = ["nofail"];
    };
    "/mnt/maddyflix-1" = {
      device = "/dev/disk/by-uuid/143aff1d-5ce9-4a7d-9b49-56558043cc8f";
      fsType = "auto";
      options = ["nofail"];
    };
    "/mnt/maddyflix-2" = {
      device = "/dev/disk/by-uuid/0f434cfc-95e8-4749-abcf-52f1a9ab39a9";
      fsType = "auto";
      options = ["nofail"];
    };
    "/mnt/maddyflix-3" = {
      device = "/dev/disk/by-uuid/2a647e4a-b04f-4431-a278-fae11a84b250";
      fsType = "auto";
      options = ["nofail"];
    };
  };
}
