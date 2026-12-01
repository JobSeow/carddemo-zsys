# ZSYS port of CardDemo (user MATEAR)

Branch `zsys-port`, based on upstream `main` (59cc6c2).

Commits:
1. Earlier changes found on the mainframe (made with Codex before this port).
2. The port: CICS names CO*/CC* -> MAR*, datasets AWS.M2 -> MATEAR, compile fixes.

Every file in app/ on this branch is the exact content exported from the mainframe
(MATEAR.CARDDEMO.CBL/BMS/CPY/CSD/JCL), so `git diff main zsys-port` shows what is really there.

- MAPPING.csv  every old -> new name
- marify.py    the renaming script
- mkdata.py    generates MARDATA.jcl from app/data/EBCDIC
- MARCOMP.jcl  compiles all maps and programs with the ZSYS procs
- MARDATA.jcl  defines and loads the VSAM files
- MAREXPRT.jcl exports all source members to one file for download
