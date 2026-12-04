

class StarlinkModel {
  static bool hasCady(String hw){
    return !(
        hw.startsWith("rev4") || hw=="rev_mini_prod1" || hw.startsWith("mini1_")  || hw.startsWith("rev5_")
        || hw.startsWith("rev_mini2_")
    );
  }

  static const String _images = "assets/images/devices";
  static const String defaultDishImage = "$_images/dishy_v2.png";
  static const String defaultRouterImage = "$_images/router_gen2.png";

  /// Mini and Mini 2 report "mini1_*", "mini2_*" or "rev_mini*" hardware versions.
  static bool isMini(String hw){
    return hw.startsWith("mini") || hw.startsWith("rev_mini");
  }

  /// Image of the dish family for a hardware version. Families are matched by prefix, as the
  /// Starlink app does. The legacy "hp_flat" key selects HP flat directly.
  /// For other HP hardware versions, [actuated] distinguishes the two images.
  static String dishImage(String hw, {bool actuated = true}){
    if (hw.startsWith("hp"))
      return hw == "hp_flat" || !actuated
          ? "$_images/dishy_hp_flat.png"
          : "$_images/dishy_hp.png";
    if (hw.startsWith("rev1") || hw.startsWith("rev2"))
      return "$_images/dishy_v2.png";
    if (hw.startsWith("rev3"))
      return "$_images/dishy_v3.png";
    if (hw.startsWith("rev4_hp"))
      return "$_images/dishy_v4_hp.png";
    if (hw.startsWith("rev4"))
      return "$_images/dishy_v4.png";
    if (hw.startsWith("rev5"))
      return "$_images/dishy_v5.png";
    if (isMini(hw))
      return "$_images/dishy_mini.png";
    return defaultDishImage;
  }

  /// Image of the router for a hardware version, as mapped by the Starlink app:
  /// v1..v3 Gen 1..3, v5 Router Mini, v7* Gen 4. v4, mini_cohoused_1 and v6* are the routers
  /// built into Mini and Mini 2, shown as the Mini dish.
  static String routerImage(String hw){
    switch (hw) {
      case "v1": return "$_images/router_gen1.png";
      case "v2": return "$_images/router_gen2.png";
      case "v3": return "$_images/router_gen3.png";
      case "v4":
      case "mini_cohoused_1": return "$_images/dishy_mini.png";
      case "v5": return "$_images/router_mini.png";
    }
    if (hw.startsWith("v7"))
      return "$_images/router_gen4.png";
    if (hw.startsWith("v6"))
      return "$_images/dishy_mini.png";
    return defaultRouterImage;
  }
}