# Overwatch Middle East Server Blocker

A small Windows script that stops Overwatch from connecting to the Middle East (Saudi) servers. It's for players who keep getting locked to those servers when they should be playing on Europe.

## How to use

1. Download [Block-OW-MiddleEast.bat](Block-OW-MiddleEast.bat) (open it, then click the download button).
2. Close Overwatch.
3. Double-click the file and accept the admin prompt. Changing the firewall needs admin rights.
4. Enter your Overwatch install location, for example `C:\Program Files (x86)\Overwatch`.
5. When it says **Done**, start the game.

Windows may show a SmartScreen warning because the script isn't signed. It's plain text, so you can open it in Notepad and read it before running it.

## What it does

It adds one outbound Windows Firewall rule named `Block OW Middle East`. The rule blocks UDP traffic from `Overwatch.exe` to Google Cloud's Doha (`me-central1`) and Dammam (`me-central2`) IP ranges. Other programs aren't affected, and no game files are changed.

Running the script again replaces the old rule instead of adding a duplicate.

## Check which server you're on

Press **Ctrl + Shift + N** in-game to open the network graph. The top left shows the server's IP address with a short server code in brackets next to it. Press the same keys again to close it.

The Saudi server shows up as **GMEC2**. If you see that code, you're on the server this script is meant to block.

Use it to check your server region before and after running the script. If you still land on a Middle East server, note the IP and code and [open an issue](https://github.com/CodingDominus/overwatch-middle-east-blocker/issues) so the list can be updated.

## How to undo it

Open PowerShell as administrator and run:

```powershell
Remove-NetFirewallRule -DisplayName "Block OW Middle East"
```

You can also delete the rule under **Outbound Rules** in *Windows Defender Firewall with Advanced Security*.

## Good to know

- The script only blocks connections. It can't choose which server the game picks instead.
- If you join a friend whose match is on a Middle East server, you won't be able to connect to it.
- If you move or reinstall Overwatch somewhere else, run the script again.
- The IP ranges were checked against [Google's published list](https://www.gstatic.com/ipranges/cloud.json) on 2026-12-22. They can change, so if it stops working, the list may need an update.

Not affiliated with or endorsed by Blizzard Entertainment. Use at your own risk.

## License

[MIT](LICENSE)
