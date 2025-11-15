using com.cap.training as db from '../db/schema';


/**
 * Serves administrators managing everything
 */
service AdminService @(path: '/admin') {

    entity Books   as projection on db.Books {
        *,
        price
    };
    entity Authors as projection on db.Authors;

}