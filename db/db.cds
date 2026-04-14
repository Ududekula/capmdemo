namespace btp.cap;
using {cuid , managed } from '@sap/cds/common' ;

entity Employee : cuid,managed{

    //Key ID : string(30);
    Name : String(30) ;
    Email_ID : String(255) ;
    Department : String(30);
    }

    entity Department :  cuid {
       Name : String (255); 
    } 