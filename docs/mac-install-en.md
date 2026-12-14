# Install StreamNexus on a Mac

[Português](mac-install-pt.md) · **English**

For Macs with an Apple chip (M1 or newer). There are two ways. Both install the same app, and neither turns off any Mac protection.

| | Way A: Terminal | Way B: by hand |
|---|---|---|
| What you do | Paste one line and answer two questions | Drag the app and allow it the first time |
| Mac warning when opening | Does not appear | Appears once |

## Why does the Mac warn me?

Apple only scans apps from developers who pay for a yearly membership, and StreamNexus does not have one. The warning means **"Apple has not verified this app"**. It does not mean a virus was found.

Nobody should ask you for blind trust, so install only from this official page. Way A checks by itself that the file is exactly the one published here.

## Way A: Terminal

1. Press **⌘ + Space**, type `Terminal` and press Enter.
2. Copy this line, paste it into Terminal and press Enter:

   ```
   /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/NightmareFTW/StreamNexus-releases/main/install-mac.sh)"
   ```

3. The installer explains what it will do and asks before downloading and before installing. Answer `y` and Enter to accept. Any other answer cancels.

If the Mac warns you about pasting text into Terminal, that is normal: it shows this to people who rarely use Terminal, whatever the command.

**What it does:** downloads the newest version from GitHub, checks its fingerprint (SHA-256), copies it to Applications, deletes the temporary files and opens the app.

**What it does not do:** it turns off no protection, never asks for your password, uses no administrator rights, and does not touch your other apps or files. You can [read the installer](../install-mac.sh) before running it.

> Never paste Terminal commands from sites or people you do not trust, even if they look like this one.

## Way B: by hand

**1.** From the [releases page](https://github.com/NightmareFTW/StreamNexus-releases/releases), download the newest `StreamNexus-<version>-arm64.dmg`. Open it and drag StreamNexus onto Applications.

![Drag StreamNexus onto Applications](../screenshots/mac-1-dmg.png)

**2.** Open StreamNexus from Applications. This warning appears: click **Done**. Do not click the blue button, which moves the app to the Trash.

![Warning: StreamNexus Not Opened](../screenshots/mac-2-warning-en.png)

**3.** Open **System Settings → Privacy & Security** and scroll down to **Security**. Next to "StreamNexus was blocked", click **Open Anyway**.

![Privacy & Security with the Open Anyway button](../screenshots/mac-3-settings-en.png)

**4.** When asked, click **Open Anyway** again (the middle button). The Mac may ask for your password or Touch ID: that request comes from macOS itself.

![Confirmation with Open Anyway in the middle](../screenshots/mac-4-confirm-en.png)

You only do this once, and only StreamNexus is allowed. Other apps are still checked as before.

## If something fails

- **I clicked "Move to Trash":** nothing is lost. Drag StreamNexus onto Applications again.
- **There is no "Open Anyway" button in Settings:** try to open StreamNexus first. The button only appears after the warning and goes away after a while.
- **"Is damaged and can't be opened":** delete that copy and use way A, which checks that the file arrived complete.
- **Intel Macs** are not supported.
