using { Demo as my } from '../db/schema.cds';

@path : '/service/demo'
service demoSrv
{
    entity BusinessPartner as
        projection on my.BusinessPartner;

    entity Address as
        projection on my.Address;

    entity Product as
        projection on my.Product;

    entity PurchaseOrder as
        projection on my.PurchaseOrder;

    entity PurchaseOrderItems as
        projection on my.PurchaseOrderItems;

    entity Employee as
        projection on my.Employee;
}

annotate demoSrv with @requires :
[
    'authenticated-user'
];
