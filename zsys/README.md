# ZSYS environment for CardDemo (user MATEAR)

`app/` is the legacy baseline: upstream AWS CardDemo with the changes needed to run on
the ZSYS shared mainframe, matching the MATEAR.CARDDEMO source libraries
(CBL BMS BMSCPY CPY CSD JCL CTL ASM MACLIB PROC). Treat it as read-only. It is what
the Java version is measured against.

This folder holds the jobs that build the baseline, reset its data and capture its state,
so characterization tests can be re-run against both the COBOL and the Java version.

## Build
- MARCOMP.jcl   assembles the BMS maps and compiles the CICS programs (ZSYS procs DFHMAPS, CICSCOBC)
- MARBCOMP.jcl  assembles/compiles and links the batch programs into MATEAR.CARDDEMO.LOADLIB

## Test data (fixtures)
- MARDATA.jcl   deletes, defines and loads the online VSAM files (account, card, xref, customer, transactions)
- MARBSET.jcl   builds the batch input files (reference data, daily transactions, DATEPARM)

Running both puts the files back to a known starting state.

## Capture
- MAREXPRT.jcl  copies the CBL, BMS, CPY, CSD and JCL libraries into one sequential file for download

## Reference
- MAPPING.csv   upstream name -> ZSYS name for every CICS transaction, program, mapset and file.
  ZSYS only allows MAR* names, so the Java version must keep these names.

## Notes
- MATEAR has no USS (OpenMVS) access, so there is no SSH or Unix file system. Java on z/OS
  (JZOS batch or a CICS JVM server) needs that access granted first.
- Files are moved with IND$FILE (TN3270 file transfer). Downloads through the Mocha TN3270 app
  have inserted stray bytes; c3270/s3270 downloads have been clean.
- Mainframe quirks not mirrored in app/: BMSCPY(COADM01) holds both the COADM1 and COBIL0 maps
  and there is no BMSCPY(COBIL00); the pre-rename CO* programs and maps are still in CBL/BMS
  next to the MAR* ones (identical to upstream).
