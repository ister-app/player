import Cocoa
import FlutterMacOS

@main
class AppDelegate: FlutterAppDelegate {
  override func applicationShouldTerminateAfterLastWindowClosed(_ sender: NSApplication) -> Bool {
    return true
  }

  // Background mode (lib/utils/background): a login item cannot be given
  // arguments, so a launch at login is recognised here and its window taken
  // off screen; Dart finds it hidden and leaves it that way — or shows it
  // again when background mode is off.
  override func applicationDidFinishLaunching(_ notification: Notification) {
    super.applicationDidFinishLaunching(notification)
    let event = NSAppleEventManager.shared().currentAppleEvent
    if event?.eventID == kAEOpenApplication,
      event?.paramDescriptor(forKeyword: keyAEPropData)?.enumCodeValue == keyAELaunchedAsLogInItem
    {
      mainFlutterWindow?.orderOut(nil)
    }
  }

  // Clicking the Dock icon while the window is hidden behind the menu bar
  // icon brings it back; AppKit does not do that for an ordered-out window.
  override func applicationShouldHandleReopen(_ sender: NSApplication, hasVisibleWindows flag: Bool) -> Bool {
    if !flag {
      mainFlutterWindow?.makeKeyAndOrderFront(nil)
      NSApp.activate(ignoringOtherApps: true)
    }
    return true
  }

  override func applicationSupportsSecureRestorableState(_ app: NSApplication) -> Bool {
    return true
  }
}
