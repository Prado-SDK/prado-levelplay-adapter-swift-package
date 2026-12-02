// LevelPlay finds the adapter classes by name at runtime, so nothing references them at link time
// and a static link without -ObjC leaves them out. Referencing their class symbols here makes the
// linker load them. A class missing from the adapter binary fails the app's link.
extern char OBJC_CLASS_$_ISPradoCustomAdapter;
extern char OBJC_CLASS_$_ISPradoCustomBanner;
extern char OBJC_CLASS_$_ISPradoCustomInterstitial;
extern char OBJC_CLASS_$_ISPradoCustomRewardedVideo;

__attribute__((used)) static void *const pradoIronSourceAdapterClasses[] = {
    &OBJC_CLASS_$_ISPradoCustomAdapter,
    &OBJC_CLASS_$_ISPradoCustomBanner,
    &OBJC_CLASS_$_ISPradoCustomInterstitial,
    &OBJC_CLASS_$_ISPradoCustomRewardedVideo,
};
