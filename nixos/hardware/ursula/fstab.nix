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
      device = "/dev/disk/by-uuid/99ecce77-8528-4fe7-bb67-841a0af55a65";
      fsType = "auto";
      options = ["nofail"];
    };
    "/mnt/maddyflix-2" = {
      device = "/dev/disk/by-uuid/66db9210-6e41-4833-bd35-f46f0ec5e6af";
      fsType = "auto";
      options = ["nofail"];
    };
    "/mnt/maddyflix-3" = {
      device = "/dev/disk/by-uuid/10050411-6d13-40c1-9725-e29a36c8fe4c";
      fsType = "auto";
      options = ["nofail"];
    };
  };
}
