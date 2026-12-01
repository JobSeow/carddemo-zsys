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
