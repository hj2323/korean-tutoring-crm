trigger Account_LocationToTimezone_AutoFinder on Account (before insert, before update) {
    AccountTimezoneFinder.updateTimezoneFromLocation(Trigger.new);
}