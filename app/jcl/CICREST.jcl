//MATEARRP JOB 'Compile CICS Program',CLASS=A,MSGCLASS=H,
//             MSGLEVEL=(1,1),REGION=0M,NOTIFY=&SYSUID,TIME=1440
//*********************************************************************
//*  change CORPT00C to your program name everywhere
//*----->   C CORPT00C xyz all <--------
//*  set    HLQ      to your high level qualifier
//*********************************************************************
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
//*********************************************************************
//****  Sample CICS COBOL Compile JCL                            ******
//****  Check with your Administrator for                        ******
//****  JCL suitable to your environment                         ******
//*********************************************************************
//****  Compile CICS COBOL program                               ******
//****  After compiling the related maps                         ******
//*********************************************************************
//*  Set Parms for this compile:
//*********************************************************************
//   SET HLQ=MATEAR
//   SET MEMNAME=CORPT00C
//*********************************************************************
//*  Add proclib reference
//*********************************************************************
//CCLIBS  JCLLIB ORDER=&HLQ..CARDDEMO.PROC
//*********************************************************************
//*  compile the COBOL code:
//*********************************************************************
//CICSCMP      EXEC BUILDONL,MEM=&MEMNAME,HLQ=&HLQ
//*********************************************************************
//****  CICS commands in batch to perform NEWCOPY                ******
//*********************************************************************
//* Automatic NEWCOPY deferred until this application is installed.
//* NEWCOPY EXEC PGM=SDSF,COND=(4,LT)
//* ISFOUT DD SYSOUT=*
//* CMDOUT DD SYSOUT=*
//* ISFIN  DD *
//*  /MODIFY CICSAWSA,'CEMT SET PROG(CORPT00C) NEWCOPY'
//* /*
//MATEARMN JOB 'Compile CICS Program',CLASS=A,MSGCLASS=H,
//             MSGLEVEL=(1,1),REGION=0M,NOTIFY=&SYSUID,TIME=1440
//*********************************************************************
//*  change COMEN01C to your program name everywhere
//*----->   C COMEN01C xyz all <--------
//*  set    HLQ      to your high level qualifier
//*********************************************************************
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
//*********************************************************************
//****  Sample CICS COBOL Compile JCL                            ******
//****  Check with your Administrator for                        ******
//****  JCL suitable to your environment                         ******
//*********************************************************************
//****  Compile CICS COBOL program                               ******
//****  After compiling the related maps                         ******
//*********************************************************************
//*  Set Parms for this compile:
//*********************************************************************
//   SET HLQ=MATEAR
//   SET MEMNAME=COMEN01C
//*********************************************************************
//*  Add proclib reference
//*********************************************************************
//CCLIBS  JCLLIB ORDER=&HLQ..CARDDEMO.PROC
//*********************************************************************
//*  compile the COBOL code:
//*********************************************************************
//CICSCMP      EXEC BUILDONL,MEM=&MEMNAME,HLQ=&HLQ,
// PARM.COB=('CICS(SP)',NODYNAM,RENT,NOSEQ)
//*********************************************************************
//****  CICS commands in batch to perform NEWCOPY                ******
//*********************************************************************
//* Automatic NEWCOPY deferred until this application is installed.
//* NEWCOPY EXEC PGM=SDSF,COND=(4,LT)
//* ISFOUT DD SYSOUT=*
//* CMDOUT DD SYSOUT=*
//* ISFIN  DD *
//*  /MODIFY CICSAWSA,'CEMT SET PROG(COMEN01C) NEWCOPY'
//* /*
//MATEARU2 JOB 'Compile CICS Program',CLASS=A,MSGCLASS=H,
//             MSGLEVEL=(1,1),REGION=0M,NOTIFY=&SYSUID,TIME=1440
//*********************************************************************
//*  change COUSR02C to your program name everywhere
//*----->   C COUSR02C xyz all <--------
//*  set    HLQ      to your high level qualifier
//*********************************************************************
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
//*********************************************************************
//****  Sample CICS COBOL Compile JCL                            ******
//****  Check with your Administrator for                        ******
//****  JCL suitable to your environment                         ******
//*********************************************************************
//****  Compile CICS COBOL program                               ******
//****  After compiling the related maps                         ******
//*********************************************************************
//*  Set Parms for this compile:
//*********************************************************************
//   SET HLQ=MATEAR
//   SET MEMNAME=COUSR02C
//*********************************************************************
//*  Add proclib reference
//*********************************************************************
//CCLIBS  JCLLIB ORDER=&HLQ..CARDDEMO.PROC
//*********************************************************************
//*  compile the COBOL code:
//*********************************************************************
//CICSCMP      EXEC BUILDONL,MEM=&MEMNAME,HLQ=&HLQ
//*********************************************************************
//****  CICS commands in batch to perform NEWCOPY                ******
//*********************************************************************
//* Automatic NEWCOPY deferred until this application is installed.
//* NEWCOPY EXEC PGM=SDSF,COND=(4,LT)
//* ISFOUT DD SYSOUT=*
//* CMDOUT DD SYSOUT=*
//* ISFIN  DD *
//*  /MODIFY CICSAWSA,'CEMT SET PROG(COUSR02C) NEWCOPY'
//* /*
//MATEARU3 JOB 'Compile CICS Program',CLASS=A,MSGCLASS=H,
//             MSGLEVEL=(1,1),REGION=0M,NOTIFY=&SYSUID,TIME=1440
//*********************************************************************
//*  change COUSR03C to your program name everywhere
//*----->   C COUSR03C xyz all <--------
//*  set    HLQ      to your high level qualifier
//*********************************************************************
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
//*********************************************************************
//****  Sample CICS COBOL Compile JCL                            ******
//****  Check with your Administrator for                        ******
//****  JCL suitable to your environment                         ******
//*********************************************************************
//****  Compile CICS COBOL program                               ******
//****  After compiling the related maps                         ******
//*********************************************************************
//*  Set Parms for this compile:
//*********************************************************************
//   SET HLQ=MATEAR
//   SET MEMNAME=COUSR03C
//*********************************************************************
//*  Add proclib reference
//*********************************************************************
//CCLIBS  JCLLIB ORDER=&HLQ..CARDDEMO.PROC
//*********************************************************************
//*  compile the COBOL code:
//*********************************************************************
//CICSCMP      EXEC BUILDONL,MEM=&MEMNAME,HLQ=&HLQ
//*********************************************************************
//****  CICS commands in batch to perform NEWCOPY                ******
//*********************************************************************
//* Automatic NEWCOPY deferred until this application is installed.
//* NEWCOPY EXEC PGM=SDSF,COND=(4,LT)
//* ISFOUT DD SYSOUT=*
//* CMDOUT DD SYSOUT=*
//* ISFIN  DD *
//*  /MODIFY CICSAWSA,'CEMT SET PROG(COUSR03C) NEWCOPY'
//* /*
