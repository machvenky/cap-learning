namespace com.cap.training;

using {
    cuid,
    managed,
    Currency,
    Country,
    sap.common.CodeList
} from '@sap/cds/common';

entity Books: cuid, managed {
   // key ID          : UUID;
        title       : localized String(255) @mandatory;
        genre       : Genre  @assert.range: true;
        //publCountry : String(3);
        publCountry : Country;
        stock       : NoOfBooks default 0;
        price       : Price;
        isHardcover : Boolean;
        author      : Association to Authors @mandatory  @assert.target;
}

// for localized 
// entity Books.texts {
//   key locale : sap.common.Locale;
//   key ID     : UUID;
//       title  : String(255);
//}
// allow you to replace cryptic values with symbols in the application logic.
type Genre     : Integer enum {
    fiction     = 1;
    non_fiction = 2;
}

type NoOfBooks : Integer;

type Price {
    amount   : Decimal;
    //currency : String(3);

    currency : Currency;
}


entity Authors : cuid, managed {
   // key ID          : UUID;
        name        : String(100);
        dateOfBirth : Date;
        dateOfDeath : Date;
        epoch       : Association to Epochs @assert.target;
        books       : Association to many Books
                          on books.author = $self;
                          //<assoc>.<backlink> = $self
}
entity Epochs : CodeList {
    key ID : Integer;
}

annotate Books with {
    modifiedAt @odata.etag
}

annotate Authors with {
    modifiedAt @odata.etag
}