========================================
Tape backup for homefolders and projects
========================================

Snapshots of the home folders are taken daily, weekly and monthly (see :doc:`zfs_snapshots`). They are written to tape at irregular intervals. Overview of the backups, last updated in October 2025:

+---------------------+---------------------------------------------+---------------------------------------+
| Date                | What                                        | Notes                                 |
+=====================+=============================================+=======================================+
| 08-10-2025          | Full backups of project folders             | Being done by Ameer, not confirmed yet|
+---------------------+---------------------------------------------+---------------------------------------+
| 08-10-2025          | Full backup of homefolders                  | Confirmed written to tape             |
+---------------------+---------------------------------------------+---------------------------------------+
| 04-10-2024          | Snapshots of homefolders and projects < 1TB | Confirmed and written to tape         |
+---------------------+---------------------------------------------+---------------------------------------+

The full backup of October 2025 is meant as the basis for incremental snapshot backups.

The process of creating tape backups is as follows:

1. Generate snapshots for the folders to be backed up.

2. Ask Ameer to which location the data should be written. Ameer will typically
   make a mounted folder available on the system.

3. Once the data is in that folder, tell Ameer, who will write it to tape.

4. Verify with Ameer that the data has been written to tape.


Contact person and responsible for doing tape backups is Marek Oerlemans, reachable via nki-ai slack, teams or email.
