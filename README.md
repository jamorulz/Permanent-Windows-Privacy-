This will PERMANENTLY free you from all of the Windows 11 telemetry/bloatware. This 3 part batch script requires Advanced Run to launch as Trusted Installer. 
Windows 11 telemetry/bloatware is so persistent because of how heavily it's protected. The deepest level of protection on Windows 11 is nt authority\system permission.
It's the highest since only system tasks such as Windows Kernel, Trusted Installer, system user, etc. have nt authority\system permissions. So the only way to truly remove these things is with nt authority\system permission.

These batch files use that to strip the telemetry/bloatware of ALL nt authority\system protection. Then by using Trusted Installer it's able to block nt authority\system from accessing it.
Since nt authority\system can't access it this means it's gone permanently. You'll even get prompts asking to add the bloatware after EVERY update. 
You'll gain anywhere from 15-30 gigs of storage back. Idle CPU usage with Opera GX and task manager goes to 10%, system only uses 1-2%. 
RAM usage goes to about 1-2 gigs MAX. Feel free to examine the code of everything.

The MasterPurge keeps Widgets and WebView2 but fully strips EVERYTHING down to base. The Full Master Purge fully removes widgets and edge web view 2.
The icon for the widgets panel will still exist but it will do nothing. You can figure out some way to remove it from the task bar.
You could also just remove the icon from the taskbar in settings. No promise that taking it off the task bar that way stays after an update.
