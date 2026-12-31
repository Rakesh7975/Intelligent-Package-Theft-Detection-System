DOORSTEP GUARD - UPGRADED MINI PROJECT

REQUIREMENTS
- Java JDK 17 or newer
- Windows: double-click START_SERVER.bat
- Mac/Linux: run ./START_SERVER_MAC_LINUX.sh

START
1. Extract the ZIP completely.
2. Open the dg_work folder in VS Code.
3. Run START_SERVER.bat (Windows), or open a terminal in this folder and run:
   javac Server.java
   java Server
4. Open http://localhost:8091 in Chrome. Do not use Live Server for this version.
5. Keep the Java terminal open while using the website.

DEMO ADMIN LOGIN
Username: admin
Password: admin1234
Change this before exposing the demo publicly. The starter password is created only when no admin user exists in data.ser.

CUSTOMER
- Choose Create customer account.
- Create a username and password (minimum 6 characters).
- Log in to view packages assigned to that username or customer name, track packages and submit complaints.

ADMIN
- Log in using the demo administrator credentials.
- Register packages. In CUSTOMER NAME OR USERNAME, enter the customer's username or the exact full name used in registration.
- View all packages, simulate sensor readings, review alerts and update complaint statuses.

WEIGHT DETECTION THRESHOLDS
Remaining weight = current weight / expected weight * 100.
- Above 80%: NORMAL
- 50% to 80%: LOW
- 30% to below 50%: MEDIUM
- 20% to below 30%: HIGH
- 20% or below: CRITICAL and a theft alert is triggered.
A reading in the HIGH range plus motion, or repeated readings at or below 30%, also triggers a theft alert. Motion, night-time simulation and failed PIN attempts contribute to the risk score.
Example: expected 3.00 kg, current 0.50 kg => 16.67% remains => CRITICAL theft alert.

FEATURES
- Admin and customer accounts with role checks in the Java backend
- Package registration and PIN-based collection
- Customer package tracking
- Customer complaint submission and complaint status tracking
- Admin complaint management
- Simulated weight and motion analysis with risk levels
- Persistent local data in data.ser
- Responsive mobile-friendly interface

IMPORTANT LIMITATIONS / DEMO SAFETY
- This is an academic software prototype. Sensor readings are manually simulated; no real load cell, motion sensor, camera or ESP32 is connected.
- The app uses a lightweight local serialized data file and in-memory sessions, not a production database or production-grade identity system.
- Change the demo admin password before sharing. Do not use real personal information or real collection PINs. Do not expose this demo to the public internet for real deliveries.
- Existing data.ser from an earlier version may not be compatible with the upgraded data model. If startup reports a serialization error, stop the server and rename/delete data.ser to start a fresh demo store. This removes only the local demo records.
