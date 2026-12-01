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
