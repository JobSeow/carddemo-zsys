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
