GENSET AI DESK 4.0 TEST - SOURCE PACKAGE

IMPORTANT
This ZIP contains source code and Windows build scripts. It is NOT a prebuilt installer.
Do not overwrite or copy this test version's database into the 3.2 data directory.
4.0 test data is stored separately under %LOCALAPPDATA%\GensetAIDesk4_Test.

BUILD ON WINDOWS
1. Extract this ZIP to a normal folder.
2. Install Python 3.11 or 3.12 and enable Add python.exe to PATH.
3. Double-click build_windows.bat.
4. When the build completes, run dist\GENSET_AI_DESK\GENSET_AI_DESK.exe.

NIGHTLY QUALITY-LEAD SEARCH
1. Start the app and configure DeepSeek API and Brave Search API credentials in AI Model Center.
2. Enable nightly search and save a specific country/market and target-customer instruction.
3. Build the EXE first.
4. Run INSTALL_NIGHTLY_TASK.bat from the built application folder to register the daily Windows task.
5. Use UNINSTALL_NIGHTLY_TASK.bat to remove it. The PC must be powered on and connected to the internet at the scheduled time.

SAFETY
- AI-discovered companies remain in the review queue; they are not automatically imported into CRM.
- Company dynamics do not run on a periodic schedule.
- Do not upload API keys, local databases, customer records, or logs to GitHub.
- Windows Task Scheduler, notifications, and the EXE still require testing on a real Windows machine.
