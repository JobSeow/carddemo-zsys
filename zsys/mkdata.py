import sys
src="/home/claude/src/carddemo/app/data/EBCDIC/AWS.M2.CARDDEMO."
# (ddsuffix, source, lrecl, keylen, cluster)
F=[("A","ACCTDATA",300,11,"ACCTDATA"),("C","CARDDATA",150,16,"CARDDATA"),
   ("X","CARDXREF",50,16,"CARDXREF"),("U","CUSTDATA",500,9,"CUSTDATA"),
   ("T","DALYTRAN",350,16,"TRANSACT")]
P="MATEAR.CARDDEMO."
L=[]
a=L.append
a("//MATEARD JOB (529),'MAR DATA',CLASS=A,MSGCLASS=X,")
a("//             MSGLEVEL=(1,1),NOTIFY=&SYSUID")
a("/*JOBPARM LINES=999")
a("//* CARDDEMO ONLINE VSAM FILES - DELETE/DEFINE/LOAD/AIX")
a("//DEFINE  EXEC PGM=IDCAMS")
a("//SYSPRINT DD SYSOUT=*")
a("//SYSIN    DD *")
for s,n,l,k,c in F:
    d=P+c+".VSAM.KSDS"
    a(f"  DELETE {d} CLUSTER")
    a("  SET MAXCC = 0")
    a(f"  DEFINE CLUSTER (NAME({d}) -")
    a(f"         INDEXED KEYS({k} 0) RECORDSIZE({l} {l}) -")
    a("         TRACKS(8 12) SHAREOPTIONS(2 3) FREESPACE(10 15)) -")
    a(f"         DATA (NAME({d}.DATA)) -")
    a(f"         INDEX (NAME({d}.INDEX))")
a("/*")
a("//BUILD   EXEC PGM=ICETOOL")
a("//TOOLMSG  DD SYSOUT=*")
a("//DFSMSG   DD SYSOUT=*")
a("//TOOLIN   DD *")
for s,n,l,k,c in F:
    a(f"  COPY FROM(IN{s}) TO(H{s}) USING(CHOP)")
    a(f"  RESIZE FROM(H{s}) TO(R{s}) TOLEN({l})" if l!=50 else f"  COPY FROM(H{s}) TO(R{s})")
    a(f"  SORT FROM(R{s}) TO(O{s}) USING(KEY{s})")
a("/*")
a("//CHOPCNTL DD *")
a("  OUTREC BUILD=(1,50)")
a("/*")
for s,n,l,k,c in F:
    a(f"//KEY{s}CNTL DD *")
    a(f"  SORT FIELDS=(1,{k},CH,A)")
    a("/*")
for s,n,l,k,c in F:
    a(f"//H{s}      DD DSN=&&H{s},DISP=(NEW,PASS),SPACE=(TRK,(8,12)),")
    a("//            UNIT=SYSDA,DCB=(RECFM=FB,LRECL=50)")
    a(f"//R{s}      DD DSN=&&R{s},DISP=(NEW,PASS),SPACE=(TRK,(8,12)),")
    a(f"//            UNIT=SYSDA,DCB=(RECFM=FB,LRECL={l})")
    a(f"//O{s}      DD DSN={P}{c}.VSAM.KSDS,DISP=OLD")
for s,n,l,k,c in F:
    t=open(src+n+".PS",'rb').read().decode('cp037')
    assert len(t)%l==0 and len(t)%50==0
    a(f"//IN{s}     DD DATA,DLM=$$")
    for i in range(0,len(t),50):
        ch=t[i:i+50]
        assert not ch.startswith("$$")
        a(ch)
    a("$$")
a("//AIX     EXEC PGM=IDCAMS")
a("//SYSPRINT DD SYSOUT=*")
a("//SYSIN    DD *")
for c,keys,rs in [("CARDDATA","11 16",150),("CARDXREF","11 25",50)]:
    b=P+c+".VSAM"
    a(f"  DEFINE ALTERNATEINDEX (NAME({b}.AIX) -")
    a(f"         RELATE({b}.KSDS) KEYS({keys}) -")
    a(f"         NONUNIQUEKEY UPGRADE RECORDSIZE({rs} {rs}) -")
    a("         TRACKS(8 12)) -")
    a(f"         DATA (NAME({b}.AIX.DATA)) -")
    a(f"         INDEX (NAME({b}.AIX.INDEX))")
    a(f"  DEFINE PATH (NAME({b}.AIX.PATH) -")
    a(f"         PATHENTRY({b}.AIX))")
    a(f"  BLDINDEX INDATASET({b}.KSDS) -")
    a(f"         OUTDATASET({b}.AIX)")
a("/*")
a("//")
for x in L:
    assert len(x)<=(80 if x.startswith('//') else 71) or len(x)==50, x
    assert x==x  # 
open(sys.argv[1],'w',newline='').write("\r\n".join(x.ljust(80) if False else x for x in L)+"\r\n")
print(len(L))
