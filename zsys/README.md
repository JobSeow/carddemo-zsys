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

## Batch port (synced from the mainframe 2026-12-02)

After the port above, the batch side was ported on the mainframe and is now in this repo.
It was checked by exporting all 10 MATEAR.CARDDEMO source libraries
(CBL BMS BMSCPY CPY CSD JCL CTL ASM MACLIB PROC) and diffing every member.

- app/jcl (27 jobs) and app/proc/TRANREPT.prc: AWS.M2 -> MATEAR datasets, MATEARxx job
  names, MSGCLASS=X, /*JOBPARM, CYL -> TRK space, CICS file names in CLOSEFIL/OPENFIL
  (CICSTS61, MAR*), TRANREPT end date 2026-12-31
- app/asm/MVSWAIT.asm: comment trimmed so column 72 is blank (it was read as a continuation)
- app/ctl/REPROCT.ctl: comments moved off column 1 so `/*` isn't read as a JCL delimiter
- app/cpy/CUSTREC.cpy, CSLKPCDY.cpy: TAB characters replaced by one space, as on the mainframe
- MARBUPL.jcl  uploads the ported batch JCL, MARBSET and MARBCOMP (IEBUPDTE)
- MARBSET.jcl  builds the batch input files (reference data, daily transactions, DATEPARM)
- MARBCOMP.jcl assembles/compiles and links the batch programs into MATEAR.CARDDEMO.LOADLIB

Known mainframe quirks not mirrored here: BMSCPY(COADM01) holds both the COADM1 and COBIL0
maps and there is no BMSCPY(COBIL00); the pre-rename CO* programs and maps are still in
CBL/BMS next to the MAR* ones (identical to upstream).
