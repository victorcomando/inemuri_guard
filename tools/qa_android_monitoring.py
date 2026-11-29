"""Smoke-test the Android release APK with only the relevant sensor granted."""
import argparse
import re
import subprocess
import time
import xml.etree.ElementTree as ET

PACKAGE = "io.github.victorcomando.inemuri_guard"
NAMESPACE = "com.toriumi.inemuri_guard"


def adb(*args):
    return subprocess.run(
        ["adb", *args], check=True, capture_output=True, text=True, timeout=65
    ).stdout


def poll(probe, description, seconds=30):
    deadline = time.monotonic() + seconds
    while time.monotonic() < deadline:
        result = probe()
        if result:
            return result
        time.sleep(1)
    raise AssertionError(f"Timed out waiting for {description}")


def find(label):
    try:
        adb("shell", "uiautomator", "dump", "/sdcard/inemuri-qa.xml")
        xml = adb("shell", "cat", "/sdcard/inemuri-qa.xml")
        for node in ET.fromstring(xml).iter("node"):
            values = (node.get("text", ""), node.get("content-desc", ""))
            if not any(label in value.splitlines() for value in values):
                continue
            left, top, right, bottom = map(int, re.findall(r"\d+", node.get("bounds", "")))
            if left < right and top < bottom:
                return (left + right) // 2, (top + bottom) // 2
    except (subprocess.CalledProcessError, ET.ParseError):
        pass
    return None


def tap(label, scroll=False):
    def locate():
        position = find(label)
        if position is None and scroll:
            adb("shell", "input", "swipe", "520", "1420", "520", "530", "450")
        return position

    x, y = poll(locate, label, seconds=55)
    adb("shell", "input", "tap", str(x), str(y))


def grant(permission):
    adb("shell", "pm", "grant", PACKAGE, f"android.permission.{permission}")


def reset(*permissions):
    assert "Success" in adb("shell", "pm", "clear", PACKAGE)
    for permission in {"CAMERA", "RECORD_AUDIO"} - set(permissions):
        adb("shell", "pm", "revoke", PACKAGE, f"android.permission.{permission}")
    adb("logcat", "-b", "crash", "-c")
    for permission in (*permissions, "POST_NOTIFICATIONS"):
        grant(permission)
    adb("shell", "am", "start", "-W", "-n", f"{PACKAGE}/{NAMESPACE}.MainActivity")
    tap("Agree and start")
    tap("Dismiss for now")


def service_running(name):
    status = adb("shell", "dumpsys", "activity", "services", f"{NAMESPACE}.{name}")
    return "ServiceRecord{" in status and "isForeground=true" in status


def assert_no_crash():
    crashes = adb("logcat", "-b", "crash", "-d")
    assert PACKAGE not in crashes, crashes


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("apk")
    parser.add_argument("--baseline", action="store_true")
    args = parser.parse_args()
    assert "Success" in adb("install", args.apk)
    try:
        adb("shell", "wm", "size", "1080x1920")
        adb("shell", "wm", "density", "360")
        reset("CAMERA")
        tap("Start monitoring", scroll=True)
        if args.baseline:
            def permission_crash():
                log = adb("logcat", "-b", "crash", "-d")
                return PACKAGE in log and "SecurityException" in log and "RECORD_AUDIO" in log

            poll(permission_crash, "v1.9.2 crash requiring RECORD_AUDIO")
            print("Reproduced v1.9.2 crash with CAMERA granted and RECORD_AUDIO denied")
            return

        poll(lambda: service_running("EyeService"), "camera foreground service")
        tap("Stop monitoring", scroll=True)
        poll(lambda: not service_running("EyeService"), "camera foreground service to stop")
        assert_no_crash()
        print("Camera-only permission: start and stop passed")

        reset("RECORD_AUDIO")
        tap("Settings")
        tap("Experimental features (beta)", scroll=True)
        tap("Start microphone detection", scroll=True)
        poll(lambda: service_running("BreathingService"), "microphone foreground service")
        tap("Stop", scroll=True)
        poll(lambda: not service_running("BreathingService"), "microphone foreground service to stop")
        assert_no_crash()
        print("Microphone-only permission: start and stop passed")
    except Exception:
        print(adb("logcat", "-b", "crash", "-d"))
        try:
            print(adb("shell", "uiautomator", "dump", "/sdcard/inemuri-qa.xml"))
            print(adb("shell", "cat", "/sdcard/inemuri-qa.xml"))
        except subprocess.CalledProcessError:
            pass
        raise
    finally:
        adb("uninstall", PACKAGE)


if __name__ == "__main__":
    main()
