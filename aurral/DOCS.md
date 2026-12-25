# Aurral

## First start
1. Start the app and wait for the log to show the server is up.
2. Select **Open web UI** (port 3001) and create the admin account.
   Do this right away, before anyone else on your network does.
3. Optional: connect Lidarr under Aurral's settings, using an address such as
   `http://<home-assistant-ip>:8686` and your API key.

## Storage
- Settings and database: the app's private `/data/aurral`, included in backups.
  The app stops briefly during a backup so the database is copied safely.
- Music: `/media/aurral` by default. It is part of the *media* folder in backups.

## Sharing files with Lidarr or download clients
They must see the same files. If another app reports a different path, set
**Path mappings**, for example `/downloads|/share/downloads`.
Files held in another app's private storage cannot be reached.

## No sidebar panel
Ingress is not enabled. Aurral fixes its URL path when it is built, while
Ingress assigns a different path on each installation.

## Updating
The repository checks daily for a new stable Aurral release. When the app
store shows the update, install it from there. Back up first: upgrades can
change the database.
