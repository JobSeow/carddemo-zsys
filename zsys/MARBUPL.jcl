//MATEARBU JOB (529),'MAR BATCH UPLOAD',CLASS=A,MSGCLASS=X,
//             MSGLEVEL=(1,1),NOTIFY=&SYSUID
/*JOBPARM LINES=999
//JCL      EXEC PGM=IEBUPDTE,PARM=MOD
//SYSPRINT DD SYSOUT=*
//SYSUT1   DD DISP=OLD,DSN=MATEAR.CARDDEMO.JCL
//SYSUT2   DD DISP=OLD,DSN=MATEAR.CARDDEMO.JCL
//SYSIN    DD DATA,DLM=@@
./ REPL NAME=CBEXPORT
//MATEAREX JOB 'Export Customer Data for Migration',CLASS=A,MSGCLASS=X,
// NOTIFY=&SYSUID
/*JOBPARM LINES=999
//******************************************************************
//* Copyright Amazon.com, Inc. or its affiliates.
//* All Rights Reserved.
//*
//* Licensed under the Apache License, Version 2.0 (the "License").
//* You may not use this file except in compliance with the License.
//* You may obtain a copy of the License at
//*
//*    http://www.apache.org/licenses/LICENSE-2.0
//*
//* Unless required by applicable law or agreed to in writing,
//* software distributed under the License is distributed on an
//* "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND,
//* either express or implied. See the License for the specific
//* language governing permissions and limitations under the License
//* *******************************************************************
//* EXPORT CUSTOMER DATA FROM VSAM FILES TO MULTI-RECORD EXPORT FILE
//* FOR BRANCH MIGRATION OR DATA TRANSFER PURPOSES
//* *******************************************************************
//* STEP 1: DEFINE VSAM CLUSTER FOR EXPORT FILE
//* *******************************************************************
//STEP01   EXEC PGM=IDCAMS
//SYSPRINT DD SYSOUT=*
//SYSIN    DD *
  DELETE MATEAR.CARDDEMO.EXPORT.DATA CLUSTER PURGE
  SET MAXCC = 0

  DEFINE CLUSTER (NAME(MATEAR.CARDDEMO.EXPORT.DATA) -
                  INDEXED -
                  KEYS(4 28) -
                  RECORDSIZE(500 500) -
                  TRACKS(150 75) -
                  FREESPACE(10 10) -
                  SHAREOPTIONS(2 3)) -
         DATA (NAME(MATEAR.CARDDEMO.EXPORT.DATA.DATA)) -
         INDEX (NAME(MATEAR.CARDDEMO.EXPORT.DATA.INDEX))
/*
//* *******************************************************************
//* STEP 2: RUN EXPORT PROGRAM
//* *******************************************************************
//STEP02 EXEC PGM=CBEXPORT
//STEPLIB  DD DISP=SHR,
//         DSN=MATEAR.CARDDEMO.LOADLIB
//*
//* INPUT VSAM FILES
//*
//CUSTFILE DD DISP=SHR,
//         DSN=MATEAR.CARDDEMO.CUSTDATA.VSAM.KSDS
//ACCTFILE DD DISP=SHR,
//         DSN=MATEAR.CARDDEMO.ACCTDATA.VSAM.KSDS
//XREFFILE DD DISP=SHR,
//         DSN=MATEAR.CARDDEMO.CARDXREF.VSAM.KSDS
//TRANSACT DD DISP=SHR,
//         DSN=MATEAR.CARDDEMO.TRANSACT.VSAM.KSDS
//CARDFILE DD DISP=SHR,
//         DSN=MATEAR.CARDDEMO.CARDDATA.VSAM.KSDS
//*
//* OUTPUT EXPORT VSAM FILE
//*
//EXPFILE  DD DISP=SHR,
//         DSN=MATEAR.CARDDEMO.EXPORT.DATA
//*
//* SYSTEM OUTPUT
//*
//SYSOUT   DD SYSOUT=*
//SYSPRINT DD SYSOUT=*
//*
//*
//* Ver: CardDemo_v2.0-44-gb6e9c27-254 Date: 2025-10-16 14:07:18 CDT
//*
./ REPL NAME=CBIMPORT
//MATEARIM JOB 'Import CARDDEMO Data',CLASS=A,MSGCLASS=X,
// NOTIFY=&SYSUID
/*JOBPARM LINES=999
//******************************************************************
//* Copyright Amazon.com, Inc. or its affiliates.
//* All Rights Reserved.
//*
//* Licensed under the Apache License, Version 2.0 (the "License").
//* You may not use this file except in compliance with the License.
//* You may obtain a copy of the License at
//*
//*    http://www.apache.org/licenses/LICENSE-2.0
//*
//* Unless required by applicable law or agreed to in writing,
//* software distributed under the License is distributed on an
//* "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND,
//* either express or implied. See the License for the specific
//* language governing permissions and limitations under the License
//* *******************************************************************
//* IMPORT CUSTOMER DATA FROM MULTI-RECORD EXPORT FILE AND SPLIT
//* INTO SEPARATE NORMALIZED FILES FOR TARGET SYSTEM
//* *******************************************************************
//STEP01 EXEC PGM=CBIMPORT
//STEPLIB  DD DISP=SHR,
//         DSN=MATEAR.CARDDEMO.LOADLIB
//*
//* INPUT EXPORT FILE
//*
//EXPFILE  DD DISP=SHR,
//         DSN=MATEAR.CARDDEMO.EXPORT.DATA
//*
//* OUTPUT NORMALIZED FILES
//*
//CUSTOUT  DD DISP=(NEW,CATLG,DELETE),
//         DSN=MATEAR.CARDDEMO.CUSTDATA.IMPORT,
//         UNIT=SYSDA,
//         SPACE=(TRK,(50,25),RLSE),
//         DCB=(RECFM=FB,LRECL=500,BLKSIZE=0)
//ACCTOUT  DD DISP=(NEW,CATLG,DELETE),
//         DSN=MATEAR.CARDDEMO.ACCTDATA.IMPORT,
//         UNIT=SYSDA,
//         SPACE=(TRK,(50,25),RLSE),
//         DCB=(RECFM=FB,LRECL=300,BLKSIZE=0)
//XREFOUT  DD DISP=(NEW,CATLG,DELETE),
//         DSN=MATEAR.CARDDEMO.CARDXREF.IMPORT,
//         UNIT=SYSDA,
//         SPACE=(TRK,(25,10),RLSE),
//         DCB=(RECFM=FB,LRECL=50,BLKSIZE=0)
//TRNXOUT  DD DISP=(NEW,CATLG,DELETE),
//         DSN=MATEAR.CARDDEMO.TRANSACT.IMPORT,
//         UNIT=SYSDA,
//         SPACE=(TRK,(100,50),RLSE),
//         DCB=(RECFM=FB,LRECL=350,BLKSIZE=0)
//*
//* ERROR OUTPUT FILE
//*
//ERROUT   DD DISP=(NEW,CATLG,DELETE),
//         DSN=MATEAR.CARDDEMO.IMPORT.ERRORS,
//         UNIT=SYSDA,
//         SPACE=(TRK,(10,5),RLSE),
//         DCB=(RECFM=FB,LRECL=132,BLKSIZE=0)
//*
//* SYSTEM OUTPUT
//*
//SYSOUT   DD SYSOUT=*
//SYSPRINT DD SYSOUT=*
//*//*
//* Ver: CardDemo_v2.0-41-g02a5b3e-251 Date: 2025-10-02 13:43:17 CDT
//*
./ REPL NAME=CLOSEFIL
//MATEARCL JOB 'Close files in CICS',CLASS=A,MSGCLASS=X,
// NOTIFY=&SYSUID
/*JOBPARM LINES=999
//******************************************************************
//* Copyright Amazon.com, Inc. or its affiliates.
//* All Rights Reserved.
//*
//* Licensed under the Apache License, Version 2.0 (the "License").
//* You may not use this file except in compliance with the License.
//* You may obtain a copy of the License at
//*
//*    http://www.apache.org/licenses/LICENSE-2.0
//*
//* Unless required by applicable law or agreed to in writing,
//* software distributed under the License is distributed on an
//* "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND,
//* either express or implied. See the License for the specific
//* language governing permissions and limitations under the License
//******************************************************************
//*********************************************************************
//* Close files in CICS region
//*********************************************************************
//CLCIFIL EXEC PGM=SDSF
//ISFOUT DD SYSOUT=*
//CMDOUT DD SYSOUT=*
//ISFIN  DD *
 /F CICSTS61,'CEMT SET FIL(MARTRAN) CLO'
 /F CICSTS61,'CEMT SET FIL(MARXREF) CLO'
 /F CICSTS61,'CEMT SET FIL(MARACCT) CLO'
 /F CICSTS61,'CEMT SET FIL(MARXAIX) CLO'
 /F CICSTS61,'CEMT SET FIL(MARUSEC) CLO'
/*
//*
//* Ver: CardDemo_v1.0-15-g27d6c6f-68 Date: 2022-07-19 23:23:05 CDT
//*
./ REPL NAME=COMBTRAN
//MATEARCB JOB 'COMBINE TRANSACTIONS',CLASS=A,MSGCLASS=X,
//  NOTIFY=&SYSUID
/*JOBPARM LINES=999
//******************************************************************
//* Copyright Amazon.com, Inc. or its affiliates.
//* All Rights Reserved.
//*
//* Licensed under the Apache License, Version 2.0 (the "License").
//* You may not use this file except in compliance with the License.
//* You may obtain a copy of the License at
//*
//*    http://www.apache.org/licenses/LICENSE-2.0
//*
//* Unless required by applicable law or agreed to in writing,
//* software distributed under the License is distributed on an
//* "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND,
//* either express or implied. See the License for the specific
//* language governing permissions and limitations under the License
//******************************************************************
//* *******************************************************************
//* Sort current transaction file and system generated transactions
//* *******************************************************************
//STEP05R  EXEC PGM=SORT
//SORTIN   DD DISP=SHR,
//         DSN=MATEAR.CARDDEMO.TRANSACT.BKUP(0)
//         DD DISP=SHR,
//         DSN=MATEAR.CARDDEMO.SYSTRAN(0)
//SYMNAMES DD *
TRAN-ID,1,16,CH
//SYSIN    DD *
 SORT FIELDS=(TRAN-ID,A)
/*
//SYSOUT   DD SYSOUT=*
//SORTOUT  DD DISP=(NEW,CATLG,DELETE),
//         UNIT=SYSDA,
//         DCB=(*.SORTIN),
//         SPACE=(TRK,(15,15),RLSE),
//         DSN=MATEAR.CARDDEMO.TRANSACT.COMBINED(+1)
//* *******************************************************************
//* Load combined file to transaction master
//* *******************************************************************
//STEP10 EXEC PGM=IDCAMS
//SYSPRINT DD   SYSOUT=*
//TRANSACT DD DISP=SHR,
//         DSN=MATEAR.CARDDEMO.TRANSACT.COMBINED(+1)
//TRANVSAM DD DISP=SHR,
//         DSN=MATEAR.CARDDEMO.TRANSACT.VSAM.KSDS
//SYSIN    DD   *
   REPRO INFILE(TRANSACT) OUTFILE(TRANVSAM)
/*
//*
//* Ver: CardDemo_v1.0-15-g27d6c6f-68 Date: 2022-07-19 23:23:05 CDT
//*
./ REPL NAME=CREASTMT
//MATEARST JOB 'Create Statement',CLASS=A,MSGCLASS=X,MSGLEVEL=(1,1),
//         NOTIFY=&SYSUID,TIME=1440
/*JOBPARM LINES=999
//******************************************************************
//* Copyright Amazon.com, Inc. or its affiliates.
//* All Rights Reserved.
//*
//* Licensed under the Apache License, Version 2.0 (the "License").
//* You may not use this file except in compliance with the License.
//* You may obtain a copy of the License at
//*
//*    http://www.apache.org/licenses/LICENSE-2.0
//*
//* Unless required by applicable law or agreed to in writing,
//* software distributed under the License is distributed on an
//* "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND,
//* either express or implied. See the License for the specific
//* language governing permissions and limitations under the License
//******************************************************************
//* This JCL will create statement for each CARD present in the XREF
//* file
//******************************************************************
//DELDEF01 EXEC PGM=IDCAMS
//SYSPRINT DD  SYSOUT=*
//SYSIN    DD  *
  DELETE    MATEAR.CARDDEMO.TRXFL.SEQ
  DELETE    MATEAR.CARDDEMO.TRXFL.VSAM.KSDS                     -
            CLUSTER
  SET       MAXCC = 0
  DEFINE    CLUSTER  (NAME(MATEAR.CARDDEMO.TRXFL.VSAM.KSDS)     -
                      KEYS(32 0)                                -
                      RECORDSIZE(350 350)                       -
                      SHAREOPTIONS(2 3)                         -
                      ERASE                                     -
                      INDEXED                                   -
                      TRACKS(15 75))                                 -
            DATA      (NAME(MATEAR.CARDDEMO.TRXFL.DATA)         -
                      CISZ(4096))                               -
            INDEX     (NAME(MATEAR.CARDDEMO.TRXFL.INDEX))
/*
//*********************************************************************
//* CREATE COPY OF TRANSACT FILE WITH CARD NUMBER AND TRAN ID AS KEY
//*********************************************************************
//STEP010  EXEC PGM=SORT
//SORTIN   DD  DISP=SHR,DSN=MATEAR.CARDDEMO.TRANSACT.VSAM.KSDS
//SYSPRINT DD  SYSOUT=*
//SYSOUT   DD  SYSOUT=*
//SORTOUT  DD  DSN=MATEAR.CARDDEMO.TRXFL.SEQ,
//             DISP=(NEW,CATLG,DELETE),UNIT=SYSDA,
//             DCB=(LRECL=350,BLKSIZE=3500,RECFM=FB),
//             SPACE=(TRK,(15,15),RLSE)
//SYSIN    DD *
  SORT FIELDS=(263,16,CH,A,1,16,CH,A)
  OUTREC FIELDS=(1:263,16,17:1,262,279:279,50)
/*
//STEP020  EXEC PGM=IDCAMS,COND=(0,NE)
//SYSPRINT DD  SYSOUT=*
//INFILE   DD  DISP=SHR,DSN=MATEAR.CARDDEMO.TRXFL.SEQ
//OUTFILE  DD  DISP=SHR,DSN=MATEAR.CARDDEMO.TRXFL.VSAM.KSDS
//SYSIN    DD  *
  REPRO INFILE(INFILE) OUTFILE(OUTFILE)
/*
//*********************************************************************
//* DELETE TRANSACTION REPORTS FROM PREVIOUS RUN
//*********************************************************************
//STEP030  EXEC PGM=IEFBR14,COND=(0,NE)
//HTMLFILE DD DISP=(MOD,DELETE,DELETE),
//         UNIT=SYSDA,
//         DCB=(LRECL=80,BLKSIZE=3200,RECFM=FB),
//         SPACE=(TRK,(15,15),RLSE),
//         DSN=MATEAR.CARDDEMO.STATEMNT.HTML
//STMTFILE DD DISP=(MOD,DELETE,DELETE),
//         DCB=(LRECL=80,BLKSIZE=8000,RECFM=FB),
//         SPACE=(TRK,(15,15),RLSE),
//         DSN=MATEAR.CARDDEMO.STATEMNT.PS
//*********************************************************************
//* PRODUCING REPORT IN TEXT AND HTML - DEMONSTRATES CALLED SUBROUTINE
//*********************************************************************
//STEP040  EXEC PGM=CBSTM03A,COND=(0,NE)
//STEPLIB  DD  DISP=SHR,DSN=MATEAR.CARDDEMO.LOADLIB
//SYSPRINT DD  SYSOUT=*
//SYSOUT   DD  SYSOUT=*
//TRNXFILE DD  DISP=SHR,DSN=MATEAR.CARDDEMO.TRXFL.VSAM.KSDS
//XREFFILE DD  DISP=SHR,DSN=MATEAR.CARDDEMO.CARDXREF.VSAM.KSDS
//ACCTFILE DD  DISP=SHR,DSN=MATEAR.CARDDEMO.ACCTDATA.VSAM.KSDS
//CUSTFILE DD  DISP=SHR,DSN=MATEAR.CARDDEMO.CUSTDATA.VSAM.KSDS
//STMTFILE DD DISP=(NEW,CATLG,DELETE),
//         UNIT=SYSDA,
//         DCB=(LRECL=80,BLKSIZE=8000,RECFM=FB),
//         SPACE=(TRK,(15,15),RLSE),
//         DSN=MATEAR.CARDDEMO.STATEMNT.PS
//HTMLFILE DD  DISP=(NEW,CATLG,DELETE),
//         UNIT=SYSDA,
//         DCB=(LRECL=100,BLKSIZE=800,RECFM=FB),
//         SPACE=(TRK,(15,15),RLSE),
//         DSN=MATEAR.CARDDEMO.STATEMNT.HTML
//*
./ REPL NAME=DALYREJS
//MATEARG2 JOB 'DEF GDG FOR REJS',CLASS=A,MSGCLASS=X,NOTIFY=&SYSUID
/*JOBPARM LINES=999
//******************************************************************
//* Copyright Amazon.com, Inc. or its affiliates.
//* All Rights Reserved.
//*
//* Licensed under the Apache License, Version 2.0 (the "License").
//* You may not use this file except in compliance with the License.
//* You may obtain a copy of the License at
//*
//*    http://www.apache.org/licenses/LICENSE-2.0
//*
//* Unless required by applicable law or agreed to in writing,
//* software distributed under the License is distributed on an
//* "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND,
//* either express or implied. See the License for the specific
//* language governing permissions and limitations under the License
//******************************************************************
//* *******************************************************************
//* DELETE TRANSACATION MASTER VSAM FILE IF ONE ALREADY EXISTS
//* *******************************************************************
//STEP05 EXEC PGM=IDCAMS
//SYSPRINT DD   SYSOUT=*
//SYSIN    DD   *
   DEFINE GENERATIONDATAGROUP -
   (NAME(MATEAR.CARDDEMO.DALYREJS) -
    LIMIT(5) -
    SCRATCH -
   )
/*
//*
//* Ver: CardDemo_v1.0-15-g27d6c6f-68 Date: 2022-07-19 23:23:05 CDT
//*
./ REPL NAME=DEFCUST
//MATEARDC JOB 'Define Customer Data File',CLASS=A,MSGCLASS=X,
// NOTIFY=&SYSUID
/*JOBPARM LINES=999
//******************************************************************
//* Copyright Amazon.com, Inc. or its affiliates.
//* All Rights Reserved.
//*
//* Licensed under the Apache License, Version 2.0 (the "License").
//* You may not use this file except in compliance with the License.
//* You may obtain a copy of the License at
//*
//*    http://www.apache.org/licenses/LICENSE-2.0
//*
//* Unless required by applicable law or agreed to in writing,
//* software distributed under the License is distributed on an
//* "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND,
//* either express or implied. See the License for the specific
//* language governing permissions and limitations under the License
//******************************************************************
//* *******************************************************************
//* DELETE CUSTOMER VSAM FILE IF ONE ALREADY EXISTS
//* *******************************************************************
//STEP05 EXEC PGM=IDCAMS
//SYSPRINT DD   SYSOUT=*
//SYSIN    DD   *
   DELETE MATEAR.CARDDEMO.CCDA.CUSTDATA.CLUSTER -
          CLUSTER
/*
//*
//* *******************************************************************
//* DELETE CUSTOMER VSAM FILE IF ONE ALREADY EXISTS
//* *******************************************************************
//STEP05 EXEC PGM=IDCAMS
//SYSPRINT DD   SYSOUT=*
//SYSIN    DD   *
   DEFINE CLUSTER (NAME(MATEAR.CARDDEMO.CUSTDATA.CLUSTER) -
          TRACKS(15 75) -
          KEYS(10 0) -
          RECORDSIZE(500 500) -
          SHAREOPTIONS(1 4) -
          ERASE -
          INDEXED -
          ) -
          DATA (NAME(MATEAR.CARDDEMO.CUSTDATA.CLUSTER.DATA) -
          ) -
          INDEX (NAME(MATEAR.CARDDEMO.CUSTDATA.CLUSTER.INDEX) -
          )
/*
./ REPL NAME=DEFGDGB
//MATEARG1 JOB 'DEF GDG BASES',CLASS=A,MSGCLASS=X,NOTIFY=&SYSUID
/*JOBPARM LINES=999
//******************************************************************
//* Copyright Amazon.com, Inc. or its affiliates.
//* All Rights Reserved.
//*
//* Licensed under the Apache License, Version 2.0 (the "License").
//* You may not use this file except in compliance with the License.
//* You may obtain a copy of the License at
//*
//*    http://www.apache.org/licenses/LICENSE-2.0
//*
//* Unless required by applicable law or agreed to in writing,
//* software distributed under the License is distributed on an
//* "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND,
//* either express or implied. See the License for the specific
//* language governing permissions and limitations under the License
//******************************************************************
//* *******************************************************************
//*  DEFINE GDG BASES NEEDED BY CARDDEMO PROJECT
//* *******************************************************************
//STEP05 EXEC PGM=IDCAMS
//SYSPRINT DD   SYSOUT=*
//SYSIN    DD   *
   DEFINE GENERATIONDATAGROUP -
   (NAME(MATEAR.CARDDEMO.TRANSACT.BKUP) -
    LIMIT(5) -
    SCRATCH -
   )
   IF LASTCC=12 THEN SET MAXCC=0
   DEFINE GENERATIONDATAGROUP -
   (NAME(MATEAR.CARDDEMO.TRANSACT.DALY) -
    LIMIT(5) -
    SCRATCH -
   )
   IF LASTCC=12 THEN SET MAXCC=0
   DEFINE GENERATIONDATAGROUP -
   (NAME(MATEAR.CARDDEMO.TRANREPT) -
    LIMIT(5) -
    SCRATCH -
   )
   IF LASTCC=12 THEN SET MAXCC=0
   DEFINE GENERATIONDATAGROUP -
   (NAME(MATEAR.CARDDEMO.TCATBALF.BKUP) -
    LIMIT(5) -
    SCRATCH -
   )
   IF LASTCC=12 THEN SET MAXCC=0
   DEFINE GENERATIONDATAGROUP -
   (NAME(MATEAR.CARDDEMO.SYSTRAN) -
    LIMIT(5) -
    SCRATCH -
   )
   IF LASTCC=12 THEN SET MAXCC=0
   DEFINE GENERATIONDATAGROUP -
   (NAME(MATEAR.CARDDEMO.TRANSACT.COMBINED) -
    LIMIT(5) -
    SCRATCH -
   )
   IF LASTCC=12 THEN SET MAXCC=0
/*
//*
//* Ver: CardDemo_v1.0-15-g27d6c6f-68 Date: 2022-07-19 23:23:05 CDT
//*
./ REPL NAME=DEFGDGD
//MATEARG4 JOB 'DEF DB2 GDG',CLASS=A,MSGCLASS=X,NOTIFY=&SYSUID
/*JOBPARM LINES=999
//*  RESTART=STEP30
//******************************************************************
//* Copyright Amazon.com, Inc. or its affiliates.
//* All Rights Reserved.
//*
//* Licensed under the Apache License, Version 2.0 (the "License").
//* You may not use this file except in compliance with the License.
//* You may obtain a copy of the License at
//*
//*    http://www.apache.org/licenses/LICENSE-2.0
//*
//* Unless required by applicable law or agreed to in writing,
//* software distributed under the License is distributed on an
//* "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND,
//* either express or implied. See the License for the specific
//* language governing permissions and limitations under the License
//******************************************************************
//* This jcl will create GDGs and load first generation for
//* Transaction reference data
//* *******************************************************************
//*  Define GDG for Transaction Type
//* *******************************************************************
//STEP10 EXEC PGM=IDCAMS
//SYSPRINT DD   SYSOUT=*
//SYSIN    DD   *
   DEFINE GENERATIONDATAGROUP -
   (NAME(MATEAR.CARDDEMO.TRANTYPE.BKUP) -
    LIMIT(5) -
    SCRATCH -
   )
/*
//* *******************************************************************
//*  Create the first generation of GDG Transaction Type
//* *******************************************************************
//STEP20   EXEC PGM=IEBGENER,COND=(0,NE)
//SYSPRINT DD   SYSOUT=*
//SYSIN    DD   DUMMY
//SYSUT1   DD   DISP=SHR,DSN=MATEAR.CARDDEMO.TRANTYPE.PS
//SYSUT2   DD   DSN=MATEAR.CARDDEMO.TRANTYPE.BKUP(+1),
//       DISP=(NEW,CATLG),
//       DCB=(LRECL=60,RECFM=FB,BLKSIZE=600),
//       SPACE=(TRK,(1,1),RLSE)
//* *******************************************************************
//*  Transaction Category type
//* *******************************************************************
//STEP30 EXEC PGM=IDCAMS,COND=(0,NE)
//SYSPRINT DD   SYSOUT=*
//SYSIN    DD   *
   DEFINE GENERATIONDATAGROUP -
   (NAME(MATEAR.CARDDEMO.TRANCATG.PS.BKUP) -
    LIMIT(5) -
    SCRATCH -
   )
/*
//* *******************************************************************
//*  Create the first generation of GDG Transaction Category Type
//* *******************************************************************
//STEP40   EXEC PGM=IEBGENER,COND=(0,NE)
//SYSPRINT DD   SYSOUT=*
//SYSIN    DD   DUMMY
//SYSUT1   DD   DISP=SHR,DSN=MATEAR.CARDDEMO.TRANCATG.PS
//SYSUT2   DD   DSN=MATEAR.CARDDEMO.TRANCATG.PS.BKUP(+1),
//       DISP=(NEW,CATLG),
//       DCB=(LRECL=60,RECFM=FB,BLKSIZE=600),
//       SPACE=(TRK,(1,1),RLSE)
//* *******************************************************************
//*  Disclosure Group
//* *******************************************************************
//STEP50 EXEC PGM=IDCAMS
//SYSPRINT DD   SYSOUT=*
//SYSIN    DD   *
   DEFINE GENERATIONDATAGROUP -
   (NAME(MATEAR.CARDDEMO.DISCGRP.BKUP) -
    LIMIT(5) -
    SCRATCH -
   )
/*
//* *******************************************************************
//*  Create the first generation of GDG disclosure group
//* *******************************************************************
//STEP60   EXEC PGM=IEBGENER,COND=(0,NE)
//SYSPRINT DD   SYSOUT=*
//SYSIN    DD   DUMMY
//SYSUT1   DD   DISP=SHR,DSN=MATEAR.CARDDEMO.DISCGRP.PS
//SYSUT2   DD   DSN=MATEAR.CARDDEMO.DISCGRP.BKUP(+1),
//       DISP=(NEW,CATLG),
//       DCB=(LRECL=50,RECFM=FB,BLKSIZE=500),
//       SPACE=(TRK,(1,1),RLSE)
//
//
//*
//* Ver: CardDemo_v1.0-15-g27d6c6f-68 Date: 2022-07-19 23:23:04 CDT
//*
./ REPL NAME=DISCGRP
//MATEARDG JOB 'DEFINE DISCLOSURE GROUP FILE',CLASS=A,MSGCLASS=X,
//  NOTIFY=&SYSUID
/*JOBPARM LINES=999
//******************************************************************
//* Copyright Amazon.com, Inc. or its affiliates.
//* All Rights Reserved.
//*
//* Licensed under the Apache License, Version 2.0 (the "License").
//* You may not use this file except in compliance with the License.
//* You may obtain a copy of the License at
//*
//*    http://www.apache.org/licenses/LICENSE-2.0
//*
//* Unless required by applicable law or agreed to in writing,
//* software distributed under the License is distributed on an
//* "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND,
//* either express or implied. See the License for the specific
//* language governing permissions and limitations under the License
//******************************************************************
//* *******************************************************************
//* DELETE DISCLOSURE GROUP VSAM FILE IF ONE ALREADY EXISTS
//* *******************************************************************
//STEP05 EXEC PGM=IDCAMS
//SYSPRINT DD   SYSOUT=*
//SYSIN    DD   *
   DELETE MATEAR.CARDDEMO.DISCGRP.VSAM.KSDS -
          CLUSTER
   SET    MAXCC = 0
/*
//*
//* *******************************************************************
//* DEFINE DISCLOSURE GROUP VSAM FILE
//* *******************************************************************
//STEP10 EXEC PGM=IDCAMS
//SYSPRINT DD   SYSOUT=*
//SYSIN    DD   *
   DEFINE CLUSTER (NAME(MATEAR.CARDDEMO.DISCGRP.VSAM.KSDS) -
          TRACKS(15 75) -
          KEYS(16 0) -
          RECORDSIZE(50 50) -
          SHAREOPTIONS(2 3) -
          ERASE -
          INDEXED -
          ) -
          DATA (NAME(MATEAR.CARDDEMO.DISCGRP.VSAM.KSDS.DATA) -
          ) -
          INDEX (NAME(MATEAR.CARDDEMO.DISCGRP.VSAM.KSDS.INDEX) -
          )
/*
//* *******************************************************************
//* COPY DATA FROM FLAT FILE TO VSAM FILE
//* *******************************************************************
//STEP15 EXEC PGM=IDCAMS
//SYSPRINT DD   SYSOUT=*
//DISCGRP DD DISP=SHR,
//         DSN=MATEAR.CARDDEMO.DISCGRP.PS
//DISCVSAM DD DISP=OLD,
//         DSN=MATEAR.CARDDEMO.DISCGRP.VSAM.KSDS
//SYSIN    DD   *
   REPRO INFILE(DISCGRP) OUTFILE(DISCVSAM)
/*
//*
//* Ver: CardDemo_v1.0-15-g27d6c6f-68 Date: 2022-07-19 23:23:06 CDT
//*
./ REPL NAME=ESDSRRDS
//MATEARES JOB 'DEF ESDS RRDS  ',REGION=8M,CLASS=A,
//      MSGCLASS=X,NOTIFY=&SYSUID
/*JOBPARM LINES=999
//******************************************************************
//* Copyright Amazon.com, Inc. or its affiliates.
//* All Rights Reserved.
//*
//* Licensed under the Apache License, Version 2.0 (the "License").
//* You may not use this file except in compliance with the License.
//* You may obtain a copy of the License at
//*
//*    http://www.apache.org/licenses/LICENSE-2.0
//*
//* Unless required by applicable law or agreed to in writing,
//* software distributed under the License is distributed on an
//* "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND,
//* either express or implied. See the License for the specific
//* language governing permissions and limitations under the License
//******************************************************************
//*
//*-------------------------------------------------------------------*
//* PRE DELETE STEP
//*-------------------------------------------------------------------*
//*
//PREDEL  EXEC PGM=IEFBR14
//*
//DD01     DD DSN=MATEAR.CARDDEMO.ESDSRRDS.PS,
//            DISP=(MOD,DELETE,DELETE)
//*
//*-------------------------------------------------------------------*
//* CREATE USER SECURITY FILE (PS) FROM IN-STREAM DATA
//*-------------------------------------------------------------------*
//*
//STEP01  EXEC PGM=IEBGENER
//*
//SYSUT1   DD *
ADMIN001MARGARET            GOLD                PASSWORDA
ADMIN002RUSSELL             RUSSELL             PASSWORDA
ADMIN003RAYMOND             WHITMORE            PASSWORDA
ADMIN004EMMANUEL            CASGRAIN            PASSWORDA
ADMIN005GRANVILLE           LACHAPELLE          PASSWORDA
USER0001LAWRENCE            THOMAS              PASSWORDU
USER0002AJITH               KUMAR               PASSWORDU
USER0003LAURITZ             ALME                PASSWORDU
USER0004AVERARDO            MAZZI               PASSWORDU
USER0005LEE                 TING                PASSWORDU
/*
//SYSUT2   DD DSN=MATEAR.CARDDEMO.ESDSRRDS.PS,
//            DISP=(NEW,CATLG,DELETE),
//            DCB=(LRECL=80,RECFM=FB,DSORG=PS,BLKSIZE=0),
//            UNIT=SYSDA,SPACE=(TRK,(10,5),RLSE)
//*
//SYSPRINT DD SYSOUT=*
//SYSIN    DD DUMMY
//*
//*-------------------------------------------------------------------*
//* DEFINE VSAM FILE FOR USER SECURITY (ESDS)
//*-------------------------------------------------------------------*
//*
//STEP02  EXEC PGM=IDCAMS
//*
//SYSPRINT DD  SYSOUT=*
//SYSIN    DD  *
 DELETE                  MATEAR.CARDDEMO.USRSEC.VSAM.ESDS
 SET       MAXCC = 0
 DEFINE    CLUSTER (NAME(MATEAR.CARDDEMO.USRSEC.VSAM.ESDS)    -
                    RECORDSIZE(80,80)                         -
                    REUSE                                     -
                    NONINDEXED                                -
                    TRACKS(45,15)                             -
                    FREESPACE(10,15)                          -
                    CISZ(8192))                               -
           DATA    (NAME(MATEAR.CARDDEMO.USRSEC.VSAM.ESDS.DAT))
/*
//*
//*-------------------------------------------------------------------*
//* COPY USER SECURITY DATA FROM PS TO VSAM FILE(ESDS)
//*-------------------------------------------------------------------*
//*
//STEP03  EXEC PGM=IDCAMS
//*
//IN       DD  DSN=MATEAR.CARDDEMO.ESDSRRDS.PS,DISP=SHR
//OUT      DD  DSN=MATEAR.CARDDEMO.USRSEC.VSAM.ESDS,DISP=SHR
//SYSOUT   DD  SYSOUT=*
//SYSPRINT DD  SYSOUT=*
//SYSIN    DD  *
  REPRO INFILE(IN) OUTFILE(OUT)
/*
//*
//*-------------------------------------------------------------------*
//* DEFINE VSAM FILE FOR USER SECURITY (RRDS)
//*-------------------------------------------------------------------*
//*
//STEP04  EXEC PGM=IDCAMS
//*
//SYSPRINT DD  SYSOUT=*
//SYSIN    DD  *
 DELETE                  MATEAR.CARDDEMO.USRSEC.VSAM.RRDS
 SET       MAXCC = 0
 DEFINE    CLUSTER (NAME(MATEAR.CARDDEMO.USRSEC.VSAM.RRDS)    -
                    RECORDSIZE(80,80)                         -
                    REUSE                                     -
                    NUMBERED                                  -
                    TRACKS(45,15)                             -
                    FREESPACE(10,15)                          -
                    CISZ(8192))                               -
           DATA    (NAME(MATEAR.CARDDEMO.USRSEC.VSAM.RRDS.DAT))
/*
//*
//*-------------------------------------------------------------------*
//* COPY USER SECURITY DATA FROM PS TO VSAM FILE(ESDS)
//*-------------------------------------------------------------------*
//*
//STEP05  EXEC PGM=IDCAMS
//*
//IN       DD  DSN=MATEAR.CARDDEMO.ESDSRRDS.PS,DISP=SHR
//OUT      DD  DSN=MATEAR.CARDDEMO.USRSEC.VSAM.RRDS,DISP=SHR
//SYSOUT   DD  SYSOUT=*
//SYSPRINT DD  SYSOUT=*
//SYSIN    DD  *
  REPRO INFILE(IN) OUTFILE(OUT)
/*
//
//* Ver: CardDemo_v1.0-15-g27d6c6f-68 Date: 2022-07-19 23:23:04 CDT
//*
./ REPL NAME=INTCALC
//MATEARIC JOB 'INTEREST CALCULATOR',CLASS=A,MSGCLASS=X,
//   NOTIFY=&SYSUID
/*JOBPARM LINES=999
//******************************************************************
//* Copyright Amazon.com, Inc. or its affiliates.
//* All Rights Reserved.
//*
//* Licensed under the Apache License, Version 2.0 (the "License").
//* You may not use this file except in compliance with the License.
//* You may obtain a copy of the License at
//*
//*    http://www.apache.org/licenses/LICENSE-2.0
//*
//* Unless required by applicable law or agreed to in writing,
//* software distributed under the License is distributed on an
//* "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND,
//* either express or implied. See the License for the specific
//* language governing permissions and limitations under the License
//******************************************************************
//* *******************************************************************
//* Process transaction balance file and compute interest and fees.
//* *******************************************************************
//STEP15 EXEC PGM=CBACT04C,PARM='2022071800'
//STEPLIB  DD DISP=SHR,
//            DSN=MATEAR.CARDDEMO.LOADLIB
//SYSPRINT DD SYSOUT=*
//SYSOUT   DD SYSOUT=*
//TCATBALF DD DISP=SHR,
//         DSN=MATEAR.CARDDEMO.TCATBALF.VSAM.KSDS
//XREFFILE DD DISP=SHR,
//         DSN=MATEAR.CARDDEMO.CARDXREF.VSAM.KSDS
//XREFFIL1 DD DISP=SHR,
//         DSN=MATEAR.CARDDEMO.CARDXREF.VSAM.AIX.PATH
//ACCTFILE DD DISP=SHR,
//         DSN=MATEAR.CARDDEMO.ACCTDATA.VSAM.KSDS
//DISCGRP  DD DISP=SHR,
//         DSN=MATEAR.CARDDEMO.DISCGRP.VSAM.KSDS
//TRANSACT DD DISP=(NEW,CATLG,DELETE),
//         UNIT=SYSDA,
//         DCB=(RECFM=F,LRECL=350,BLKSIZE=0),
//         SPACE=(TRK,(15,15),RLSE),
//         DSN=MATEAR.CARDDEMO.SYSTRAN(+1)
//*
//* Ver: CardDemo_v1.0-15-g27d6c6f-68 Date: 2022-07-19 23:23:06 CDT
//*
./ REPL NAME=OPENFIL
//MATEAROP JOB 'Open files in CICS',CLASS=A,MSGCLASS=X,
// NOTIFY=&SYSUID
/*JOBPARM LINES=999
//******************************************************************
//* Copyright Amazon.com, Inc. or its affiliates.
//* All Rights Reserved.
//*
//* Licensed under the Apache License, Version 2.0 (the "License").
//* You may not use this file except in compliance with the License.
//* You may obtain a copy of the License at
//*
//*    http://www.apache.org/licenses/LICENSE-2.0
//*
//* Unless required by applicable law or agreed to in writing,
//* software distributed under the License is distributed on an
//* "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND,
//* either express or implied. See the License for the specific
//* language governing permissions and limitations under the License
//******************************************************************
//*********************************************************************
//* Open files in CICS region
//*********************************************************************
//OPCIFIL EXEC PGM=SDSF
//ISFOUT DD SYSOUT=*
//CMDOUT DD SYSOUT=*
//ISFIN  DD *
 /F CICSTS61,'CEMT SET FIL(MARTRAN) OPE'
 /F CICSTS61,'CEMT SET FIL(MARXREF) OPE'
 /F CICSTS61,'CEMT SET FIL(MARACCT) OPE'
 /F CICSTS61,'CEMT SET FIL(MARXAIX) OPE'
 /F CICSTS61,'CEMT SET FIL(MARUSEC) OPE'
/*
//*
//* Ver: CardDemo_v1.0-15-g27d6c6f-68 Date: 2022-07-19 23:23:06 CDT
//*
./ REPL NAME=POSTTRAN
//MATEARPT JOB 'POSTTRAN',CLASS=A,MSGCLASS=X,
// NOTIFY=&SYSUID
/*JOBPARM LINES=999
//******************************************************************
//* Copyright Amazon.com, Inc. or its affiliates.
//* All Rights Reserved.
//*
//* Licensed under the Apache License, Version 2.0 (the "License").
//* You may not use this file except in compliance with the License.
//* You may obtain a copy of the License at
//*
//*    http://www.apache.org/licenses/LICENSE-2.0
//*
//* Unless required by applicable law or agreed to in writing,
//* software distributed under the License is distributed on an
//* "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND,
//* either express or implied. See the License for the specific
//* language governing permissions and limitations under the License
//******************************************************************
//* *******************************************************************
//* Process and load daily transaction file and create transaction
//* category balance and update transaction master vsam
//* *******************************************************************
//STEP15 EXEC PGM=CBTRN02C
//STEPLIB  DD DISP=SHR,
//            DSN=MATEAR.CARDDEMO.LOADLIB
//SYSPRINT DD SYSOUT=*
//SYSOUT   DD SYSOUT=*
//TRANFILE DD DISP=SHR,
//         DSN=MATEAR.CARDDEMO.TRANSACT.VSAM.KSDS
//DALYTRAN DD DISP=SHR,
//         DSN=MATEAR.CARDDEMO.DALYTRAN.PS
//XREFFILE DD DISP=SHR,
//         DSN=MATEAR.CARDDEMO.CARDXREF.VSAM.KSDS
//DALYREJS DD DISP=(NEW,CATLG,DELETE),
//         UNIT=SYSDA,
//         DCB=(RECFM=F,LRECL=430,BLKSIZE=0),
//         SPACE=(TRK,(15,15),RLSE),
//         DSN=MATEAR.CARDDEMO.DALYREJS(+1)
//ACCTFILE DD DISP=SHR,
//         DSN=MATEAR.CARDDEMO.ACCTDATA.VSAM.KSDS
//TCATBALF DD DISP=SHR,
//         DSN=MATEAR.CARDDEMO.TCATBALF.VSAM.KSDS
//*
//* Ver: CardDemo_v1.0-15-g27d6c6f-68 Date: 2022-07-19 23:23:06 CDT
//*
./ REPL NAME=PRTCATBL
//MATEARPC JOB 'Print Trasaction Category Balance File',
// CLASS=A,MSGCLASS=X,NOTIFY=&SYSUID
/*JOBPARM LINES=999
//******************************************************************
//* Copyright Amazon.com, Inc. or its affiliates.
//* All Rights Reserved.
//*
//* Licensed under the Apache License, Version 2.0 (the "License").
//* You may not use this file except in compliance with the License.
//* You may obtain a copy of the License at
//*
//*    http://www.apache.org/licenses/LICENSE-2.0
//*
//* Unless required by applicable law or agreed to in writing,
//* software distributed under the License is distributed on an
//* "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND,
//* either express or implied. See the License for the specific
//* language governing permissions and limitations under the License
//******************************************************************
//JOBLIB JCLLIB ORDER=('MATEAR.CARDDEMO.PROC')
//*
//DELDEF   EXEC PGM=IEFBR14
//THEFILE  DD DISP=(MOD,DELETE),
//         UNIT=SYSDA,
//         SPACE=(TRK,(1,1),RLSE),
//         DSN=MATEAR.CARDDEMO.TCATBALF.REPT
//* ********************************************************`**********
//* Unload the processed transaction category balance file
//* *******************************************************************
//STEP05R EXEC PROC=REPROC,
// CNTLLIB=MATEAR.CARDDEMO.CTL
//*
//PRC001.FILEIN  DD DISP=SHR,
//        DSN=MATEAR.CARDDEMO.TCATBALF.VSAM.KSDS
//*
//PRC001.FILEOUT DD DISP=(NEW,CATLG,DELETE),
//        UNIT=SYSDA,
//        DCB=(LRECL=50,RECFM=FB,BLKSIZE=0),
//        SPACE=(TRK,(15,15),RLSE),
//        DSN=MATEAR.CARDDEMO.TCATBALF.BKUP(+1)
//* *******************************************************************
//* Filter the TCATBALFions for a the parm date and sort by card num
//* *******************************************************************
//STEP10R  EXEC PGM=SORT
//SORTIN   DD DISP=SHR,
//         DSN=MATEAR.CARDDEMO.TCATBALF.BKUP(+1)
//SYMNAMES DD *
TRANCAT-ACCT-ID,1,11,ZD
TRANCAT-TYPE-CD,12,2,CH
TRANCAT-CD,14,4,ZD
TRAN-CAT-BAL,18,11,ZD
//SYSIN    DD *
 SORT FIELDS=(TRANCAT-ACCT-ID,A,TRANCAT-TYPE-CD,A,TRANCAT-CD,A)
 OUTREC FIELDS=(TRANCAT-ACCT-ID,X,
     TRANCAT-TYPE-CD,X,
     TRANCAT-CD,X,
     TRAN-CAT-BAL,EDIT=(TTTTTTTTT.TT),9X)
/*
//SYSOUT   DD SYSOUT=*
//SORTOUT  DD DISP=(NEW,CATLG,DELETE),
//         UNIT=SYSDA,
//         DCB=(LRECL=40,RECFM=FB,BLKSIZE=0),
//         SPACE=(TRK,(15,15),RLSE),
//         DSN=MATEAR.CARDDEMO.TCATBALF.REPT
//*
//* Ver: CardDemo_v1.0-15-g27d6c6f-68 Date: 2022-07-19 23:23:06 CDT
//*
./ REPL NAME=READACCT
//MATEARRA JOB 'READACCT',REGION=8M,CLASS=A,
//      MSGCLASS=X,NOTIFY=&SYSUID
/*JOBPARM LINES=999
//******************************************************************
//* Copyright Amazon.com, Inc. or its affiliates.
//* All Rights Reserved.
//*
//* Licensed under the Apache License, Version 2.0 (the "License").
//* You may not use this file except in compliance with the License.
//* You may obtain a copy of the License at
//*
//*    http://www.apache.org/licenses/LICENSE-2.0
//*
//* Unless required by applicable law or agreed to in writing,
//* software distributed under the License is distributed on an
//* "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND,
//* either express or implied. See the License for the specific
//* language governing permissions and limitations under the License
//******************************************************************
//* *******************************************************************
//* PRE DELETE STEP
//* *******************************************************************
//PREDEL  EXEC PGM=IEFBR14
//DD01     DD DSN=MATEAR.CARDDEMO.ACCTDATA.PSCOMP,
//            DISP=(MOD,DELETE,DELETE)
//DD02     DD DSN=MATEAR.CARDDEMO.ACCTDATA.ARRYPS,
//            DISP=(MOD,DELETE,DELETE)
//DD03     DD DSN=MATEAR.CARDDEMO.ACCTDATA.VBPS,
//            DISP=(MOD,DELETE,DELETE)
//* *******************************************************************
//* RUN THE PROGRAM THAT READS THE ACCOUNT MASTER VSAM FILE
//* *******************************************************************
//STEP05 EXEC PGM=CBACT01C
//STEPLIB  DD DISP=SHR,
//         DSN=MATEAR.CARDDEMO.LOADLIB
//ACCTFILE DD DISP=SHR,
//         DSN=MATEAR.CARDDEMO.ACCTDATA.VSAM.KSDS
//OUTFILE  DD DSN=MATEAR.CARDDEMO.ACCTDATA.PSCOMP,
//            DISP=(NEW,CATLG,DELETE),
//            DCB=(LRECL=107,RECFM=FB,DSORG=PS,BLKSIZE=0),
//            UNIT=SYSDA,SPACE=(TRK,(15,30),RLSE)
//ARRYFILE DD DSN=MATEAR.CARDDEMO.ACCTDATA.ARRYPS,
//            DISP=(NEW,CATLG,DELETE),
//            DCB=(LRECL=110,RECFM=FB,DSORG=PS,BLKSIZE=0),
//            UNIT=SYSDA,SPACE=(TRK,(15,30),RLSE)
//VBRCFILE DD DSN=MATEAR.CARDDEMO.ACCTDATA.VBPS,
//            DISP=(NEW,CATLG,DELETE),
//            DCB=(LRECL=84,RECFM=VB,DSORG=PS,BLKSIZE=0),
//            UNIT=SYSDA,SPACE=(TRK,(15,30),RLSE)
//SYSOUT   DD SYSOUT=*
//SYSPRINT DD SYSOUT=*
./ REPL NAME=READCARD
//MATEARRC JOB 'READCARD',CLASS=A,MSGCLASS=X,
// NOTIFY=&SYSUID
/*JOBPARM LINES=999
//******************************************************************
//* Copyright Amazon.com, Inc. or its affiliates.
//* All Rights Reserved.
//*
//* Licensed under the Apache License, Version 2.0 (the "License").
//* You may not use this file except in compliance with the License.
//* You may obtain a copy of the License at
//*
//*    http://www.apache.org/licenses/LICENSE-2.0
//*
//* Unless required by applicable law or agreed to in writing,
//* software distributed under the License is distributed on an
//* "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND,
//* either express or implied. See the License for the specific
//* language governing permissions and limitations under the License
//******************************************************************
//* *******************************************************************
//* RUN THE PROGRAM THAT READS THE CARD MASTER VSAM FILE
//* *******************************************************************
//STEP05 EXEC PGM=CBACT02C
//STEPLIB  DD DISP=SHR,
//         DSN=MATEAR.CARDDEMO.LOADLIB
//CARDFILE DD DISP=SHR,
//         DSN=MATEAR.CARDDEMO.CARDDATA.VSAM.KSDS
//SYSOUT   DD SYSOUT=*
//SYSPRINT DD SYSOUT=*
//*
//* Ver: CardDemo_v1.0-15-g27d6c6f-68 Date: 2022-07-19 23:23:07 CDT
//*
./ REPL NAME=READCUST
//MATEARRU JOB 'Read Customer Data file',CLASS=A,MSGCLASS=X,
// NOTIFY=&SYUID
/*JOBPARM LINES=999
//******************************************************************
//* Copyright Amazon.com, Inc. or its affiliates.
//* All Rights Reserved.
//*
//* Licensed under the Apache License, Version 2.0 (the "License").
//* You may not use this file except in compliance with the License.
//* You may obtain a copy of the License at
//*
//*    http://www.apache.org/licenses/LICENSE-2.0
//*
//* Unless required by applicable law or agreed to in writing,
//* software distributed under the License is distributed on an
//* "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND,
//* either express or implied. See the License for the specific
//* language governing permissions and limitations under the License
//* *******************************************************************
//* RUN THE PROGRAM THAT READS THE CUSTOMER MASTER VSAM FILE
//* *******************************************************************
//STEP05 EXEC PGM=CBCUS01C
//STEPLIB  DD DISP=SHR,
//         DSN=MATEAR.CARDDEMO.LOADLIB
//CUSTFILE DD DISP=SHR,
//         DSN=MATEAR.CARDDEMO.CUSTDATA.VSAM.KSDS
//SYSOUT   DD SYSOUT=*
//SYSPRINT DD SYSOUT=*
//*
//* Ver: CardDemo_v1.0-15-g27d6c6f-68 Date: 2022-07-19 23:23:07 CDT
//*
./ REPL NAME=READXREF
//MATEARRX JOB 'Read Cross Ref file',CLASS=A,MSGCLASS=X,
// NOTIFY=&SYSUID
/*JOBPARM LINES=999
//******************************************************************
//* Copyright Amazon.com, Inc. or its affiliates.
//* All Rights Reserved.
//*
//* Licensed under the Apache License, Version 2.0 (the "License").
//* You may not use this file except in compliance with the License.
//* You may obtain a copy of the License at
//*
//*    http://www.apache.org/licenses/LICENSE-2.0
//*
//* Unless required by applicable law or agreed to in writing,
//* software distributed under the License is distributed on an
//* "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND,
//* either express or implied. See the License for the specific
//* language governing permissions and limitations under the License
//******************************************************************
//* *******************************************************************
//* RUN THE PROGRAM THAT READS THE XREF MASTER VSAM FILE
//* *******************************************************************
//STEP05 EXEC PGM=CBACT03C
//STEPLIB  DD DISP=SHR,
//         DSN=MATEAR.CARDDEMO.LOADLIB
//XREFFILE DD DISP=SHR,
//         DSN=MATEAR.CARDDEMO.CARDXREF.VSAM.KSDS
//SYSOUT   DD SYSOUT=*
//SYSPRINT DD SYSOUT=*
//*
//* Ver: CardDemo_v1.0-15-g27d6c6f-68 Date: 2022-07-19 23:23:07 CDT
//*
./ REPL NAME=REPTFILE
//MATEARG3 JOB 'DEF GDG FOR REPORT FILE',
// CLASS=A,MSGCLASS=X,NOTIFY=&SYSUID
/*JOBPARM LINES=999
//******************************************************************
//* Copyright Amazon.com, Inc. or its affiliates.
//* All Rights Reserved.
//*
//* Licensed under the Apache License, Version 2.0 (the "License").
//* You may not use this file except in compliance with the License.
//* You may obtain a copy of the License at
//*
//*    http://www.apache.org/licenses/LICENSE-2.0
//*
//* Unless required by applicable law or agreed to in writing,
//* software distributed under the License is distributed on an
//* "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND,
//* either express or implied. See the License for the specific
//* language governing permissions and limitations under the License
//******************************************************************
//* *******************************************************************
//* DELETE TRANSACATION MASTER VSAM FILE IF ONE ALREADY EXISTS
//* *******************************************************************
//STEP05 EXEC PGM=IDCAMS
//SYSPRINT DD   SYSOUT=*
//SYSIN    DD   *
   DEFINE GENERATIONDATAGROUP -
   (NAME(MATEAR.CARDDEMO.TRANREPT) -
    LIMIT(10) -
   )
/*
//*
//* Ver: CardDemo_v1.0-15-g27d6c6f-68 Date: 2022-07-19 23:23:07 CDT
//*
./ REPL NAME=TCATBALF
//MATEARTB JOB 'DEFINE TRANCAT BAL',CLASS=A,MSGCLASS=X,
// NOTIFY=&SYSUID
/*JOBPARM LINES=999
//******************************************************************
//* Copyright Amazon.com, Inc. or its affiliates.
//* All Rights Reserved.
//*
//* Licensed under the Apache License, Version 2.0 (the "License").
//* You may not use this file except in compliance with the License.
//* You may obtain a copy of the License at
//*
//*    http://www.apache.org/licenses/LICENSE-2.0
//*
//* Unless required by applicable law or agreed to in writing,
//* software distributed under the License is distributed on an
//* "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND,
//* either express or implied. See the License for the specific
//* language governing permissions and limitations under the License
//******************************************************************
//* *******************************************************************
//* DELETE TRANSACTION CATEGORY BALANCE VSAM FILE IF ONE ALREADY EXISTS
//* *******************************************************************
//STEP05 EXEC PGM=IDCAMS
//SYSPRINT DD   SYSOUT=*
//SYSIN    DD   *
   DELETE MATEAR.CARDDEMO.TCATBALF.VSAM.KSDS -
          CLUSTER
   SET    MAXCC = 0
/*
//*
//* *******************************************************************
//* DEFINE TRANSACTION CATEGORY BALANCE VSAM FILE
//* *******************************************************************
//STEP10 EXEC PGM=IDCAMS
//SYSPRINT DD   SYSOUT=*
//SYSIN    DD   *
   DEFINE CLUSTER (NAME(MATEAR.CARDDEMO.TCATBALF.VSAM.KSDS) -
          TRACKS(15 75) -
          KEYS(17 0) -
          RECORDSIZE(50 50) -
          SHAREOPTIONS(2 3) -
          ERASE -
          INDEXED -
          ) -
          DATA (NAME(MATEAR.CARDDEMO.TCATBALF.VSAM.KSDS.DATA) -
          ) -
          INDEX (NAME(MATEAR.CARDDEMO.TCATBALF.VSAM.KSDS.INDEX) -
          )
/*
//* *******************************************************************
//* COPY DATA FROM FLAT FILE TO VSAM FILE
//* *******************************************************************
//STEP15 EXEC PGM=IDCAMS
//SYSPRINT DD   SYSOUT=*
//TCATBAL DD DISP=SHR,
//         DSN=MATEAR.CARDDEMO.TCATBALF.PS
//TCATBALV DD DISP=OLD,
//         DSN=MATEAR.CARDDEMO.TCATBALF.VSAM.KSDS
//SYSIN    DD   *
   REPRO INFILE(TCATBAL) OUTFILE(TCATBALV)
/*
//*
//* Ver: CardDemo_v1.0-15-g27d6c6f-68 Date: 2022-07-19 23:23:07 CDT
//*
./ REPL NAME=TRANBKP
//MATEARBK JOB 'Backup Transaction Master',CLASS=A,MSGCLASS=X,
//  NOTIFY=&SYSUID
/*JOBPARM LINES=999
//******************************************************************
//* Copyright Amazon.com, Inc. or its affiliates.
//* All Rights Reserved.
//*
//* Licensed under the Apache License, Version 2.0 (the "License").
//* You may not use this file except in compliance with the License.
//* You may obtain a copy of the License at
//*
//*    http://www.apache.org/licenses/LICENSE-2.0
//*
//* Unless required by applicable law or agreed to in writing,
//* software distributed under the License is distributed on an
//* "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND,
//* either express or implied. See the License for the specific
//* language governing permissions and limitations under the License
//******************************************************************
//JOBLIB JCLLIB ORDER=('MATEAR.CARDDEMO.PROC')
//* *******************************************************************
//* Repro the processed transaction file
//* *******************************************************************
//STEP05R EXEC PROC=REPROC,
// CNTLLIB=MATEAR.CARDDEMO.CTL
//*
//PRC001.FILEIN  DD DISP=SHR,
//        DSN=MATEAR.CARDDEMO.TRANSACT.VSAM.KSDS
//*
//PRC001.FILEOUT DD DISP=(NEW,CATLG,DELETE),
//        UNIT=SYSDA,
//        DCB=(LRECL=350,RECFM=FB,BLKSIZE=0),
//        SPACE=(TRK,(15,15),RLSE),
//        DSN=MATEAR.CARDDEMO.TRANSACT.BKUP(+1)
//* *******************************************************************
//* DELETE TRANSACATION MASTER VSAM FILE IF ONE ALREADY EXISTS
//* *******************************************************************
//STEP05 EXEC PGM=IDCAMS
//SYSPRINT DD   SYSOUT=*
//SYSIN    DD   *
   DELETE MATEAR.CARDDEMO.TRANSACT.VSAM.KSDS -
          CLUSTER
   IF MAXCC LE 08 THEN SET MAXCC = 0
   DELETE MATEAR.CARDDEMO.TRANSACT.VSAM.AIX -
          ALTERNATEINDEX
   IF MAXCC LE 08 THEN SET MAXCC = 0
/*
//*
//* *******************************************************************
//* DEFINE TRANSACATION MASTER VSAM FILE
//* *******************************************************************
//STEP10 EXEC PGM=IDCAMS,COND=(4,LT)
//SYSPRINT DD   SYSOUT=*
//SYSIN    DD   *
   DEFINE CLUSTER (NAME(MATEAR.CARDDEMO.TRANSACT.VSAM.KSDS) -
          TRACKS(15 75) -
          KEYS(16 0) -
          RECORDSIZE(350 350) -
          SHAREOPTIONS(2 3) -
          ERASE -
          INDEXED -
          ) -
          DATA (NAME(MATEAR.CARDDEMO.TRANSACT.VSAM.KSDS.DATA) -
          ) -
          INDEX (NAME(MATEAR.CARDDEMO.TRANSACT.VSAM.KSDS.INDEX) -
          )
/*
//*
//* Ver: CardDemo_v1.0-15-g27d6c6f-68 Date: 2022-07-19 23:23:08 CDT
//*
./ REPL NAME=TRANCATG
//MATEARTC JOB 'DEFINE TRAN CATEGORY',
// CLASS=A,MSGCLASS=X,NOTIFY=&SYSUID
/*JOBPARM LINES=999
//******************************************************************
//* Copyright Amazon.com, Inc. or its affiliates.
//* All Rights Reserved.
//*
//* Licensed under the Apache License, Version 2.0 (the "License").
//* You may not use this file except in compliance with the License.
//* You may obtain a copy of the License at
//*
//*    http://www.apache.org/licenses/LICENSE-2.0
//*
//* Unless required by applicable law or agreed to in writing,
//* software distributed under the License is distributed on an
//* "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND,
//* either express or implied. See the License for the specific
//* language governing permissions and limitations under the License
//******************************************************************
//* *******************************************************************
//* DELETE TRANSACTION CATEGORY TYPE VSAM FILE IF ONE ALREADY EXISTS
//* *******************************************************************
//STEP05 EXEC PGM=IDCAMS
//SYSPRINT DD   SYSOUT=*
//SYSIN    DD   *
   DELETE MATEAR.CARDDEMO.TRANCATG.VSAM.KSDS -
          CLUSTER
   SET    MAXCC = 0
/*
//*
//* *******************************************************************
//* DEFINE TRANSACTION CATEGORY TYPE VSAM FILE
//* *******************************************************************
//STEP10 EXEC PGM=IDCAMS
//SYSPRINT DD   SYSOUT=*
//SYSIN    DD   *
   DEFINE CLUSTER (NAME(MATEAR.CARDDEMO.TRANCATG.VSAM.KSDS) -
          TRACKS(15 75) -
          KEYS(6 0) -
          RECORDSIZE(60 60) -
          SHAREOPTIONS(2 3) -
          ERASE -
          INDEXED -
          ) -
          DATA (NAME(MATEAR.CARDDEMO.TRANCATG.VSAM.KSDS.DATA) -
          ) -
          INDEX (NAME(MATEAR.CARDDEMO.TRANCATG.VSAM.KSDS.INDEX) -
          )
/*
//* *******************************************************************
//* COPY DATA FROM FLAT FILE TO VSAM FILE
//* *******************************************************************
//STEP15 EXEC PGM=IDCAMS
//SYSPRINT DD   SYSOUT=*
//TRANCATG DD DISP=SHR,
//         DSN=MATEAR.CARDDEMO.TRANCATG.PS
//TCATVSAM DD DISP=OLD,
//         DSN=MATEAR.CARDDEMO.TRANCATG.VSAM.KSDS
//SYSIN    DD   *
   REPRO INFILE(TRANCATG) OUTFILE(TCATVSAM)
/*
//*
//* Ver: CardDemo_v1.0-15-g27d6c6f-68 Date: 2022-07-19 23:23:08 CDT
//*
./ REPL NAME=TRANIDX
//MATEARTX JOB 'Define AIX on Transaction Master',CLASS=A,MSGCLASS=X,
//  NOTIFY=&SYSUID
/*JOBPARM LINES=999
//******************************************************************
//* Copyright Amazon.com, Inc. or its affiliates.
//* All Rights Reserved.
//*
//* Licensed under the Apache License, Version 2.0 (the "License").
//* You may not use this file except in compliance with the License.
//* You may obtain a copy of the License at
//*
//*    http://www.apache.org/licenses/LICENSE-2.0
//*
//* Unless required by applicable law or agreed to in writing,
//* software distributed under the License is distributed on an
//* "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND,
//* either express or implied. See the License for the specific
//* language governing permissions and limitations under the License
//******************************************************************
//*-------------------------------------------------------------------*
//* CREATE ALTERNATE INDEX ON PROCESSED TIMESTAMP
//*-------------------------------------------------------------------*
//STEP20  EXEC PGM=IDCAMS
//SYSPRINT DD  SYSOUT=*
//SYSIN    DD  *
   DEFINE ALTERNATEINDEX (NAME(MATEAR.CARDDEMO.TRANSACT.VSAM.AIX)-
   RELATE(MATEAR.CARDDEMO.TRANSACT.VSAM.KSDS)                    -
   KEYS(26 304)                                                  -
   NONUNIQUEKEY                                                  -
   UPGRADE                                                       -
   RECORDSIZE(350,350)                                           -
   TRACKS(75,15))                                               -
   DATA (NAME(MATEAR.CARDDEMO.TRANSACT.VSAM.AIX.DATA))           -
   INDEX (NAME(MATEAR.CARDDEMO.TRANSACT.VSAM.AIX.INDEX))
/*
//*-------------------------------------------------------------------*
//* DEFINE PATH IS USED TO RELATE THE ALTERNATE INDEX TO BASE CLUSTER
//*-------------------------------------------------------------------*
//STEP25  EXEC PGM=IDCAMS
//SYSPRINT DD  SYSOUT=*
//SYSIN    DD  *
  DEFINE PATH                                           -
   (NAME(MATEAR.CARDDEMO.TRANSACT.VSAM.AIX.PATH)        -
    PATHENTRY(MATEAR.CARDDEMO.TRANSACT.VSAM.AIX))
/*
//*------------------------------------------------------------------
//* BUILD ALTERNATE INDEX CLUSTER
//*-------------------------------------------------------------------*
//STEP30  EXEC PGM=IDCAMS
//SYSPRINT DD  SYSOUT=*
//SYSIN    DD  *
   BLDINDEX                                                      -
   INDATASET(MATEAR.CARDDEMO.TRANSACT.VSAM.KSDS)                 -
   OUTDATASET(MATEAR.CARDDEMO.TRANSACT.VSAM.AIX)
/*
//*
//* Ver: CardDemo_v1.0-15-g27d6c6f-68 Date: 2022-07-19 23:23:08 CDT
//*
./ REPL NAME=TRANREPT
//MATEARTR JOB 'TRANSACTION REPORT',
// CLASS=A,MSGCLASS=X,NOTIFY=&SYSUID
/*JOBPARM LINES=999
//******************************************************************
//* Copyright Amazon.com, Inc. or its affiliates.
//* All Rights Reserved.
//*
//* Licensed under the Apache License, Version 2.0 (the "License").
//* You may not use this file except in compliance with the License.
//* You may obtain a copy of the License at
//*
//*    http://www.apache.org/licenses/LICENSE-2.0
//*
//* Unless required by applicable law or agreed to in writing,
//* software distributed under the License is distributed on an
//* "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND,
//* either express or implied. See the License for the specific
//* language governing permissions and limitations under the License
//******************************************************************
//JOBLIB JCLLIB ORDER=('MATEAR.CARDDEMO.PROC')
//* ********************************************************`**********
//* Unload the processed transaction file
//* *******************************************************************
//STEP05R EXEC PROC=REPROC,
// CNTLLIB=MATEAR.CARDDEMO.CTL
//*
//PRC001.FILEIN  DD DISP=SHR,
//        DSN=MATEAR.CARDDEMO.TRANSACT.VSAM.KSDS
//*
//PRC001.FILEOUT DD DISP=(NEW,CATLG,DELETE),
//        UNIT=SYSDA,
//        DCB=(LRECL=350,RECFM=FB,BLKSIZE=0),
//        SPACE=(TRK,(15,15),RLSE),
//        DSN=MATEAR.CARDDEMO.TRANSACT.BKUP(+1)
//* *******************************************************************
//* Filter the transactions for a the parm date and sort by card num
//* *******************************************************************
//STEP05R  EXEC PGM=SORT
//SORTIN   DD DISP=SHR,
//         DSN=MATEAR.CARDDEMO.TRANSACT.BKUP(+1)
//SYMNAMES DD *
TRAN-CARD-NUM,263,16,ZD
TRAN-PROC-DT,305,10,CH
PARM-START-DATE,C'2022-01-01'                                      //Date
PARM-END-DATE,C'2026-12-31'                                        //Date
//SYSIN    DD *
 SORT FIELDS=(TRAN-CARD-NUM,A)
 INCLUDE COND=(TRAN-PROC-DT,GE,PARM-START-DATE,AND,
         TRAN-PROC-DT,LE,PARM-END-DATE)
/*
//SYSOUT   DD SYSOUT=*
//SORTOUT  DD DISP=(NEW,CATLG,DELETE),
//         UNIT=SYSDA,
//         DCB=(*.SORTIN),
//         SPACE=(TRK,(15,15),RLSE),
//         DSN=MATEAR.CARDDEMO.TRANSACT.DALY(+1)
//* *******************************************************************
//* Produce a formatted report for processed transactions
//* *******************************************************************
//STEP10R EXEC PGM=CBTRN03C
//STEPLIB  DD DISP=SHR,
//         DSN=MATEAR.CARDDEMO.LOADLIB
//SYSOUT   DD SYSOUT=*
//SYSPRINT DD SYSOUT=*
//* Input files
//TRANFILE DD DISP=SHR,
//         DSN=MATEAR.CARDDEMO.TRANSACT.DALY(+1)
//CARDXREF DD DISP=SHR,
//         DSN=MATEAR.CARDDEMO.CARDXREF.VSAM.KSDS
//TRANTYPE DD DISP=SHR,
//         DSN=MATEAR.CARDDEMO.TRANTYPE.VSAM.KSDS
//TRANCATG DD DISP=SHR,
//         DSN=MATEAR.CARDDEMO.TRANCATG.VSAM.KSDS
//DATEPARM DD DISP=SHR,
//         DSN=MATEAR.CARDDEMO.DATEPARM
//* Output files
//TRANREPT DD DISP=(NEW,CATLG,DELETE),
//         UNIT=SYSDA,
//         DCB=(LRECL=133,RECFM=FB,BLKSIZE=0),
//         SPACE=(TRK,(15,15),RLSE),
//         DSN=MATEAR.CARDDEMO.TRANREPT(+1)
//
//*
//* Ver: CardDemo_v1.0-15-g27d6c6f-68 Date: 2022-07-19 23:23:08 CDT
//*
./ REPL NAME=TRANTYPE
//MATEARTT JOB 'DEFINE TRAN TYPE',
// CLASS=A,MSGCLASS=X,NOTIFY=&SYSUID
/*JOBPARM LINES=999
//******************************************************************
//* Copyright Amazon.com, Inc. or its affiliates.
//* All Rights Reserved.
//*
//* Licensed under the Apache License, Version 2.0 (the "License").
//* You may not use this file except in compliance with the License.
//* You may obtain a copy of the License at
//*
//*    http://www.apache.org/licenses/LICENSE-2.0
//*
//* Unless required by applicable law or agreed to in writing,
//* software distributed under the License is distributed on an
//* "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND,
//* either express or implied. See the License for the specific
//* language governing permissions and limitations under the License
//******************************************************************
//* *******************************************************************
//* DELETE TRANSACATION TYPE VSAM FILE IF ONE ALREADY EXISTS
//* *******************************************************************
//STEP05 EXEC PGM=IDCAMS
//SYSPRINT DD   SYSOUT=*
//SYSIN    DD   *
   DELETE MATEAR.CARDDEMO.TRANTYPE.VSAM.KSDS -
          CLUSTER
   SET    MAXCC = 0
/*
//*
//* *******************************************************************
//* DEFINE TRANSACATION TYPE VSAM FILE
//* *******************************************************************
//STEP10 EXEC PGM=IDCAMS
//SYSPRINT DD   SYSOUT=*
//SYSIN    DD   *
   DEFINE CLUSTER (NAME(MATEAR.CARDDEMO.TRANTYPE.VSAM.KSDS) -
          TRACKS(15 75) -
          KEYS(2 0) -
          RECORDSIZE(60 60) -
          SHAREOPTIONS(1 4) -
          ERASE -
          INDEXED -
          ) -
          DATA (NAME(MATEAR.CARDDEMO.TRANTYPE.VSAM.KSDS.DATA) -
          ) -
          INDEX (NAME(MATEAR.CARDDEMO.TRANTYPE.VSAM.KSDS.INDEX) -
          )
/*
//* *******************************************************************
//* COPY DATA FROM FLAT FILE TO VSAM FILE
//* *******************************************************************
//STEP15 EXEC PGM=IDCAMS
//SYSPRINT DD   SYSOUT=*
//TRANTYPE DD DISP=SHR,
//         DSN=MATEAR.CARDDEMO.TRANTYPE.PS
//TTYPVSAM DD DISP=OLD,
//         DSN=MATEAR.CARDDEMO.TRANTYPE.VSAM.KSDS
//SYSIN    DD   *
   REPRO INFILE(TRANTYPE) OUTFILE(TTYPVSAM)
/*
//*
//* Ver: CardDemo_v1.0-15-g27d6c6f-68 Date: 2022-07-19 23:23:08 CDT
//*
./ REPL NAME=WAITSTEP
//MATEARWT JOB 'WAIT STEP',CLASS=A,MSGCLASS=X,
// NOTIFY=&SYSUID
/*JOBPARM LINES=999
//******************************************************************
//* Copyright Amazon.com, Inc. or its affiliates.
//* All Rights Reserved.
//*
//* Licensed under the Apache License, Version 2.0 (the "License").
//* You may not use this file except in compliance with the License.
//* You may obtain a copy of the License at
//*
//*    http://www.apache.org/licenses/LICENSE-2.0
//*
//* Unless required by applicable law or agreed to in writing,
//* software distributed under the License is distributed on an
//* "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND,
//* either express or implied. See the License for the specific
//* language governing permissions and limitations under the License
//******************************************************************
//* *******************************************************************
//* WAIT FOR CENTISECONDS IN THE PARM EG: 00003600  = 36 SECONDS
//* *******************************************************************
//WAIT     EXEC PGM=COBSWAIT
//STEPLIB  DD DSN=MATEAR.CARDDEMO.LOADLIB,DISP=SHR
//SYSOUT DD SYSOUT=*
//SYSIN    DD *
00003600      VALUE IN CENTISECONDS                                     00080000
/*
./ ADD NAME=MARBSET
//MATEARBS JOB (529),'MAR BATCH SETUP',CLASS=A,MSGCLASS=X,
//             MSGLEVEL=(1,1),NOTIFY=&SYSUID
/*JOBPARM LINES=999
//* BATCH INPUT FILES: REFERENCE DATA, DAILY TRANSACTIONS, DATEPARM
//DEL      EXEC PGM=IEFBR14
//D0       DD DSN=MATEAR.CARDDEMO.TRANTYPE.PS,
//            DISP=(MOD,DELETE,DELETE),SPACE=(TRK,1)
//D1       DD DSN=MATEAR.CARDDEMO.TRANCATG.PS,
//            DISP=(MOD,DELETE,DELETE),SPACE=(TRK,1)
//D2       DD DSN=MATEAR.CARDDEMO.DISCGRP.PS,
//            DISP=(MOD,DELETE,DELETE),SPACE=(TRK,1)
//D3       DD DSN=MATEAR.CARDDEMO.TCATBALF.PS,
//            DISP=(MOD,DELETE,DELETE),SPACE=(TRK,1)
//D4       DD DSN=MATEAR.CARDDEMO.DALYTRAN.PS,
//            DISP=(MOD,DELETE,DELETE),SPACE=(TRK,1)
//D5       DD DSN=MATEAR.CARDDEMO.DATEPARM,
//            DISP=(MOD,DELETE,DELETE),SPACE=(TRK,1)
//BUILD    EXEC PGM=ICETOOL
//TOOLMSG  DD SYSOUT=*
//DFSMSG   DD SYSOUT=*
//TOOLIN   DD *
  COPY FROM(ITT) TO(OTT) USING(C060)
  COPY FROM(ITC) TO(OTC) USING(C060)
  COPY FROM(IDG) TO(ODG) USING(C050)
  COPY FROM(ITB) TO(OTB) USING(C050)
  COPY FROM(IDT) TO(HDT) USING(C050)
  RESIZE FROM(HDT) TO(ODT) TOLEN(350)
  COPY FROM(IDP) TO(ODP)
/*
//C060CNTL DD *
  OUTREC BUILD=(1,60)
/*
//C050CNTL DD *
  OUTREC BUILD=(1,50)
/*
//OTT      DD DSN=MATEAR.CARDDEMO.TRANTYPE.PS,DISP=(NEW,CATLG,DELETE),
//            UNIT=SYSDA,SPACE=(TRK,(5,5),RLSE),
//            DCB=(RECFM=FB,LRECL=60)
//OTC      DD DSN=MATEAR.CARDDEMO.TRANCATG.PS,DISP=(NEW,CATLG,DELETE),
//            UNIT=SYSDA,SPACE=(TRK,(5,5),RLSE),
//            DCB=(RECFM=FB,LRECL=60)
//ODG      DD DSN=MATEAR.CARDDEMO.DISCGRP.PS,DISP=(NEW,CATLG,DELETE),
//            UNIT=SYSDA,SPACE=(TRK,(5,5),RLSE),
//            DCB=(RECFM=FB,LRECL=50)
//OTB      DD DSN=MATEAR.CARDDEMO.TCATBALF.PS,DISP=(NEW,CATLG,DELETE),
//            UNIT=SYSDA,SPACE=(TRK,(5,5),RLSE),
//            DCB=(RECFM=FB,LRECL=50)
//ODT      DD DSN=MATEAR.CARDDEMO.DALYTRAN.PS,DISP=(NEW,CATLG,DELETE),
//            UNIT=SYSDA,SPACE=(TRK,(5,5),RLSE),
//            DCB=(RECFM=FB,LRECL=350)
//ODP      DD DSN=MATEAR.CARDDEMO.DATEPARM,DISP=(NEW,CATLG,DELETE),
//            UNIT=SYSDA,SPACE=(TRK,(5,5),RLSE),
//            DCB=(RECFM=FB,LRECL=80)
//HDT      DD DSN=&&HDT,DISP=(NEW,PASS),SPACE=(TRK,(30,15)),
//            UNIT=SYSDA,DCB=(RECFM=FB,LRECL=50)
//ITT      DD DATA,DLM=$$
01Purchase                                          00000000
02Payment                                           00000000
03Credit                                            00000000
04Authorization                                     00000000
05Refund                                            00000000
06Reversal                                          00000000
07Adjustment                                        00000000
$$
//ITC      DD DATA,DLM=$$
010001Regular Sales Draft                               0000
010002Regular Cash Advance                              0000
010003Convenience Check Debit                           0000
010004ATM Cash Advance                                  0000
010005Interest Amount                                   0000
020001Cash payment                                      0000
020002Electronic payment                                0000
020003Check payment                                     0000
030001Credit to Account                                 0000
030002Credit to Purchase balance                        0000
030003Credit to Cash balance                            0000
040001Zero dollar authorization                         0000
040002Online purchase authorization                     0000
040003Travel booking authorization                      0000
050001Refund credit                                     0000
060001Fraud reversal                                    0000
060002Non-fraud reversal                                0000
070001Sales draft credit adjustment                     0000
$$
//IDG      DD DATA,DLM=$$
A00000000001000100150{0000000000000000000000000000
A00000000001000200250{0000000000000000000000000000
A00000000001000300250{0000000000000000000000000000
A00000000001000400250{0000000000000000000000000000
A00000000002000100000{0000000000000000000000000000
A00000000002000200000{0000000000000000000000000000
A00000000002000300000{0000000000000000000000000000
A00000000003000100000{0000000000000000000000000000
A00000000003000200000{0000000000000000000000000000
A00000000003000300000{0000000000000000000000000000
A00000000004000100150{0000000000000000000000000000
A00000000004000200150{0000000000000000000000000000
A00000000004000300150{0000000000000000000000000000
A00000000005000100150{0000000000000000000000000000
A00000000006000100150{0000000000000000000000000000
A00000000006000200150{0000000000000000000000000000
A00000000007000100150{0000000000000000000000000000
DEFAULT   01000100150{0000000000000000000000000000
DEFAULT   01000200250{0000000000000000000000000000
DEFAULT   01000300250{0000000000000000000000000000
DEFAULT   01000400250{0000000000000000000000000000
DEFAULT   02000100000{0000000000000000000000000000
DEFAULT   02000200000{0000000000000000000000000000
DEFAULT   02000300000{0000000000000000000000000000
DEFAULT   03000100000{0000000000000000000000000000
DEFAULT   03000200000{0000000000000000000000000000
DEFAULT   03000300000{0000000000000000000000000000
DEFAULT   04000100150{0000000000000000000000000000
DEFAULT   04000200150{0000000000000000000000000000
DEFAULT   04000300150{0000000000000000000000000000
DEFAULT   05000100150{0000000000000000000000000000
DEFAULT   06000100150{0000000000000000000000000000
DEFAULT   06000200150{0000000000000000000000000000
DEFAULT   07000100150{0000000000000000000000000000
ZEROAPR   01000100000{0000000000000000000000000000
ZEROAPR   01000200000{0000000000000000000000000000
ZEROAPR   01000300000{0000000000000000000000000000
ZEROAPR   01000400000{0000000000000000000000000000
ZEROAPR   02000100000{0000000000000000000000000000
ZEROAPR   02000200000{0000000000000000000000000000
ZEROAPR   02000300000{0000000000000000000000000000
ZEROAPR   03000100000{0000000000000000000000000000
ZEROAPR   03000200000{0000000000000000000000000000
ZEROAPR   03000300000{0000000000000000000000000000
ZEROAPR   04000100000{0000000000000000000000000000
ZEROAPR   04000200000{0000000000000000000000000000
ZEROAPR   04000300000{0000000000000000000000000000
ZEROAPR   05000100000{0000000000000000000000000000
ZEROAPR   06000100000{0000000000000000000000000000
ZEROAPR   06000200000{0000000000000000000000000000
ZEROAPR   07000100000{0000000000000000000000000000
$$
//ITB      DD DATA,DLM=$$
000000000010100010000000000{0000000000000000000000
000000000020100010000000000{0000000000000000000000
000000000030100010000000000{0000000000000000000000
000000000040100010000000000{0000000000000000000000
000000000050100010000000000{0000000000000000000000
000000000060100010000000000{0000000000000000000000
000000000070100010000000000{0000000000000000000000
000000000080100010000000000{0000000000000000000000
000000000090100010000000000{0000000000000000000000
000000000100100010000000000{0000000000000000000000
000000000110100010000000000{0000000000000000000000
000000000120100010000000000{0000000000000000000000
000000000130100010000000000{0000000000000000000000
000000000140100010000000000{0000000000000000000000
000000000150100010000000000{0000000000000000000000
000000000160100010000000000{0000000000000000000000
000000000170100010000000000{0000000000000000000000
000000000180100010000000000{0000000000000000000000
000000000190100010000000000{0000000000000000000000
000000000200100010000000000{0000000000000000000000
000000000210100010000000000{0000000000000000000000
000000000220100010000000000{0000000000000000000000
000000000230100010000000000{0000000000000000000000
000000000240100010000000000{0000000000000000000000
000000000250100010000000000{0000000000000000000000
000000000260100010000000000{0000000000000000000000
000000000270100010000000000{0000000000000000000000
000000000280100010000000000{0000000000000000000000
000000000290100010000000000{0000000000000000000000
000000000300100010000000000{0000000000000000000000
000000000310100010000000000{0000000000000000000000
000000000320100010000000000{0000000000000000000000
000000000330100010000000000{0000000000000000000000
000000000340100010000000000{0000000000000000000000
000000000350100010000000000{0000000000000000000000
000000000360100010000000000{0000000000000000000000
000000000370100010000000000{0000000000000000000000
000000000380100010000000000{0000000000000000000000
000000000390100010000000000{0000000000000000000000
000000000400100010000000000{0000000000000000000000
000000000410100010000000000{0000000000000000000000
000000000420100010000000000{0000000000000000000000
000000000430100010000000000{0000000000000000000000
000000000440100010000000000{0000000000000000000000
000000000450100010000000000{0000000000000000000000
000000000460100010000000000{0000000000000000000000
000000000470100010000000000{0000000000000000000000
000000000480100010000000000{0000000000000000000000
000000000490100010000000000{0000000000000000000000
000000000500100010000000000{0000000000000000000000
$$
//IDT      DD DATA,DLM=$$
0000000000683580010001POS TERM  Purchase at Abshir
e-Lowe
                                0000005047G8000000
00Abshire-Lowe
  North Enoshaven
  72112     48594526128770652022-06-10 19:27:53.00
0000
0000000001774260030001OPERATOR  Return item at Nit
zsche, Nicolas and Lowe
                                0000009190}8000000
00Nitzsche, Nicolas and Lowe
  Fidelshire
  53378     09279871086362322022-06-10 19:27:53.00
0000
0000000006292564010001POS TERM  Purchase at Ernser
, Roob and Gleason
                                0000000678H8000000
00Ernser, Roob and Gleason
  North Makenziemouth
  78487-796560096191506745262022-06-10 19:27:53.00
0000
0000000009101861010001POS TERM  Purchase at Guann
LLC
                                0000002817G8000000
00Guann LLC
  South Lynn
  51508-916680405804103486802022-06-10 19:27:53.00
0000
0000000010142252010001POS TERM  Purchase at Kertzm
ann-Schoen
                                0000004546F8000000
00Kertzmann-Schoen
  East Eulahstad
  98754-108956568305449812162022-06-10 19:27:53.00
0000
0000000010229018010001POS TERM  Purchase at Gislas
on-Medhurst
                                0000008499I8000000
00Gislason-Medhurst
  Colleenburgh
  23712-208073793356346611422022-06-10 19:27:53.00
0000
0000000016259484030001OPERATOR  Return item at Sip
es Inc
                                0000000567P8000000
00Sipes Inc
  Emilioside
  93329     40115008917773672022-06-10 19:27:53.00
0000
0000000017874199010001POS TERM  Purchase at Legros
 Group
                                0000003736F8000000
00Legros Group
  Carmeloborough
  34849-512780405804103486802022-06-10 19:27:53.00
0000
0000000019065428030001OPERATOR  Return item at Tur
cotte Group
                                0000005358Q8000000
00Turcotte Group
  Andrewfurt
  41346-378965035351817959922022-06-10 19:27:53.00
0000
0000000021711604010001POS TERM  Purchase at Gleaso
n, Shanahan and Reynolds
                                0000004161A8000000
00Gleason, Shanahan and Reynolds
  Myrticeport
  21768-082395017337214298932022-06-10 19:27:53.00
0000
0000000025430891010001POS TERM  Purchase at Beatty
-Hessel
                                0000000943C8000000
00Beatty-Hessel
  Simonisport
  52595     32607636123375602022-06-10 19:27:53.00
0000
0000000028097268010001POS TERM  Purchase at Wolf,
Cruickshank and Bode
                                0000002502B8000000
00Wolf, Cruickshank and Bode
  Fritzchester
  20195-515670941427510555512022-06-10 19:27:53.00
0000
0000000030755266010001POS TERM  Purchase at Ratke
LLC
                                0000008295E8000000
00Ratke LLC
  Brendenfort
  35302-649537662819841551542022-06-10 19:27:53.00
0000
0000000032979555010001POS TERM  Purchase at Treute
l-Leffler
                                0000000294D8000000
00Treutel-Leffler
  New Nicolette
  65014-004565092303625538162022-06-10 19:27:53.00
0000
0000000033688127010001POS TERM  Purchase at Schinn
er-Steuber
                                0000009589I8000000
00Schinner-Steuber
  Schmittchester
  50777-553537662819841551542022-06-10 19:27:53.00
0000
0000000040455859010001POS TERM  Purchase at Brekke
, Bradtke and Weimann
                                0000007154D8000000
00Brekke, Bradtke and Weimann
  Veummouth
  18481-501311421676928789312022-06-10 19:27:53.00
0000
0000000043636099030001OPERATOR  Return item at Nad
er-Bayer
                                0000009456O8000000
00Nader-Bayer
  Goyetteville
  35324     29401393623004492022-06-10 19:27:53.00
0000
0000000051205286010001POS TERM  Purchase at Goodwi
n, Von and Krajcik
                                0000006493C8000000
00Goodwin, Von and Krajcik
  Ericmouth
  03874     70941427510555512022-06-10 19:27:53.00
0000
0000000054288996010001POS TERM  Purchase at Cremin
 and Sons
                                0000005026F8000000
00Cremin and Sons
  Bartonside
  08677     45347841027139512022-06-10 19:27:53.00
0000
0000000054727064010001POS TERM  Purchase at McDerm
ott, Lockman and Weimann
                                0000003031A8000000
00McDermott, Lockman and Weimann
  West Nedra
  05293     10140865652243502022-06-10 19:27:53.00
0000
0000000058866561010001POS TERM  Purchase at Blick-
Rippin
                                0000001838H8000000
00Blick-Rippin
  East Julien
  87157     05000244537657402022-06-10 19:27:53.00
0000
0000000060921254010001POS TERM  Purchase at Kihn-Q
uigley
                                0000007793C8000000
00Kihn-Quigley
  New Katrine
  42756-058457873512288793392022-06-10 19:27:53.00
0000
0000000061394789030001OPERATOR  Return item at Hea
ney-Raynor
                                0000000709R8000000
00Heaney-Raynor
  North Daisy
  28696     27453037200020902022-06-10 19:27:53.00
0000
0000000070754800010001POS TERM  Purchase at Blick,
 Kris and Gerlach
                                0000003551A8000000
00Blick, Kris and Gerlach
  Lake Shawnabury
  65183-096309238771932473302022-06-10 19:27:53.00
0000
0000000072220498010001POS TERM  Purchase at Graham
 LLC
                                0000006601A8000000
00Graham LLC
  Ozellaside
  89313-074763492503316485092022-06-10 19:27:53.00
0000
0000000084515950010001POS TERM  Purchase at Bradtk
e Group
                                0000003250{8000000
00Bradtke Group
  Gerardland
  63873     89313693518947832022-06-10 19:27:53.00
0000
0000000085824369010001POS TERM  Purchase at Pollic
h-Mosciski
                                0000009997G8000000
00Pollich-Mosciski
  Georgettemouth
  85890     39991692463758852022-06-10 19:27:53.00
0000
0000000095706092010001POS TERM  Purchase at Swift,
 Wolf and Goldner
                                0000004824D8000000
00Swift, Wolf and Goldner
  Keeblerborough
  31923-450389313693518947832022-06-10 19:27:53.00
0000
0000000099965527010001POS TERM  Purchase at Jaskol
ski-Rolfson
                                0000005552B8000000
00Jaskolski-Rolfson
  Lake Arjuntown
  90924-295109279871086362322022-06-10 19:27:53.00
0000
0000000100915314010001POS TERM  Purchase at Gislas
on and Daughters
                                0000003562B8000000
00Gislason and Daughters
  Torphyville
  09737     98055834089965882022-06-10 19:27:53.00
0000
0000000107748365010001POS TERM  Purchase at Waelch
i and Daughters
                                0000002740{8000000
00Waelchi and Daughters
  Dickensborough
  86052-115470941427510555512022-06-10 19:27:53.00
0000
0000000108402349010001POS TERM  Purchase at Lynch-
Bode
                                0000006330{8000000
00Lynch-Bode
  New Cieloberg
  85766     93491074758692142022-06-10 19:27:53.00
0000
0000000109340521010001POS TERM  Purchase at Runte
and Sons
                                0000008405E8000000
00Runte and Sons
  Lake Chesleyfurt
  94215     73793356346611422022-06-10 19:27:53.00
0000
0000000109506921010001POS TERM  Purchase at Will,
Frami and Lynch
                                0000007695E8000000
00Will, Frami and Lynch
  South Cadefort
  47040-355068326760476980872022-06-10 19:27:53.00
0000
0000000111054243010001POS TERM  Purchase at Pollic
h and Sons
                                0000009484D8000000
00Pollich and Sons
  West Burdetteburgh
  51061-771067230004632077642022-06-10 19:27:53.00
0000
0000000115716061010001POS TERM  Purchase at Bednar
, Marvin and Kozey
                                0000004012B8000000
00Bednar, Marvin and Kozey
  Port Marisolshire
  89976-086729401393623004492022-06-10 19:27:53.00
0000
0000000130111733010001POS TERM  Purchase at Rogahn
 Group
                                0000007773C8000000
00Rogahn Group
  Keltonton
  18842     06835861981715162022-06-10 19:27:53.00
0000
0000000132831571030001OPERATOR  Return item at Boe
hm-Sanford
                                0000002153L8000000
00Boehm-Sanford
  Winifredville
  93238-716910140865652243502022-06-10 19:27:53.00
0000
0000000137879630010001POS TERM  Purchase at Wiza-L
angworth
                                0000000466F8000000
00Wiza-Langworth
  South Jayson
  83135     56711844785058442022-06-10 19:27:53.00
0000
0000000139910093010001POS TERM  Purchase at Harris
, Johnston and Harris
                                0000005706F8000000
00Harris, Johnston and Harris
  New Aurelia
  81068     72515081491888832022-06-10 19:27:53.00
0000
0000000142315472010001POS TERM  Purchase at Kutch-
Farrell
                                0000008436F8000000
00Kutch-Farrell
  Letatown
  39869-953728719682528124902022-06-10 19:27:53.00
0000
0000000143386237010001POS TERM  Purchase at Blanda
, Nienow and Hilpert
                                0000005598H8000000
00Blanda, Nienow and Hilpert
  Leuschkestad
  24074-551382625936024730762022-06-10 19:27:53.00
0000
0000000148803688010001POS TERM  Purchase at Crist
Inc
                                0000002034D8000000
00Crist Inc
  Spencerchester
  18577     65092303625538162022-06-10 19:27:53.00
0000
0000000152467982010001POS TERM  Purchase at Kreige
r and Sons
                                0000001683C8000000
00Kreiger and Sons
  North Lue
  30616-517627453037200020902022-06-10 19:27:53.00
0000
0000000160469204010001POS TERM  Purchase at Greenf
elder-Larson
                                0000008644D8000000
00Greenfelder-Larson
  New Mertie
  06860     80405804103486802022-06-10 19:27:53.00
0000
0000000166444519010001POS TERM  Purchase at Wyman,
 Feest and Moen
                                0000001832B8000000
00Wyman, Feest and Moen
  Haleyborough
  83262-306890562979316640112022-06-10 19:27:53.00
0000
0000000169879332010001POS TERM  Purchase at Buckri
dge, Fisher and Schroeder
                                0000002560{8000000
00Buckridge, Fisher and Schroeder
  Port Kiraport
  29568     67230004632077642022-06-10 19:27:53.00
0000
0000000173069364010001POS TERM  Purchase at Runte-
Schmidt
                                0000009853C8000000
00Runte-Schmidt
  Krajcikshire
  03491-571685178669582060082022-06-10 19:27:53.00
0000
0000000174748684010001POS TERM  Purchase at McLaug
hlin-Reichel
                                0000000199I8000000
00McLaughlin-Reichel
  Rippinville
  32264-695267270551906160142022-06-10 19:27:53.00
0000
0000000183226769010001POS TERM  Purchase at Conroy
 and Daughters
                                0000009075E8000000
00Conroy and Daughters
  Greenholtborough
  24059-870480405804103486802022-06-10 19:27:53.00
0000
0000000184933166010001POS TERM  Purchase at Walker
 LLC
                                0000009897G8000000
00Walker LLC
  East Tavares
  25508     72515081491888832022-06-10 19:27:53.00
0000
0000000187573156010001POS TERM  Purchase at Cruick
shank and Daughters
                                0000005797G8000000
00Cruickshank and Daughters
  Bobbieberg
  45382     06835861981715162022-06-10 19:27:53.00
0000
0000000189414937030001OPERATOR  Return item at Tre
utel-Douglas
                                0000003584M8000000
00Treutel-Douglas
  Port Mittiestad
  12880-018563492503316485092022-06-10 19:27:53.00
0000
0000000191360674010001POS TERM  Purchase at Wyman,
 Breitenberg and Gusikowski
                                0000008483C8000000
00Wyman, Breitenberg and Gusikowski
  Rosettaberg
  51594-314727453037200020902022-06-10 19:27:53.00
0000
0000000192039153030001OPERATOR  Return item at Smi
th-Upton
                                0000002430}8000000
00Smith-Upton
  Vandervortburgh
  15012-100770582672618377522022-06-10 19:27:53.00
0000
0000000194189303010001POS TERM  Purchase at Dickin
son and Sons
                                0000000593C8000000
00Dickinson and Sons
  Port Hunter
  93555-884367270551906160142022-06-10 19:27:53.00
0000
0000000196728331030001OPERATOR  Return item at Han
e and Sons
                                0000007447P8000000
00Hane and Sons
  Erdmanberg
  80151     74276848634232092022-06-10 19:27:53.00
0000
0000000198494663010001POS TERM  Purchase at Dietri
ch-Ledner
                                0000003857G8000000
00Dietrich-Ledner
  Lilastad
  79844-497627453037200020902022-06-10 19:27:53.00
0000
0000000201032783010001POS TERM  Purchase at Heiden
reich-Feil
                                0000003264D8000000
00Heidenreich-Feil
  North Christybury
  32759     40115008917773672022-06-10 19:27:53.00
0000
0000000202217428010001POS TERM  Purchase at Simoni
s and Sons
                                0000002993C8000000
00Simonis and Sons
  Joanieview
  81755-548943852714766278192022-06-10 19:27:53.00
0000
0000000202886897010001POS TERM  Purchase at Ryan-H
omenick
                                0000001758H8000000
00Ryan-Homenick
  North Franciscaside
  14400     28719682528124902022-06-10 19:27:53.00
0000
0000000203305494010001POS TERM  Purchase at Kunze,
 Koss and Erdman
                                0000004792B8000000
00Kunze, Koss and Erdman
  West Lempi
  60316-462057873512288793392022-06-10 19:27:53.00
0000
0000000204143988010001POS TERM  Purchase at Buckri
dge-Stiedemann
                                0000000763C8000000
00Buckridge-Stiedemann
  Kuvalishaven
  15327     37662819841551542022-06-10 19:27:53.00
0000
0000000211219588010001POS TERM  Purchase at Cummin
gs, Nitzsche and Bosco
                                0000005530{8000000
00Cummings, Nitzsche and Bosco
  Cordeliamouth
  55811     67230004632077642022-06-10 19:27:53.00
0000
0000000218186931030001OPERATOR  Return item at Rei
chert and Daughters
                                0000008351J8000000
00Reichert and Daughters
  Amaliafort
  31060-917889313693518947832022-06-10 19:27:53.00
0000
0000000220001505010001POS TERM  Purchase at Schmel
er Group
                                0000009297G8000000
00Schmeler Group
  New Kennediburgh
  39202-238065092303625538162022-06-10 19:27:53.00
0000
0000000220745261010001POS TERM  Purchase at Swania
wski, Torphy and Bruen
                                0000004956F8000000
00Swaniawski, Torphy and Bruen
  East Devenborough
  70124     70266376150322772022-06-10 19:27:53.00
0000
0000000223138231010001POS TERM  Purchase at Prohas
ka, Grant and Hirthe
                                0000008513C8000000
00Prohaska, Grant and Hirthe
  Kennyview
  79664     95017337214298932022-06-10 19:27:53.00
0000
0000000224060323010001POS TERM  Purchase at Kunze
and Sons
                                0000003437G8000000
00Kunze and Sons
  Port Genoveva
  96001     93491074758692142022-06-10 19:27:53.00
0000
0000000226849749030001OPERATOR  Return item at Smi
th, Cummings and Medhurst
                                0000004289R8000000
00Smith, Cummings and Medhurst
  South Adriannaland
  54229-745960096191506745262022-06-10 19:27:53.00
0000
0000000232640164010001POS TERM  Purchase at Blick
LLC
                                0000001609I8000000
00Blick LLC
  East Ali
  23808     74276848634232092022-06-10 19:27:53.00
0000
0000000238329981030001OPERATOR  Return item at Eff
ertz, Ortiz and Gusikowski
                                0000009303L8000000
00Effertz, Ortiz and Gusikowski
  Harrisonfurt
  89418-499965092303625538162022-06-10 19:27:53.00
0000
0000000241121967030001OPERATOR  Return item at Kul
as and Daughters
                                0000004455N8000000
00Kulas and Daughters
  Billybury
  68626-499668326760476980872022-06-10 19:27:53.00
0000
0000000246307558010001POS TERM  Purchase at Jacobi
 and Sons
                                0000008167G8000000
00Jacobi and Sons
  Lake Hoseaside
  45822     74438709888975302022-06-10 19:27:53.00
0000
0000000246312084010001POS TERM  Purchase at Weiman
n-Graham
                                0000008487G8000000
00Weimann-Graham
  Thielburgh
  41063-541229401393623004492022-06-10 19:27:53.00
0000
0000000246549911010001POS TERM  Purchase at Kulas,
 Reichert and O'Conner
                                0000003395E8000000
00Kulas, Reichert and O'Conner
  Travishaven
  59094-428357873512288793392022-06-10 19:27:53.00
0000
0000000248557079010001POS TERM  Purchase at Strosi
n-Fadel
                                0000009050{8000000
00Strosin-Fadel
  Krajcikmouth
  25843     59751175166160772022-06-10 19:27:53.00
0000
0000000250062442010001POS TERM  Purchase at Willms
, Abshire and Daugherty
                                0000003469I8000000
00Willms, Abshire and Daugherty
  Shieldston
  97909-123360096191506745262022-06-10 19:27:53.00
0000
0000000252891459010001POS TERM  Purchase at Nitzsc
he, Feil and Bergstrom
                                0000009449I8000000
00Nitzsche, Feil and Bergstrom
  Carriebury
  40432-259467230004632077642022-06-10 19:27:53.00
0000
0000000253579636010001POS TERM  Purchase at D'Amor
e-Batz
                                0000002575E8000000
00D'Amore-Batz
  Collierview
  97716     74438709888975302022-06-10 19:27:53.00
0000
0000000253685514010001POS TERM  Purchase at Von-Sc
hmeler
                                0000004963C8000000
00Von-Schmeler
  Lake Maximillian
  85711     45347841027139512022-06-10 19:27:53.00
0000
0000000263663553010001POS TERM  Purchase at Wehner
, Turcotte and Nikolaus
                                0000005261A8000000
00Wehner, Turcotte and Nikolaus
  Fritschfort
  75845-068865035351817959922022-06-10 19:27:53.00
0000
0000000263926805010001POS TERM  Purchase at Batz-G
aylord
                                0000002103C8000000
00Batz-Gaylord
  Beahanhaven
  00022     09824962136297952022-06-10 19:27:53.00
0000
0000000265935610010001POS TERM  Purchase at Morar-
Cartwright
                                0000004619I8000000
00Morar-Cartwright
  Lake Sanfordmouth
  93080-110774438709888975302022-06-10 19:27:53.00
0000
0000000272698228010001POS TERM  Purchase at Schult
z-Morissette
                                0000004575E8000000
00Schultz-Morissette
  East Jakaylashire
  84498-860932607636123375602022-06-10 19:27:53.00
0000
0000000273137276010001POS TERM  Purchase at Lowe-B
lick
                                0000007642B8000000
00Lowe-Blick
  Boyerchester
  15468-892465035351817959922022-06-10 19:27:53.00
0000
0000000274427056030001OPERATOR  Return item at Gib
son-Maggio
                                0000007630}8000000
00Gibson-Maggio
  Port Genevieveberg
  92794-645709238771932473302022-06-10 19:27:53.00
0000
0000000274596018010001POS TERM  Purchase at Renner
 LLC
                                0000000400{8000000
00Renner LLC
  Sengerport
  73531     54070998504798662022-06-10 19:27:53.00
0000
0000000277916619010001POS TERM  Purchase at Champl
in and Sons
                                0000009968H8000000
00Champlin and Sons
  North Dale
  85808-463870941427510555512022-06-10 19:27:53.00
0000
0000000283702177010001POS TERM  Purchase at Bradtk
e-Considine
                                0000000899I8000000
00Bradtke-Considine
  Geovannyville
  39499-216959751175166160772022-06-10 19:27:53.00
0000
0000000292939458010001POS TERM  Purchase at O'Hara
, Ledner and Runte
                                0000000495E8000000
00O'Hara, Ledner and Runte
  Port Fleta
  42362-403882625936024730762022-06-10 19:27:53.00
0000
0000000298764221010001POS TERM  Purchase at Zbonca
k, Kohler and Ziemann
                                0000007061A8000000
00Zboncak, Kohler and Ziemann
  Gilesmouth
  93998-894674438709888975302022-06-10 19:27:53.00
0000
0000000298806396010001POS TERM  Purchase at Powlow
ski-Greenholt
                                0000009362B8000000
00Powlowski-Greenholt
  Naderfort
  19262-470670582672618377522022-06-10 19:27:53.00
0000
0000000307523903030001OPERATOR  Return item at Ham
ill, Sawayn and O'Conner
                                0000005854M8000000
00Hamill, Sawayn and O'Conner
  Vonview
  83262     57873512288793392022-06-10 19:27:53.00
0000
0000000312054308010001POS TERM  Purchase at Bogan
LLC
                                0000007170{8000000
00Bogan LLC
  Josiahhaven
  59167     73793356346611422022-06-10 19:27:53.00
0000
0000000312439873010001POS TERM  Purchase at Rowe a
nd Daughters
                                0000007453C8000000
00Rowe and Daughters
  New Adriannamouth
  89172-748674438709888975302022-06-10 19:27:53.00
0000
0000000312675172010001POS TERM  Purchase at Hermis
ton Inc
                                0000007287G8000000
00Hermiston Inc
  Port Bennyburgh
  34656     89313693518947832022-06-10 19:27:53.00
0000
0000000313527007010001POS TERM  Purchase at Ebert-
Grimes
                                0000009482B8000000
00Ebert-Grimes
  New Kelleyton
  51492-327281125458342397352022-06-10 19:27:53.00
0000
0000000325686503010001POS TERM  Purchase at Cruick
shank-Marvin
                                0000005699I8000000
00Cruickshank-Marvin
  Russelshire
  66858     09238771932473302022-06-10 19:27:53.00
0000
0000000328781772010001POS TERM  Purchase at Hayes
and Daughters
                                0000008594D8000000
00Hayes and Daughters
  Beahanville
  08781     90562979316640112022-06-10 19:27:53.00
0000
0000000329446511010001POS TERM  Purchase at Ernser
, Ward and Lehner
                                0000006675E8000000
00Ernser, Ward and Lehner
  Lake Rita
  78140-947080405804103486802022-06-10 19:27:53.00
0000
0000000329724245010001POS TERM  Purchase at Reiche
l Group
                                0000000140{8000000
00Reichel Group
  Port Romanfort
  95843     05000244537657402022-06-10 19:27:53.00
0000
0000000338128146030001OPERATOR  Return item at Ter
ry-Mertz
                                0000007429R8000000
00Terry-Mertz
  Enidview
  31259     70941427510555512022-06-10 19:27:53.00
0000
0000000341155503010001POS TERM  Purchase at Parker
-Erdman
                                0000009908H8000000
00Parker-Erdman
  New Khalid
  72240     85178669582060082022-06-10 19:27:53.00
0000
0000000341634875010001POS TERM  Purchase at Medhur
st, Bogisich and Schmeler
                                0000009978H8000000
00Medhurst, Bogisich and Schmeler
  Dickensport
  29931-931327608367971075652022-06-10 19:27:53.00
0000
0000000357518499030001OPERATOR  Return item at Wil
lms-Beier
                                0000008523L8000000
00Willms-Beier
  Nathanfurt
  70715-733372515081491888832022-06-10 19:27:53.00
0000
0000000358543876010001POS TERM  Purchase at Zulauf
 Group
                                0000005527G8000000
00Zulauf Group
  Schowalterland
  26981     59751175166160772022-06-10 19:27:53.00
0000
0000000361866674010001POS TERM  Purchase at Mayer
and Daughters
                                0000004460{8000000
00Mayer and Daughters
  North Keeley
  40519     74276848634232092022-06-10 19:27:53.00
0000
0000000366513257010001POS TERM  Purchase at Klein,
 Buckridge and Johnson
                                0000009655E8000000
00Klein, Buckridge and Johnson
  Shieldsbury
  79412-946209279871086362322022-06-10 19:27:53.00
0000
0000000373973344010001POS TERM  Purchase at Wehner
 LLC
                                0000009583C8000000
00Wehner LLC
  South Harmonmouth
  92575     56711844785058442022-06-10 19:27:53.00
0000
0000000375247552010001POS TERM  Purchase at Guann
Group
                                0000001151A8000000
00Guann Group
  Port Grant
  76360-645739991692463758852022-06-10 19:27:53.00
0000
0000000378710702030001OPERATOR  Return item at Wil
derman, Koepp and Ledner
                                0000003447P8000000
00Wilderman, Koepp and Ledner
  Wuckerthaven
  29965     73793356346611422022-06-10 19:27:53.00
0000
0000000379084859030001OPERATOR  Return item at Leb
sack-Treutel
                                0000000752K8000000
00Lebsack-Treutel
  Kennedyside
  66077-146367230004632077642022-06-10 19:27:53.00
0000
0000000380632461010001POS TERM  Purchase at Beahan
, Little and Sanford
                                0000004283C8000000
00Beahan, Little and Sanford
  East Ebonyville
  17826-099948594526128770652022-06-10 19:27:53.00
0000
0000000382018782010001POS TERM  Purchase at Hacket
t-Kautzer
                                0000008849I8000000
00Hackett-Kautzer
  East Cristopherfurt
  10894-935856568305449812162022-06-10 19:27:53.00
0000
0000000382291356010001POS TERM  Purchase at Jacobi
 and Daughters
                                0000008607G8000000
00Jacobi and Daughters
  Carterland
  70592-564056711844785058442022-06-10 19:27:53.00
0000
0000000392772234010001POS TERM  Purchase at Willia
mson LLC
                                0000003516F8000000
00Williamson LLC
  Runteville
  18400-684543852714766278192022-06-10 19:27:53.00
0000
0000000397282953030001OPERATOR  Return item at Ank
unding Group
                                0000003962K8000000
00Ankunding Group
  Adrainton
  59712-645128719682528124902022-06-10 19:27:53.00
0000
0000000399296572010001POS TERM  Purchase at McGlyn
n Inc
                                0000002547G8000000
00McGlynn Inc
  New Berenice
  76608     60096191506745262022-06-10 19:27:53.00
0000
0000000400022505010001POS TERM  Purchase at Klocko
 LLC
                                0000003854D8000000
00Klocko LLC
  Taniatown
  25662     10140865652243502022-06-10 19:27:53.00
0000
0000000400762013010001POS TERM  Purchase at Will-M
urazik
                                0000006170{8000000
00Will-Murazik
  New Estefania
  36903-335027608367971075652022-06-10 19:27:53.00
0000
0000000402032668030001OPERATOR  Return item at Tor
phy, Collins and Witting
                                0000007566O8000000
00Torphy, Collins and Witting
  Lake Augusttown
  06644     37662819841551542022-06-10 19:27:53.00
0000
0000000407178785010001POS TERM  Purchase at Cole-W
yman
                                0000009497G8000000
00Cole-Wyman
  Olenmouth
  47296     39402460161414892022-06-10 19:27:53.00
0000
0000000407637739030001OPERATOR  Return item at Pri
ce LLC
                                0000005014M8000000
00Price LLC
  New Annabell
  91216     59751175166160772022-06-10 19:27:53.00
0000
0000000412515011010001POS TERM  Purchase at Wehner
-Ebert
                                0000002147G8000000
00Wehner-Ebert
  Ednaville
  70885     59751175166160772022-06-10 19:27:53.00
0000
0000000415671623010001POS TERM  Purchase at Kshler
in, Schulist and Oberbrunner
                                0000000009I8000000
00Kshlerin, Schulist and Oberbrunner
  Dallinmouth
  19897-909715614091064916002022-06-10 19:27:53.00
0000
0000000416848414010001POS TERM  Purchase at Medhur
st-Feeney
                                0000009952B8000000
00Medhurst-Feeney
  New Terrance
  87377     68326760476980872022-06-10 19:27:53.00
0000
0000000420768809010001POS TERM  Purchase at Bartel
l-Rempel
                                0000006749I8000000
00Bartell-Rempel
  Alexanderport
  08405     70582672618377522022-06-10 19:27:53.00
0000
0000000424689871010001POS TERM  Purchase at Rempel
 and Daughters
                                0000006481A8000000
00Rempel and Daughters
  Aliyachester
  08642     57873512288793392022-06-10 19:27:53.00
0000
0000000429557611010001POS TERM  Purchase at Pagac,
 Funk and Kiehn
                                0000005456F8000000
00Pagac, Funk and Kiehn
  Krajcikshire
  32088-094009824962136297952022-06-10 19:27:53.00
0000
0000000432231260030001OPERATOR  Return item at Sch
uster-Bashirian
                                0000009627P8000000
00Schuster-Bashirian
  New Gageton
  47405-236282625936024730762022-06-10 19:27:53.00
0000
0000000433607101010001POS TERM  Purchase at VonRue
den Inc
                                0000008512B8000000
00VonRueden Inc
  Lake Gailland
  82720-305595017337214298932022-06-10 19:27:53.00
0000
0000000434343718010001POS TERM  Purchase at Vander
vort-McClure
                                0000007932B8000000
00Vandervort-McClure
  Kaydenborough
  73288-415168326760476980872022-06-10 19:27:53.00
0000
0000000435144487010001POS TERM  Purchase at Pacoch
a, Goyette and Leuschke
                                0000004088H8000000
00Pacocha, Goyette and Leuschke
  Gutkowskiport
  64919-495381125458342397352022-06-10 19:27:53.00
0000
0000000445507761010001POS TERM  Purchase at Rice,
Luettgen and Aufderhar
                                0000001293C8000000
00Rice, Luettgen and Aufderhar
  O'Reillychester
  75844     39402460161414892022-06-10 19:27:53.00
0000
0000000446945803010001POS TERM  Purchase at Yost a
nd Daughters
                                0000002412B8000000
00Yost and Daughters
  Lake Manley
  52896-044839402460161414892022-06-10 19:27:53.00
0000
0000000450622695010001POS TERM  Purchase at Schmit
t, Kohler and Skiles
                                0000000283C8000000
00Schmitt, Kohler and Skiles
  Farrellhaven
  00796     29880913530943122022-06-10 19:27:53.00
0000
0000000458331136010001POS TERM  Purchase at Howe,
Rippin and Watsica
                                0000004371A8000000
00Howe, Rippin and Watsica
  West Kianachester
  75201     29880913530943122022-06-10 19:27:53.00
0000
0000000462765346010001POS TERM  Purchase at Marqua
rdt, Ward and Brekke
                                0000005871A8000000
00Marquardt, Ward and Brekke
  Lake Nataliastad
  61706-791509824962136297952022-06-10 19:27:53.00
0000
0000000474475283010001POS TERM  Purchase at Pouros
 Inc
                                0000001746F8000000
00Pouros Inc
  East Jerald
  35802     54070998504798662022-06-10 19:27:53.00
0000
0000000475609951010001POS TERM  Purchase at Predov
ic-Deckow
                                0000009138H8000000
00Predovic-Deckow
  West Gunnar
  46493-944356568305449812162022-06-10 19:27:53.00
0000
0000000475746885010001POS TERM  Purchase at Adams-
Watsica
                                0000009674D8000000
00Adams-Watsica
  Ratkemouth
  55474-037305000244537657402022-06-10 19:27:53.00
0000
0000000482016448010001POS TERM  Purchase at Becker
 Group
                                0000003100{8000000
00Becker Group
  Sanfordhaven
  50166     27608367971075652022-06-10 19:27:53.00
0000
0000000482116790010001POS TERM  Purchase at Erdman
-Cartwright
                                0000008201A8000000
00Erdman-Cartwright
  Lake Lavonne
  06930     43852714766278192022-06-10 19:27:53.00
0000
0000000486159054010001POS TERM  Purchase at Christ
iansen-Jacobi
                                0000003198H8000000
00Christiansen-Jacobi
  West Conor
  53124     06835861981715162022-06-10 19:27:53.00
0000
0000000490043047010001POS TERM  Purchase at Yost-K
ertzmann
                                0000005848H8000000
00Yost-Kertzmann
  Lake Josh
  59545     54070998504798662022-06-10 19:27:53.00
0000
0000000496711357010001POS TERM  Purchase at Koepp-
Wiegand
                                0000001619I8000000
00Koepp-Wiegand
  Cristianstad
  23187-032927608367971075652022-06-10 19:27:53.00
0000
0000000497995808010001POS TERM  Purchase at Beier
and Daughters
                                0000006490{8000000
00Beier and Daughters
  Norbertstad
  48162-533195017337214298932022-06-10 19:27:53.00
0000
0000000498548061010001POS TERM  Purchase at Bernie
r and Daughters
                                0000002090{8000000
00Bernier and Daughters
  Lake Rosefurt
  83724-552967270551906160142022-06-10 19:27:53.00
0000
0000000498615524030001OPERATOR  Return item at Pow
lowski LLC
                                0000009070}8000000
00Powlowski LLC
  New Aprilstad
  57040-549390562979316640112022-06-10 19:27:53.00
0000
0000000498857207010001POS TERM  Purchase at Friese
n, Murphy and Beier
                                0000002934D8000000
00Friesen, Murphy and Beier
  Dallasberg
  02275     32607636123375602022-06-10 19:27:53.00
0000
0000000499424514010001POS TERM  Purchase at Schumm
-Stamm
                                0000009525E8000000
00Schumm-Stamm
  Imogeneburgh
  12605     45347841027139512022-06-10 19:27:53.00
0000
0000000500479019010001POS TERM  Purchase at Hilper
t, Purdy and Kilback
                                0000006549I8000000
00Hilpert, Purdy and Kilback
  Schummshire
  49771-261610140865652243502022-06-10 19:27:53.00
0000
0000000500885895030001OPERATOR  Return item at Kle
in-Stark
                                0000005798Q8000000
00Klein-Stark
  West Arlo
  35478     48594526128770652022-06-10 19:27:53.00
0000
0000000502617711010001POS TERM  Purchase at Klocko
 LLC
                                0000009551A8000000
00Klocko LLC
  Winonaland
  07626     48594526128770652022-06-10 19:27:53.00
0000
0000000503557384010001POS TERM  Purchase at Casper
 Group
                                0000000814D8000000
00Casper Group
  Millsborough
  57690     96802941546036972022-06-10 19:27:53.00
0000
0000000504099546010001POS TERM  Purchase at Jewess
, Sauer and Runolfsson
                                0000006551A8000000
00Jewess, Sauer and Runolfsson
  Parkermouth
  00391     09238771932473302022-06-10 19:27:53.00
0000
0000000508429766010001POS TERM  Purchase at Kassul
ke, Reynolds and Runolfsson
                                0000005341A8000000
00Kassulke, Reynolds and Runolfsson
  Seamuston
  13633-315670941427510555512022-06-10 19:27:53.00
0000
0000000519771423010001POS TERM  Purchase at Herman
, Swift and Nikolaus
                                0000006700{8000000
00Herman, Swift and Nikolaus
  Durganport
  31302     67230004632077642022-06-10 19:27:53.00
0000
0000000519935575010001POS TERM  Purchase at Gaylor
d, Kuhlman and Reichert
                                0000001649I8000000
00Gaylord, Kuhlman and Reichert
  West Reillymouth
  05765     09238771932473302022-06-10 19:27:53.00
0000
0000000522130011010001POS TERM  Purchase at D'Amor
e, Conroy and Wilkinson
                                0000006994D8000000
00D'Amore, Conroy and Wilkinson
  East Larissatown
  12025-536272515081491888832022-06-10 19:27:53.00
0000
0000000523110055010001POS TERM  Purchase at Purdy-
King
                                0000007368H8000000
00Purdy-King
  Port Maximusshire
  95835     73793356346611422022-06-10 19:27:53.00
0000
0000000528007115030001OPERATOR  Return item at Tra
ntow-Sipes
                                0000001131J8000000
00Trantow-Sipes
  Reubentown
  12694     56711844785058442022-06-10 19:27:53.00
0000
0000000532120892030001OPERATOR  Return item at Fra
mi-Hyatt
                                0000000707P8000000
00Frami-Hyatt
  Jamilside
  14372-179096802941546036972022-06-10 19:27:53.00
0000
0000000539225404030001OPERATOR  Return item at Ham
ill, Blick and Kling
                                0000003720}8000000
00Hamill, Blick and Kling
  Sporerview
  52731     80405804103486802022-06-10 19:27:53.00
0000
0000000540034453010001POS TERM  Purchase at Baumba
ch-Mohr
                                0000002024D8000000
00Baumbach-Mohr
  Kovacekhaven
  88690-144268326760476980872022-06-10 19:27:53.00
0000
0000000540260014030001OPERATOR  Return item at McC
ullough-Gottlieb
                                0000008802K8000000
00McCullough-Gottlieb
  Clarissaside
  80982-407239991692463758852022-06-10 19:27:53.00
0000
0000000544248006010001POS TERM  Purchase at Mann I
nc
                                0000006594D8000000
00Mann Inc
  Koeppton
  40246-595715614091064916002022-06-10 19:27:53.00
0000
0000000547488622010001POS TERM  Purchase at Reiche
rt, Kemmer and Funk
                                0000004036F8000000
00Reichert, Kemmer and Funk
  North Destinibury
  84879     40115008917773672022-06-10 19:27:53.00
0000
0000000549364593010001POS TERM  Purchase at Waters
, Considine and Borer
                                0000001954D8000000
00Waters, Considine and Borer
  Lake Lillianaville
  60590-496785178669582060082022-06-10 19:27:53.00
0000
0000000550089732030001OPERATOR  Return item at San
ford-Gleichner
                                0000005374M8000000
00Sanford-Gleichner
  Dorisberg
  29319     32607636123375602022-06-10 19:27:53.00
0000
0000000550860982010001POS TERM  Purchase at Bogan
LLC
                                0000008502B8000000
00Bogan LLC
  Lilyberg
  56494     63492503316485092022-06-10 19:27:53.00
0000
0000000554096178010001POS TERM  Purchase at Turner
, Dickinson and Grant
                                0000007223C8000000
00Turner, Dickinson and Grant
  Lucianofort
  91006-938165035351817959922022-06-10 19:27:53.00
0000
0000000555363230010001POS TERM  Purchase at Metz,
Blanda and Homenick
                                0000004849I8000000
00Metz, Blanda and Homenick
  North Linwood
  41398     96802941546036972022-06-10 19:27:53.00
0000
0000000561673599010001POS TERM  Purchase at Bergna
um and Sons
                                0000004305E8000000
00Bergnaum and Sons
  Leuschkeberg
  87213-540056568305449812162022-06-10 19:27:53.00
0000
0000000564257675010001POS TERM  Purchase at Jast L
LC
                                0000006231A8000000
00Jast LLC
  Lednermouth
  82698     65035351817959922022-06-10 19:27:53.00
0000
0000000569807281030001OPERATOR  Return item at Kie
hn, Russel and Schaefer
                                0000009983L8000000
00Kiehn, Russel and Schaefer
  New Loren
  41813     93491074758692142022-06-10 19:27:53.00
0000
0000000570013846010001POS TERM  Purchase at Parker
, Pfannerstill and Donnelly
                                0000003523C8000000
00Parker, Pfannerstill and Donnelly
  Mohrport
  18642-672693491074758692142022-06-10 19:27:53.00
0000
0000000570880433010001POS TERM  Purchase at Kuvali
s-Leffler
                                0000001617G8000000
00Kuvalis-Leffler
  East Tiffany
  09856-174960096191506745262022-06-10 19:27:53.00
0000
0000000573732499010001POS TERM  Purchase at Ortiz,
 Langworth and Feeney
                                0000002374D8000000
00Ortiz, Langworth and Feeney
  New Deonte
  32314     98055834089965882022-06-10 19:27:53.00
0000
0000000575834812010001POS TERM  Purchase at Ritchi
e and Sons
                                0000006898H8000000
00Ritchie and Sons
  O'Haraberg
  45500-291173793356346611422022-06-10 19:27:53.00
0000
0000000576344938010001POS TERM  Purchase at Smith
and Sons
                                0000004251A8000000
00Smith and Sons
  Lake Dallinfurt
  26352-264927453037200020902022-06-10 19:27:53.00
0000
0000000577165878010001POS TERM  Purchase at Macejk
ovic-Mohr
                                0000006212B8000000
00Macejkovic-Mohr
  Trantowberg
  59291     74276848634232092022-06-10 19:27:53.00
0000
0000000577826814030001OPERATOR  Return item at DuB
uque, Wuckert and Mraz
                                0000000478Q8000000
00DuBuque, Wuckert and Mraz
  South Lurline
  37081     05000244537657402022-06-10 19:27:53.00
0000
0000000585883106010001POS TERM  Purchase at Heathc
ote Inc
                                0000004354D8000000
00Heathcote Inc
  Marlenemouth
  72239-507160096191506745262022-06-10 19:27:53.00
0000
0000000588642606010001POS TERM  Purchase at Marks
and Daughters
                                0000005688H8000000
00Marks and Daughters
  New Berryton
  84059-047670582672618377522022-06-10 19:27:53.00
0000
0000000598262041010001POS TERM  Purchase at Terry-
Rohan
                                0000000395E8000000
00Terry-Rohan
  Rempelview
  34789-459115614091064916002022-06-10 19:27:53.00
0000
0000000600564499010001POS TERM  Purchase at Schmel
er, Crooks and Barton
                                0000007363C8000000
00Schmeler, Crooks and Barton
  Hodkiewiczville
  09147-969029880913530943122022-06-10 19:27:53.00
0000
0000000601274842010001POS TERM  Purchase at Yost,
Hoppe and Heathcote
                                0000007441A8000000
00Yost, Hoppe and Heathcote
  Heathermouth
  15216-771872515081491888832022-06-10 19:27:53.00
0000
0000000601496057010001POS TERM  Purchase at Ortiz-
Douglas
                                0000009002B8000000
00Ortiz-Douglas
  Rosaleemouth
  64903     65092303625538162022-06-10 19:27:53.00
0000
0000000603071214010001POS TERM  Purchase at Schinn
er-Feeney
                                0000001669I8000000
00Schinner-Feeney
  North Wilfred
  36776-939272515081491888832022-06-10 19:27:53.00
0000
0000000605048564010001POS TERM  Purchase at Schamb
erger, O'Reilly and Wintheiser
                                0000000959I8000000
00Schamberger, O'Reilly and Wintheiser
  West Bernadineland
  74526     89313693518947832022-06-10 19:27:53.00
0000
0000000606140907010001POS TERM  Purchase at Yost-S
chaefer
                                0000005983C8000000
00Yost-Schaefer
  Barrowsfurt
  88050     29401393623004492022-06-10 19:27:53.00
0000
0000000606716618010001POS TERM  Purchase at Barton
, Schmidt and Hodkiewicz
                                0000007156F8000000
00Barton, Schmidt and Hodkiewicz
  Sethtown
  63152     09824962136297952022-06-10 19:27:53.00
0000
0000000606830191030001OPERATOR  Return item at Bog
isich-O'Connell
                                0000000716O8000000
00Bogisich-O'Connell
  New Bennie
  00871     39402460161414892022-06-10 19:27:53.00
0000
0000000614267358030001OPERATOR  Return item at Gib
son-Abbott
                                0000001328Q8000000
00Gibson-Abbott
  New Kodyton
  82751     11421676928789312022-06-10 19:27:53.00
0000
0000000618712102010001POS TERM  Purchase at Hahn-L
ueilwitz
                                0000000211A8000000
00Hahn-Lueilwitz
  Deondreville
  55366-229881125458342397352022-06-10 19:27:53.00
0000
0000000621178666010001POS TERM  Purchase at Orn-Da
ch
                                0000006392B8000000
00Orn-Dach
  Maxineville
  39263-839215614091064916002022-06-10 19:27:53.00
0000
0000000624335286010001POS TERM  Purchase at Crona,
 Turner and Hane
                                0000005984D8000000
00Crona, Turner and Hane
  Glenton
  32966-635996802941546036972022-06-10 19:27:53.00
0000
0000000627601011030001OPERATOR  Return item at Sto
kes Inc
                                0000005382K8000000
00Stokes Inc
  Koeppfurt
  91991     74438709888975302022-06-10 19:27:53.00
0000
0000000628524597010001POS TERM  Purchase at Wiegan
d-Weimann
                                0000002692B8000000
00Wiegand-Weimann
  East Arnomouth
  21317     10140865652243502022-06-10 19:27:53.00
0000
0000000634329004010001POS TERM  Purchase at Durgan
-Nader
                                0000000891A8000000
00Durgan-Nader
  Robynmouth
  39869     54070998504798662022-06-10 19:27:53.00
0000
0000000635121182010001POS TERM  Purchase at Dougla
s and Daughters
                                0000006295E8000000
00Douglas and Daughters
  Yvettetown
  03935     68326760476980872022-06-10 19:27:53.00
0000
0000000641694180010001POS TERM  Purchase at Schumm
-Reinger
                                0000005542B8000000
00Schumm-Reinger
  Antoniatown
  52581     39991692463758852022-06-10 19:27:53.00
0000
0000000643758597010001POS TERM  Purchase at Bins I
nc
                                0000007442B8000000
00Bins Inc
  Port Georgianaside
  24098-508270582672618377522022-06-10 19:27:53.00
0000
0000000647754915010001POS TERM  Purchase at Gerlac
h-Jaskolski
                                0000007185E8000000
00Gerlach-Jaskolski
  New Kalistad
  51103-793228719682528124902022-06-10 19:27:53.00
0000
0000000652713581010001POS TERM  Purchase at Pagac-
Hackett
                                0000006335E8000000
00Pagac-Hackett
  New Hans
  35901     67270551906160142022-06-10 19:27:53.00
0000
0000000667157384010001POS TERM  Purchase at Stamm
and Sons
                                0000009527G8000000
00Stamm and Sons
  Hayleybury
  33611     56711844785058442022-06-10 19:27:53.00
0000
0000000669905307010001POS TERM  Purchase at Schnei
der and Daughters
                                0000004250{8000000
00Schneider and Daughters
  Blandafurt
  74767-710767270551906160142022-06-10 19:27:53.00
0000
0000000672061881030001OPERATOR  Return item at Rip
pin-Gibson
                                0000004350}8000000
00Rippin-Gibson
  Hansenstad
  16980-878956568305449812162022-06-10 19:27:53.00
0000
0000000672573296030001OPERATOR  Return item at Veu
m-Treutel
                                0000007106O8000000
00Veum-Treutel
  Amelybury
  60686     85178669582060082022-06-10 19:27:53.00
0000
0000000673250360010001POS TERM  Purchase at Ebert-
Gleason
                                0000001910{8000000
00Ebert-Gleason
  Altenwerthbury
  89085     74276848634232092022-06-10 19:27:53.00
0000
0000000676149118010001POS TERM  Purchase at Sauer-
Ruecker
                                0000006974D8000000
00Sauer-Ruecker
  Port Nestor
  24148-989443852714766278192022-06-10 19:27:53.00
0000
0000000685488982010001POS TERM  Purchase at Willia
mson Group
                                0000000947G8000000
00Williamson Group
  Lake Bradyport
  32996     05000244537657402022-06-10 19:27:53.00
0000
0000000686167627010001POS TERM  Purchase at Gibson
, Beahan and Reichert
                                0000000814D8000000
00Gibson, Beahan and Reichert
  Maeveland
  51385-603198055834089965882022-06-10 19:27:53.00
0000
0000000689276136010001POS TERM  Purchase at Bins G
roup
                                0000001920{8000000
00Bins Group
  North Anabellehaven
  61914-323290562979316640112022-06-10 19:27:53.00
0000
0000000700096853010001POS TERM  Purchase at Pollic
h Group
                                0000003299I8000000
00Pollich Group
  Nikolausburgh
  88031     39402460161414892022-06-10 19:27:53.00
0000
0000000703553020010001POS TERM  Purchase at Gleaso
n-Streich
                                0000000770{8000000
00Gleason-Streich
  New Huntermouth
  60103-737027608367971075652022-06-10 19:27:53.00
0000
0000000717135758030001OPERATOR  Return item at Cro
na, Veum and D'Amore
                                0000007624M8000000
00Crona, Veum and D'Amore
  South Nashland
  13804-560809824962136297952022-06-10 19:27:53.00
0000
0000000727152111010001POS TERM  Purchase at Von, K
lein and Cremin
                                0000009835E8000000
00Von, Klein and Cremin
  Evansfurt
  36814-904963492503316485092022-06-10 19:27:53.00
0000
0000000731515153030001OPERATOR  Return item at Gle
ichner, Mitchell and Schmidt
                                0000000259R8000000
00Gleichner, Mitchell and Schmidt
  North Vincent
  89467-926398055834089965882022-06-10 19:27:53.00
0000
0000000734452614010001POS TERM  Purchase at Stokes
-Mueller
                                0000003582B8000000
00Stokes-Mueller
  Ambroseland
  19819-929845347841027139512022-06-10 19:27:53.00
0000
0000000735823935010001POS TERM  Purchase at Johnst
on and Daughters
                                0000009101A8000000
00Johnston and Daughters
  Delaneymouth
  49269-266754070998504798662022-06-10 19:27:53.00
0000
0000000741999667010001POS TERM  Purchase at Corker
y, Boehm and Hudson
                                0000006434D8000000
00Corkery, Boehm and Hudson
  Walkermouth
  83831     93491074758692142022-06-10 19:27:53.00
0000
0000000742447110010001POS TERM  Purchase at Hauck
Inc
                                0000007467G8000000
00Hauck Inc
  Estellville
  11000     85178669582060082022-06-10 19:27:53.00
0000
0000000747646163030001OPERATOR  Return item at Wat
sica LLC
                                0000004999R8000000
00Watsica LLC
  Durgantown
  74690-618315614091064916002022-06-10 19:27:53.00
0000
0000000749066680010001POS TERM  Purchase at O'Reil
ly LLC
                                0000008057G8000000
00O'Reilly LLC
  Jerelport
  39298-360565092303625538162022-06-10 19:27:53.00
0000
0000000749493129010001POS TERM  Purchase at Pollic
h-Kuhn
                                0000000138H8000000
00Pollich-Kuhn
  Kelliview
  98624-679170582672618377522022-06-10 19:27:53.00
0000
0000000751145919010001POS TERM  Purchase at Rohan-
Jacobson
                                0000001400{8000000
00Rohan-Jacobson
  East Delmer
  37476     95017337214298932022-06-10 19:27:53.00
0000
0000000751696292010001POS TERM  Purchase at Smith,
 Hansen and Waelchi
                                0000006535E8000000
00Smith, Hansen and Waelchi
  Jerrodport
  37182-009074276848634232092022-06-10 19:27:53.00
0000
0000000755736377010001POS TERM  Purchase at Torp-S
tark
                                0000009064D8000000
00Torp-Stark
  North Edison
  41040-709996802941546036972022-06-10 19:27:53.00
0000
0000000760577632010001POS TERM  Purchase at Kulas-
Hayes
                                0000007359I8000000
00Kulas-Hayes
  Prohaskaview
  38756     89313693518947832022-06-10 19:27:53.00
0000
0000000762269241010001POS TERM  Purchase at Kuvali
s Group
                                0000009888H8000000
00Kuvalis Group
  Lake Cierrashire
  92525     39402460161414892022-06-10 19:27:53.00
0000
0000000767081090010001POS TERM  Purchase at Bergna
um, Effertz and Wilkinson
                                0000006711A8000000
00Bergnaum, Effertz and Wilkinson
  Lake Twila
  39210-358111421676928789312022-06-10 19:27:53.00
0000
0000000767308626010001POS TERM  Purchase at Shield
s, DuBuque and Wyman
                                0000008564D8000000
00Shields, DuBuque and Wyman
  South Christelle
  94060-305011421676928789312022-06-10 19:27:53.00
0000
0000000767314476010001POS TERM  Purchase at Renner
 Inc
                                0000002731A8000000
00Renner Inc
  Lednerberg
  11838     09279871086362322022-06-10 19:27:53.00
0000
0000000768119840010001POS TERM  Purchase at Towne,
 Hickle and Orn
                                0000000654D8000000
00Towne, Hickle and Orn
  Toybury
  15228     81125458342397352022-06-10 19:27:53.00
0000
0000000770707563010001POS TERM  Purchase at Leffle
r-Hilll
                                0000003094D8000000
00Leffler-Hilll
  Lake Samantha
  94910     90562979316640112022-06-10 19:27:53.00
0000
0000000772421231010001POS TERM  Purchase at Pfeffe
r, Rogahn and Hessel
                                0000004053C8000000
00Pfeffer, Rogahn and Hessel
  Christborough
  21176-442043852714766278192022-06-10 19:27:53.00
0000
0000000776200014010001POS TERM  Purchase at Lebsac
k and Sons
                                0000009852B8000000
00Lebsack and Sons
  Otisbury
  32545     96802941546036972022-06-10 19:27:53.00
0000
0000000778829157010001POS TERM  Purchase at Renner
, Mertz and Ondricka
                                0000002705E8000000
00Renner, Mertz and Ondricka
  South Emeliatown
  37065-208882625936024730762022-06-10 19:27:53.00
0000
0000000781205695010001POS TERM  Purchase at Beer,
Goldner and Armstrong
                                0000004896F8000000
00Beer, Goldner and Armstrong
  South Madelynnland
  21570     57873512288793392022-06-10 19:27:53.00
0000
0000000781512834010001POS TERM  Purchase at Koch-P
ouros
                                0000003190{8000000
00Koch-Pouros
  Daytonstad
  13199-246348594526128770652022-06-10 19:27:53.00
0000
0000000784621975010001POS TERM  Purchase at Kunde-
Howe
                                0000002272B8000000
00Kunde-Howe
  New Darylberg
  34409     39991692463758852022-06-10 19:27:53.00
0000
0000000793409700010001POS TERM  Purchase at Dougla
s Inc
                                0000001686F8000000
00Douglas Inc
  South Keyshawnton
  15099     70266376150322772022-06-10 19:27:53.00
0000
0000000796832699010001POS TERM  Purchase at Schroe
der, Bergnaum and Waters
                                0000008039I8000000
00Schroeder, Bergnaum and Waters
  Jaskolskimouth
  83332-835763492503316485092022-06-10 19:27:53.00
0000
0000000802663079010001POS TERM  Purchase at Zulauf
-O'Keefe
                                0000009751A8000000
00Zulauf-O'Keefe
  Rauview
  52467-235006835861981715162022-06-10 19:27:53.00
0000
0000000803014982010001POS TERM  Purchase at Effert
z-Abbott
                                0000000535E8000000
00Effertz-Abbott
  Claudiechester
  95970-268328719682528124902022-06-10 19:27:53.00
0000
0000000806255008030001OPERATOR  Return item at Wis
oky, Jacobs and Sanford
                                0000004393L8000000
00Wisoky, Jacobs and Sanford
  New Alanaview
  05488-319545347841027139512022-06-10 19:27:53.00
0000
0000000812607213030001OPERATOR  Return item at Vol
kman-Goodwin
                                0000006417P8000000
00Volkman-Goodwin
  Gulgowskifort
  59834-680127608367971075652022-06-10 19:27:53.00
0000
0000000821287727010001POS TERM  Purchase at Russel
 LLC
                                0000000349I8000000
00Russel LLC
  New Sarah
  49041     48594526128770652022-06-10 19:27:53.00
0000
0000000822135100010001POS TERM  Purchase at Larkin
, Hills and Becker
                                0000007960{8000000
00Larkin, Hills and Becker
  Coleton
  54392-107356711844785058442022-06-10 19:27:53.00
0000
0000000823157599010001POS TERM  Purchase at Miller
, Hudson and Ziemann
                                0000001111A8000000
00Miller, Hudson and Ziemann
  West Jasmin
  72736     93491074758692142022-06-10 19:27:53.00
0000
0000000824152956010001POS TERM  Purchase at Weissn
at-Sanford
                                0000005947G8000000
00Weissnat-Sanford
  Schuppeton
  25158-324209238771932473302022-06-10 19:27:53.00
0000
0000000828072981030001OPERATOR  Return item at Hay
es Inc
                                0000003622K8000000
00Hayes Inc
  Dinoville
  72795-650270266376150322772022-06-10 19:27:53.00
0000
0000000835855923030001OPERATOR  Return item at Pou
ros and Sons
                                0000000417P8000000
00Pouros and Sons
  Kerlukechester
  32347     54070998504798662022-06-10 19:27:53.00
0000
0000000838587312010001POS TERM  Purchase at Abbott
-Gerlach
                                0000002416F8000000
00Abbott-Gerlach
  McClureburgh
  95049     05000244537657402022-06-10 19:27:53.00
0000
0000000838796166030001OPERATOR  Return item at Bau
ch-Crooks
                                0000004575N8000000
00Bauch-Crooks
  Stokesberg
  30306     43852714766278192022-06-10 19:27:53.00
0000
0000000840146978010001POS TERM  Purchase at Gutkow
ski-Bayer
                                0000007022B8000000
00Gutkowski-Bayer
  Baileyville
  48332-191340115008917773672022-06-10 19:27:53.00
0000
0000000841555701010001POS TERM  Purchase at Kub, G
islason and Haraann
                                0000002815E8000000
00Kub, Gislason and Haraann
  Port Bryonfurt
  16314-373129880913530943122022-06-10 19:27:53.00
0000
0000000845039454010001POS TERM  Purchase at Borer,
 Farrell and Doyle
                                0000000456F8000000
00Borer, Farrell and Doyle
  Evelineborough
  36781     90562979316640112022-06-10 19:27:53.00
0000
0000000855260493030001OPERATOR  Return item at Cas
sin, Huel and Conroy
                                0000002709R8000000
00Cassin, Huel and Conroy
  East Kurtborough
  83037     67270551906160142022-06-10 19:27:53.00
0000
0000000858238426010001POS TERM  Purchase at Thiel
Group
                                0000000806F8000000
00Thiel Group
  New Martineberg
  27981     32607636123375602022-06-10 19:27:53.00
0000
0000000858501945010001POS TERM  Purchase at Braun,
 Schulist and Kreiger
                                0000001986F8000000
00Braun, Schulist and Kreiger
  Port Tamiamouth
  52536     82625936024730762022-06-10 19:27:53.00
0000
0000000865987685030001OPERATOR  Return item at Kov
acek-Beatty
                                0000003229R8000000
00Kovacek-Beatty
  Cecilemouth
  18917     29880913530943122022-06-10 19:27:53.00
0000
0000000869383367010001POS TERM  Purchase at Thomps
on-Streich
                                0000007688H8000000
00Thompson-Streich
  Port Estrella
  21832-375129401393623004492022-06-10 19:27:53.00
0000
0000000873232405010001POS TERM  Purchase at Bins,
Boehm and Casper
                                0000007209I8000000
00Bins, Boehm and Casper
  South Lon
  87054     45347841027139512022-06-10 19:27:53.00
0000
0000000874953803010001POS TERM  Purchase at McLaug
hlin-Blick
                                0000003994D8000000
00McLaughlin-Blick
  Wintheisermouth
  03064     10140865652243502022-06-10 19:27:53.00
0000
0000000882360848010001POS TERM  Purchase at Tromp-
Kuhlman
                                0000002983C8000000
00Tromp-Kuhlman
  Jerdeshire
  78699     09824962136297952022-06-10 19:27:53.00
0000
0000000884070277010001POS TERM  Purchase at Bayer-
O'Reilly
                                0000001943C8000000
00Bayer-O'Reilly
  Stammmouth
  54961-549998055834089965882022-06-10 19:27:53.00
0000
0000000885437581010001POS TERM  Purchase at Marqua
rdt-Deckow
                                0000008180{8000000
00Marquardt-Deckow
  Schmittport
  16465     70266376150322772022-06-10 19:27:53.00
0000
0000000887771179010001POS TERM  Purchase at Jakubo
wski and Sons
                                0000002422B8000000
00Jakubowski and Sons
  Port Tyramouth
  68202-779670266376150322772022-06-10 19:27:53.00
0000
0000000889986293010001POS TERM  Purchase at Littel
-Jacobson
                                0000009731A8000000
00Littel-Jacobson
  Lestertown
  36198     15614091064916002022-06-10 19:27:53.00
0000
0000000898285002010001POS TERM  Purchase at Gislas
on-Price
                                0000009587G8000000
00Gislason-Price
  North Maverickbury
  09515-726128719682528124902022-06-10 19:27:53.00
0000
0000000899241176010001POS TERM  Purchase at Beier,
 Larson and Schultz
                                0000004623C8000000
00Beier, Larson and Schultz
  North Gudrunville
  59436-847029880913530943122022-06-10 19:27:53.00
0000
0000000900382063010001POS TERM  Purchase at Bechte
lar Group
                                0000000860{8000000
00Bechtelar Group
  Mandybury
  49970-737009279871086362322022-06-10 19:27:53.00
0000
0000000903281896010001POS TERM  Purchase at Schmit
t, Mills and Yundt
                                0000009325E8000000
00Schmitt, Mills and Yundt
  West Marlin
  92662-116906835861981715162022-06-10 19:27:53.00
0000
0000000909001545010001POS TERM  Purchase at Crist
Group
                                0000008933C8000000
00Crist Group
  South Creola
  20922-430356568305449812162022-06-10 19:27:53.00
0000
0000000909315074010001POS TERM  Purchase at Abbott
 and Sons
                                0000007592B8000000
00Abbott and Sons
  East Cydney
  03808-746840115008917773672022-06-10 19:27:53.00
0000
0000000910081354010001POS TERM  Purchase at Gerlac
h Group
                                0000001301A8000000
00Gerlach Group
  Tannerburgh
  30389-874170266376150322772022-06-10 19:27:53.00
0000
0000000925687557030001OPERATOR  Return item at Zbo
ncak-Franecki
                                0000003729R8000000
00Zboncak-Franecki
  Aldenport
  24426-340106835861981715162022-06-10 19:27:53.00
0000
0000000926624843010001POS TERM  Purchase at Schowa
lter, Pagac and Welch
                                0000006843C8000000
00Schowalter, Pagac and Welch
  West Isacton
  46573-235540115008917773672022-06-10 19:27:53.00
0000
0000000929059536010001POS TERM  Purchase at Glover
, Block and Huel
                                0000009201A8000000
00Glover, Block and Huel
  Lake Dasiabury
  92661     85178669582060082022-06-10 19:27:53.00
0000
0000000934798061030001OPERATOR  Return item at Got
tlieb, VonRueden and Raynor
                                0000002601J8000000
00Gottlieb, VonRueden and Raynor
  East Darryl
  94703     95017337214298932022-06-10 19:27:53.00
0000
0000000934945079010001POS TERM  Purchase at Boyle,
 O'Conner and Gorczany
                                0000002224D8000000
00Boyle, O'Conner and Gorczany
  South Kirstin
  23487     65035351817959922022-06-10 19:27:53.00
0000
0000000942960329010001POS TERM  Purchase at Bartol
etti, Lehner and Johnston
                                0000007116F8000000
00Bartoletti, Lehner and Johnston
  North Virginie
  63690     29401393623004492022-06-10 19:27:53.00
0000
0000000943918566010001POS TERM  Purchase at Walker
, Mohr and Wyman
                                0000004377G8000000
00Walker, Mohr and Wyman
  Kamronville
  93454     81125458342397352022-06-10 19:27:53.00
0000
0000000946277676010001POS TERM  Purchase at Kemmer
, Wyman and Ondricka
                                0000002200{8000000
00Kemmer, Wyman and Ondricka
  Marcellechester
  28632     37662819841551542022-06-10 19:27:53.00
0000
0000000956474921010001POS TERM  Purchase at Gottli
eb, Turner and Ruecker
                                0000002233C8000000
00Gottlieb, Turner and Ruecker
  Brettland
  98831-658227453037200020902022-06-10 19:27:53.00
0000
0000000957695517010001POS TERM  Purchase at Schoen
-Marvin
                                0000005732B8000000
00Schoen-Marvin
  West Anastacio
  10111-502609279871086362322022-06-10 19:27:53.00
0000
0000000957864065010001POS TERM  Purchase at Prohas
ka-Douglas
                                0000003146F8000000
00Prohaska-Douglas
  North Leathahaven
  92680-241837662819841551542022-06-10 19:27:53.00
0000
0000000961186055010001POS TERM  Purchase at Bartel
l-Fadel
                                0000005483C8000000
00Bartell-Fadel
  Lebsackchester
  88382-653811421676928789312022-06-10 19:27:53.00
0000
0000000961714986010001POS TERM  Purchase at West a
nd Sons
                                0000006945E8000000
00West and Sons
  Lawrencefort
  06664-609039991692463758852022-06-10 19:27:53.00
0000
0000000971342087030001OPERATOR  Return item at Joh
nston Inc
                                0000008354M8000000
00Johnston Inc
  Bergstromchester
  69737     81125458342397352022-06-10 19:27:53.00
0000
0000000973907278010001POS TERM  Purchase at Klocko
-Rice
                                0000007841A8000000
00Klocko-Rice
  Shayneville
  50038-515463492503316485092022-06-10 19:27:53.00
0000
0000000974167587010001POS TERM  Purchase at Moore
and Sons
                                0000004022B8000000
00Moore and Sons
  Parkerchester
  69137     59751175166160772022-06-10 19:27:53.00
0000
0000000976770816010001POS TERM  Purchase at Corker
y-Barton
                                0000009174D8000000
00Corkery-Barton
  North Walterchester
  08815-364982625936024730762022-06-10 19:27:53.00
0000
0000000982241353010001POS TERM  Purchase at Bins,
Gorczany and Denesik
                                0000007656F8000000
00Bins, Gorczany and Denesik
  Elveraville
  52528     98055834089965882022-06-10 19:27:53.00
0000
0000000992103545010001POS TERM  Purchase at Dicken
s, Bartoletti and Ferry
                                0000006359I8000000
00Dickens, Bartoletti and Ferry
  Lesleyville
  89308-847911421676928789312022-06-10 19:27:53.00
0000
0000000996722787010001POS TERM  Purchase at Kilbac
k LLC
                                0000006032B8000000
00Kilback LLC
  Cummeratamouth
  53200-752932607636123375602022-06-10 19:27:53.00
0000
$$
//IDP      DD DATA,DLM=$$
2022-01-01 2026-12-31
$$
//
./ ADD NAME=MARBCOMP
//MATEARBC JOB (529),'MAR BATCH COMPILE',CLASS=A,MSGCLASS=X,
//             MSGLEVEL=(1,1),NOTIFY=&SYSUID
/*JOBPARM LINES=999
//PLIB    JCLLIB ORDER=(MATE1.PROCLIB)
//        SET C=MATEAR.CARDDEMO
//A0MVSWA EXEC PGM=ASMA90,PARM='OBJECT,NODECK'
//SYSLIB   DD DISP=SHR,DSN=SYS1.MACLIB
//         DD DISP=SHR,DSN=&C..MACLIB
//SYSUT1   DD UNIT=SYSDA,SPACE=(TRK,(8,12))
//SYSPRINT DD SYSOUT=*
//SYSLIN   DD DSN=&&OBJ0,DISP=(NEW,PASS),UNIT=SYSDA,
//            SPACE=(TRK,(8,12)),DCB=(RECFM=FB,LRECL=80)
//SYSIN    DD DISP=SHR,DSN=&C..ASM(MVSWAIT)
//L0MVSWA EXEC PGM=IEWL,PARM='MAP,LIST',COND=(4,LT)
//SYSPRINT DD SYSOUT=*
//SYSUT1   DD UNIT=SYSDA,SPACE=(TRK,(8,12))
//SYSLMOD  DD DISP=SHR,DSN=&C..LOADLIB
//SYSLIN   DD DSN=&&OBJ0,DISP=(OLD,DELETE)
//         DD *
  NAME MVSWAIT(R)
/*
//A1COBDA EXEC PGM=ASMA90,PARM='OBJECT,NODECK'
//SYSLIB   DD DISP=SHR,DSN=SYS1.MACLIB
//         DD DISP=SHR,DSN=&C..MACLIB
//SYSUT1   DD UNIT=SYSDA,SPACE=(TRK,(8,12))
//SYSPRINT DD SYSOUT=*
//SYSLIN   DD DSN=&&OBJ1,DISP=(NEW,PASS),UNIT=SYSDA,
//            SPACE=(TRK,(8,12)),DCB=(RECFM=FB,LRECL=80)
//SYSIN    DD DISP=SHR,DSN=&C..ASM(COBDATFT)
//L1COBDA EXEC PGM=IEWL,PARM='MAP,LIST',COND=(4,LT)
//SYSPRINT DD SYSOUT=*
//SYSUT1   DD UNIT=SYSDA,SPACE=(TRK,(8,12))
//SYSLMOD  DD DISP=SHR,DSN=&C..LOADLIB
//SYSLIN   DD DSN=&&OBJ1,DISP=(OLD,DELETE)
//         DD *
  NAME COBDATFT(R)
/*
//C00     EXEC COBOLCL,COPYLIB=&C..CPY,LOADLIB=&C..LOADLIB,
//         SRCLIB=&C..CBL,MEMBER=CBSTM03B
//COB.SYSLIN   DD SPACE=(TRK,(8,12))
//COB.SYSUT1   DD SPACE=(TRK,(8,12))
//COB.SYSUT2   DD SPACE=(TRK,(8,12))
//COB.SYSUT3   DD SPACE=(TRK,(8,12))
//COB.SYSUT4   DD SPACE=(TRK,(8,12))
//COB.SYSUT5   DD SPACE=(TRK,(8,12))
//COB.SYSUT6   DD SPACE=(TRK,(8,12))
//COB.SYSUT7   DD SPACE=(TRK,(8,12))
//COB.SYSUT8   DD SPACE=(TRK,(8,12))
//COB.SYSUT9   DD SPACE=(TRK,(8,12))
//COB.SYSUT10  DD SPACE=(TRK,(8,12))
//COB.SYSUT11  DD SPACE=(TRK,(8,12))
//COB.SYSUT12  DD SPACE=(TRK,(8,12))
//COB.SYSUT13  DD SPACE=(TRK,(8,12))
//COB.SYSUT14  DD SPACE=(TRK,(8,12))
//COB.SYSUT15  DD SPACE=(TRK,(8,12))
//COB.SYSMDECK DD SPACE=(TRK,(8,12))
//LKED.SYSUT1 DD SPACE=(TRK,(8,12))
//C01     EXEC COBOLCL,COPYLIB=&C..CPY,LOADLIB=&C..LOADLIB,
//         SRCLIB=&C..CBL,MEMBER=CBSTM03A
//COB.SYSLIN   DD SPACE=(TRK,(8,12))
//COB.SYSUT1   DD SPACE=(TRK,(8,12))
//COB.SYSUT2   DD SPACE=(TRK,(8,12))
//COB.SYSUT3   DD SPACE=(TRK,(8,12))
//COB.SYSUT4   DD SPACE=(TRK,(8,12))
//COB.SYSUT5   DD SPACE=(TRK,(8,12))
//COB.SYSUT6   DD SPACE=(TRK,(8,12))
//COB.SYSUT7   DD SPACE=(TRK,(8,12))
//COB.SYSUT8   DD SPACE=(TRK,(8,12))
//COB.SYSUT9   DD SPACE=(TRK,(8,12))
//COB.SYSUT10  DD SPACE=(TRK,(8,12))
//COB.SYSUT11  DD SPACE=(TRK,(8,12))
//COB.SYSUT12  DD SPACE=(TRK,(8,12))
//COB.SYSUT13  DD SPACE=(TRK,(8,12))
//COB.SYSUT14  DD SPACE=(TRK,(8,12))
//COB.SYSUT15  DD SPACE=(TRK,(8,12))
//COB.SYSMDECK DD SPACE=(TRK,(8,12))
//LKED.SYSUT1 DD SPACE=(TRK,(8,12))
//C02     EXEC COBOLCL,COPYLIB=&C..CPY,LOADLIB=&C..LOADLIB,
//         SRCLIB=&C..CBL,MEMBER=CBACT01C
//COB.SYSLIN   DD SPACE=(TRK,(8,12))
//COB.SYSUT1   DD SPACE=(TRK,(8,12))
//COB.SYSUT2   DD SPACE=(TRK,(8,12))
//COB.SYSUT3   DD SPACE=(TRK,(8,12))
//COB.SYSUT4   DD SPACE=(TRK,(8,12))
//COB.SYSUT5   DD SPACE=(TRK,(8,12))
//COB.SYSUT6   DD SPACE=(TRK,(8,12))
//COB.SYSUT7   DD SPACE=(TRK,(8,12))
//COB.SYSUT8   DD SPACE=(TRK,(8,12))
//COB.SYSUT9   DD SPACE=(TRK,(8,12))
//COB.SYSUT10  DD SPACE=(TRK,(8,12))
//COB.SYSUT11  DD SPACE=(TRK,(8,12))
//COB.SYSUT12  DD SPACE=(TRK,(8,12))
//COB.SYSUT13  DD SPACE=(TRK,(8,12))
//COB.SYSUT14  DD SPACE=(TRK,(8,12))
//COB.SYSUT15  DD SPACE=(TRK,(8,12))
//COB.SYSMDECK DD SPACE=(TRK,(8,12))
//LKED.SYSUT1 DD SPACE=(TRK,(8,12))
//C03     EXEC COBOLCL,COPYLIB=&C..CPY,LOADLIB=&C..LOADLIB,
//         SRCLIB=&C..CBL,MEMBER=CBACT02C
//COB.SYSLIN   DD SPACE=(TRK,(8,12))
//COB.SYSUT1   DD SPACE=(TRK,(8,12))
//COB.SYSUT2   DD SPACE=(TRK,(8,12))
//COB.SYSUT3   DD SPACE=(TRK,(8,12))
//COB.SYSUT4   DD SPACE=(TRK,(8,12))
//COB.SYSUT5   DD SPACE=(TRK,(8,12))
//COB.SYSUT6   DD SPACE=(TRK,(8,12))
//COB.SYSUT7   DD SPACE=(TRK,(8,12))
//COB.SYSUT8   DD SPACE=(TRK,(8,12))
//COB.SYSUT9   DD SPACE=(TRK,(8,12))
//COB.SYSUT10  DD SPACE=(TRK,(8,12))
//COB.SYSUT11  DD SPACE=(TRK,(8,12))
//COB.SYSUT12  DD SPACE=(TRK,(8,12))
//COB.SYSUT13  DD SPACE=(TRK,(8,12))
//COB.SYSUT14  DD SPACE=(TRK,(8,12))
//COB.SYSUT15  DD SPACE=(TRK,(8,12))
//COB.SYSMDECK DD SPACE=(TRK,(8,12))
//LKED.SYSUT1 DD SPACE=(TRK,(8,12))
//C04     EXEC COBOLCL,COPYLIB=&C..CPY,LOADLIB=&C..LOADLIB,
//         SRCLIB=&C..CBL,MEMBER=CBACT03C
//COB.SYSLIN   DD SPACE=(TRK,(8,12))
//COB.SYSUT1   DD SPACE=(TRK,(8,12))
//COB.SYSUT2   DD SPACE=(TRK,(8,12))
//COB.SYSUT3   DD SPACE=(TRK,(8,12))
//COB.SYSUT4   DD SPACE=(TRK,(8,12))
//COB.SYSUT5   DD SPACE=(TRK,(8,12))
//COB.SYSUT6   DD SPACE=(TRK,(8,12))
//COB.SYSUT7   DD SPACE=(TRK,(8,12))
//COB.SYSUT8   DD SPACE=(TRK,(8,12))
//COB.SYSUT9   DD SPACE=(TRK,(8,12))
//COB.SYSUT10  DD SPACE=(TRK,(8,12))
//COB.SYSUT11  DD SPACE=(TRK,(8,12))
//COB.SYSUT12  DD SPACE=(TRK,(8,12))
//COB.SYSUT13  DD SPACE=(TRK,(8,12))
//COB.SYSUT14  DD SPACE=(TRK,(8,12))
//COB.SYSUT15  DD SPACE=(TRK,(8,12))
//COB.SYSMDECK DD SPACE=(TRK,(8,12))
//LKED.SYSUT1 DD SPACE=(TRK,(8,12))
//C05     EXEC COBOLCL,COPYLIB=&C..CPY,LOADLIB=&C..LOADLIB,
//         SRCLIB=&C..CBL,MEMBER=CBACT04C
//COB.SYSLIN   DD SPACE=(TRK,(8,12))
//COB.SYSUT1   DD SPACE=(TRK,(8,12))
//COB.SYSUT2   DD SPACE=(TRK,(8,12))
//COB.SYSUT3   DD SPACE=(TRK,(8,12))
//COB.SYSUT4   DD SPACE=(TRK,(8,12))
//COB.SYSUT5   DD SPACE=(TRK,(8,12))
//COB.SYSUT6   DD SPACE=(TRK,(8,12))
//COB.SYSUT7   DD SPACE=(TRK,(8,12))
//COB.SYSUT8   DD SPACE=(TRK,(8,12))
//COB.SYSUT9   DD SPACE=(TRK,(8,12))
//COB.SYSUT10  DD SPACE=(TRK,(8,12))
//COB.SYSUT11  DD SPACE=(TRK,(8,12))
//COB.SYSUT12  DD SPACE=(TRK,(8,12))
//COB.SYSUT13  DD SPACE=(TRK,(8,12))
//COB.SYSUT14  DD SPACE=(TRK,(8,12))
//COB.SYSUT15  DD SPACE=(TRK,(8,12))
//COB.SYSMDECK DD SPACE=(TRK,(8,12))
//LKED.SYSUT1 DD SPACE=(TRK,(8,12))
//C06     EXEC COBOLCL,COPYLIB=&C..CPY,LOADLIB=&C..LOADLIB,
//         SRCLIB=&C..CBL,MEMBER=CBCUS01C
//COB.SYSLIN   DD SPACE=(TRK,(8,12))
//COB.SYSUT1   DD SPACE=(TRK,(8,12))
//COB.SYSUT2   DD SPACE=(TRK,(8,12))
//COB.SYSUT3   DD SPACE=(TRK,(8,12))
//COB.SYSUT4   DD SPACE=(TRK,(8,12))
//COB.SYSUT5   DD SPACE=(TRK,(8,12))
//COB.SYSUT6   DD SPACE=(TRK,(8,12))
//COB.SYSUT7   DD SPACE=(TRK,(8,12))
//COB.SYSUT8   DD SPACE=(TRK,(8,12))
//COB.SYSUT9   DD SPACE=(TRK,(8,12))
//COB.SYSUT10  DD SPACE=(TRK,(8,12))
//COB.SYSUT11  DD SPACE=(TRK,(8,12))
//COB.SYSUT12  DD SPACE=(TRK,(8,12))
//COB.SYSUT13  DD SPACE=(TRK,(8,12))
//COB.SYSUT14  DD SPACE=(TRK,(8,12))
//COB.SYSUT15  DD SPACE=(TRK,(8,12))
//COB.SYSMDECK DD SPACE=(TRK,(8,12))
//LKED.SYSUT1 DD SPACE=(TRK,(8,12))
//C07     EXEC COBOLCL,COPYLIB=&C..CPY,LOADLIB=&C..LOADLIB,
//         SRCLIB=&C..CBL,MEMBER=CBTRN01C
//COB.SYSLIN   DD SPACE=(TRK,(8,12))
//COB.SYSUT1   DD SPACE=(TRK,(8,12))
//COB.SYSUT2   DD SPACE=(TRK,(8,12))
//COB.SYSUT3   DD SPACE=(TRK,(8,12))
//COB.SYSUT4   DD SPACE=(TRK,(8,12))
//COB.SYSUT5   DD SPACE=(TRK,(8,12))
//COB.SYSUT6   DD SPACE=(TRK,(8,12))
//COB.SYSUT7   DD SPACE=(TRK,(8,12))
//COB.SYSUT8   DD SPACE=(TRK,(8,12))
//COB.SYSUT9   DD SPACE=(TRK,(8,12))
//COB.SYSUT10  DD SPACE=(TRK,(8,12))
//COB.SYSUT11  DD SPACE=(TRK,(8,12))
//COB.SYSUT12  DD SPACE=(TRK,(8,12))
//COB.SYSUT13  DD SPACE=(TRK,(8,12))
//COB.SYSUT14  DD SPACE=(TRK,(8,12))
//COB.SYSUT15  DD SPACE=(TRK,(8,12))
//COB.SYSMDECK DD SPACE=(TRK,(8,12))
//LKED.SYSUT1 DD SPACE=(TRK,(8,12))
//C08     EXEC COBOLCL,COPYLIB=&C..CPY,LOADLIB=&C..LOADLIB,
//         SRCLIB=&C..CBL,MEMBER=CBTRN02C
//COB.SYSLIN   DD SPACE=(TRK,(8,12))
//COB.SYSUT1   DD SPACE=(TRK,(8,12))
//COB.SYSUT2   DD SPACE=(TRK,(8,12))
//COB.SYSUT3   DD SPACE=(TRK,(8,12))
//COB.SYSUT4   DD SPACE=(TRK,(8,12))
//COB.SYSUT5   DD SPACE=(TRK,(8,12))
//COB.SYSUT6   DD SPACE=(TRK,(8,12))
//COB.SYSUT7   DD SPACE=(TRK,(8,12))
//COB.SYSUT8   DD SPACE=(TRK,(8,12))
//COB.SYSUT9   DD SPACE=(TRK,(8,12))
//COB.SYSUT10  DD SPACE=(TRK,(8,12))
//COB.SYSUT11  DD SPACE=(TRK,(8,12))
//COB.SYSUT12  DD SPACE=(TRK,(8,12))
//COB.SYSUT13  DD SPACE=(TRK,(8,12))
//COB.SYSUT14  DD SPACE=(TRK,(8,12))
//COB.SYSUT15  DD SPACE=(TRK,(8,12))
//COB.SYSMDECK DD SPACE=(TRK,(8,12))
//LKED.SYSUT1 DD SPACE=(TRK,(8,12))
//C09     EXEC COBOLCL,COPYLIB=&C..CPY,LOADLIB=&C..LOADLIB,
//         SRCLIB=&C..CBL,MEMBER=CBTRN03C
//COB.SYSLIN   DD SPACE=(TRK,(8,12))
//COB.SYSUT1   DD SPACE=(TRK,(8,12))
//COB.SYSUT2   DD SPACE=(TRK,(8,12))
//COB.SYSUT3   DD SPACE=(TRK,(8,12))
//COB.SYSUT4   DD SPACE=(TRK,(8,12))
//COB.SYSUT5   DD SPACE=(TRK,(8,12))
//COB.SYSUT6   DD SPACE=(TRK,(8,12))
//COB.SYSUT7   DD SPACE=(TRK,(8,12))
//COB.SYSUT8   DD SPACE=(TRK,(8,12))
//COB.SYSUT9   DD SPACE=(TRK,(8,12))
//COB.SYSUT10  DD SPACE=(TRK,(8,12))
//COB.SYSUT11  DD SPACE=(TRK,(8,12))
//COB.SYSUT12  DD SPACE=(TRK,(8,12))
//COB.SYSUT13  DD SPACE=(TRK,(8,12))
//COB.SYSUT14  DD SPACE=(TRK,(8,12))
//COB.SYSUT15  DD SPACE=(TRK,(8,12))
//COB.SYSMDECK DD SPACE=(TRK,(8,12))
//LKED.SYSUT1 DD SPACE=(TRK,(8,12))
//C10     EXEC COBOLCL,COPYLIB=&C..CPY,LOADLIB=&C..LOADLIB,
//         SRCLIB=&C..CBL,MEMBER=CBEXPORT
//COB.SYSLIN   DD SPACE=(TRK,(8,12))
//COB.SYSUT1   DD SPACE=(TRK,(8,12))
//COB.SYSUT2   DD SPACE=(TRK,(8,12))
//COB.SYSUT3   DD SPACE=(TRK,(8,12))
//COB.SYSUT4   DD SPACE=(TRK,(8,12))
//COB.SYSUT5   DD SPACE=(TRK,(8,12))
//COB.SYSUT6   DD SPACE=(TRK,(8,12))
//COB.SYSUT7   DD SPACE=(TRK,(8,12))
//COB.SYSUT8   DD SPACE=(TRK,(8,12))
//COB.SYSUT9   DD SPACE=(TRK,(8,12))
//COB.SYSUT10  DD SPACE=(TRK,(8,12))
//COB.SYSUT11  DD SPACE=(TRK,(8,12))
//COB.SYSUT12  DD SPACE=(TRK,(8,12))
//COB.SYSUT13  DD SPACE=(TRK,(8,12))
//COB.SYSUT14  DD SPACE=(TRK,(8,12))
//COB.SYSUT15  DD SPACE=(TRK,(8,12))
//COB.SYSMDECK DD SPACE=(TRK,(8,12))
//LKED.SYSUT1 DD SPACE=(TRK,(8,12))
//C11     EXEC COBOLCL,COPYLIB=&C..CPY,LOADLIB=&C..LOADLIB,
//         SRCLIB=&C..CBL,MEMBER=CBIMPORT
//COB.SYSLIN   DD SPACE=(TRK,(8,12))
//COB.SYSUT1   DD SPACE=(TRK,(8,12))
//COB.SYSUT2   DD SPACE=(TRK,(8,12))
//COB.SYSUT3   DD SPACE=(TRK,(8,12))
//COB.SYSUT4   DD SPACE=(TRK,(8,12))
//COB.SYSUT5   DD SPACE=(TRK,(8,12))
//COB.SYSUT6   DD SPACE=(TRK,(8,12))
//COB.SYSUT7   DD SPACE=(TRK,(8,12))
//COB.SYSUT8   DD SPACE=(TRK,(8,12))
//COB.SYSUT9   DD SPACE=(TRK,(8,12))
//COB.SYSUT10  DD SPACE=(TRK,(8,12))
//COB.SYSUT11  DD SPACE=(TRK,(8,12))
//COB.SYSUT12  DD SPACE=(TRK,(8,12))
//COB.SYSUT13  DD SPACE=(TRK,(8,12))
//COB.SYSUT14  DD SPACE=(TRK,(8,12))
//COB.SYSUT15  DD SPACE=(TRK,(8,12))
//COB.SYSMDECK DD SPACE=(TRK,(8,12))
//LKED.SYSUT1 DD SPACE=(TRK,(8,12))
//C12     EXEC COBOLCL,COPYLIB=&C..CPY,LOADLIB=&C..LOADLIB,
//         SRCLIB=&C..CBL,MEMBER=COBSWAIT
//COB.SYSLIN   DD SPACE=(TRK,(8,12))
//COB.SYSUT1   DD SPACE=(TRK,(8,12))
//COB.SYSUT2   DD SPACE=(TRK,(8,12))
//COB.SYSUT3   DD SPACE=(TRK,(8,12))
//COB.SYSUT4   DD SPACE=(TRK,(8,12))
//COB.SYSUT5   DD SPACE=(TRK,(8,12))
//COB.SYSUT6   DD SPACE=(TRK,(8,12))
//COB.SYSUT7   DD SPACE=(TRK,(8,12))
//COB.SYSUT8   DD SPACE=(TRK,(8,12))
//COB.SYSUT9   DD SPACE=(TRK,(8,12))
//COB.SYSUT10  DD SPACE=(TRK,(8,12))
//COB.SYSUT11  DD SPACE=(TRK,(8,12))
//COB.SYSUT12  DD SPACE=(TRK,(8,12))
//COB.SYSUT13  DD SPACE=(TRK,(8,12))
//COB.SYSUT14  DD SPACE=(TRK,(8,12))
//COB.SYSUT15  DD SPACE=(TRK,(8,12))
//COB.SYSMDECK DD SPACE=(TRK,(8,12))
//LKED.SYSUT1 DD SPACE=(TRK,(8,12))
//
./ ENDUP
@@
//PROC     EXEC PGM=IEBUPDTE,PARM=MOD
//SYSPRINT DD SYSOUT=*
//SYSUT1   DD DISP=OLD,DSN=MATEAR.CARDDEMO.PROC
//SYSUT2   DD DISP=OLD,DSN=MATEAR.CARDDEMO.PROC
//SYSIN    DD DATA,DLM=@@
./ REPL NAME=REPROC
//REPROC PROC
//******************************************************************
//* Copyright Amazon.com, Inc. or its affiliates.
//* All Rights Reserved.
//*
//* Licensed under the Apache License, Version 2.0 (the "License").
//* You may not use this file except in compliance with the License.
//* You may obtain a copy of the License at
//*
//*    http://www.apache.org/licenses/LICENSE-2.0
//*
//* Unless required by applicable law or agreed to in writing,
//* software distributed under the License is distributed on an
//* "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND,
//* either express or implied. See the License for the specific
//* language governing permissions and limitations under the License
//******************************************************************
//* *******************************************************************
//* REPRO UTILITY TO LOAD OR UNLOAD VSAM FILE
//* *******************************************************************
//PRC001 EXEC PGM=IDCAMS
//SYSPRINT DD SYSOUT=*
//FILEIN  DD DISP=SHR,
//        DSN=NULLFILE
//FILEOUT DD DISP=SHR,
//        DSN=NULLFILE
//SYSIN   DD DISP=SHR,
//        DSN=&CNTLLIB(REPROCT)
// PEND
//*
//* Ver: CardDemo_v1.0-15-g27d6c6f-68 Date: 2022-07-19 23:27:38 CDT
//*
./ REPL NAME=TRANREPT
//REPROC PROC
//******************************************************************
//* Copyright Amazon.com, Inc. or its affiliates.
//* All Rights Reserved.
//*
//* Licensed under the Apache License, Version 2.0 (the "License").
//* You may not use this file except in compliance with the License.
//* You may obtain a copy of the License at
//*
//*    http://www.apache.org/licenses/LICENSE-2.0
//*
//* Unless required by applicable law or agreed to in writing,
//* software distributed under the License is distributed on an
//* "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND,
//* either express or implied. See the License for the specific
//* language governing permissions and limitations under the License
//******************************************************************
//* *******************************************************************
//* Unload the processed transaction file
//* *******************************************************************
//STEP01R EXEC PROC=REPROC,
// CNTLLIB=MATEAR.CARDDEMO.CTL
//*
//PRC001.FILEIN  DD DISP=SHR,
//        DSN=MATEAR.CARDDEMO.TRANSACT.VSAM.KSDS
//*
//PRC001.FILEOUT DD DISP=(NEW,CATLG,DELETE),
//        UNIT=SYSDA,
//        DCB=(LRECL=350,RECFM=FB,BLKSIZE=0),
//        SPACE=(TRK,(15,15),RLSE),
//        DSN=MATEAR.CARDDEMO.TRANSACT.BKUP(+1)
//* *******************************************************************
//* Filter the transactions for a the parm date and sort by card num
//* *******************************************************************
//STEP05R  EXEC PGM=SORT
//SORTIN   DD DISP=SHR,
//         DSN=MATEAR.CARDDEMO.TRANSACT.BKUP(+1)
//SYMNAMES DD *
TRAN-CARD-NUM,263,16,ZD
TRAN-PROC-DT,305,10,CH
PARM-START-DATE,C'2022-01-01'                                      //Date
PARM-END-DATE,C'2026-12-31'                                        //Date
//SYSIN    DD *
 SORT FIELDS=(TRAN-CARD-NUM,A)
 INCLUDE COND=(TRAN-PROC-DT,GE,PARM-START-DATE,AND,
         TRAN-PROC-DT,LE,PARM-END-DATE)
/*
//SYSOUT   DD SYSOUT=*
//SORTOUT  DD DISP=(NEW,CATLG,DELETE),
//         UNIT=SYSDA,
//         DCB=(*.SORTIN),
//         SPACE=(TRK,(15,15),RLSE),
//         DSN=MATEAR.CARDDEMO.TRANSACT.DALY(+1)
//* *******************************************************************
//* Produce a formatted report for processed transactions
//* *******************************************************************
//STEP10R EXEC PGM=CBTRN03C
//STEPLIB  DD DISP=SHR,
//         DSN=MATEAR.CARDDEMO.LOADLIB
//SYSOUT   DD SYSOUT=*
//SYSPRINT DD SYSOUT=*
//* Input files
//TRANFILE DD DISP=SHR,
//         DSN=MATEAR.CARDDEMO.TRANSACT.DALY(+1)
//CARDXREF DD DISP=SHR,
//         DSN=MATEAR.CARDDEMO.CARDXREF.VSAM.KSDS
//TRANTYPE DD DISP=SHR,
//         DSN=MATEAR.CARDDEMO.TRANTYPE.VSAM.KSDS
//TRANCATG DD DISP=SHR,
//         DSN=MATEAR.CARDDEMO.TRANCATG.VSAM.KSDS
//DATEPARM DD DISP=SHR,
//         DSN=MATEAR.CARDDEMO.DATEPARM
//* Output files
//TRANREPT DD DISP=(NEW,CATLG,DELETE),
//         UNIT=SYSDA,
//         DCB=(LRECL=133,RECFM=FB,BLKSIZE=0),
//         SPACE=(TRK,(15,15),RLSE),
//         DSN=MATEAR.CARDDEMO.TRANREPT(+1)
// PEND
//*
//* Ver: CardDemo_v1.0-15-g27d6c6f-68 Date: 2022-07-19 23:27:38 CDT
//*
./ ENDUP
@@
//
