namespace Demo;

using { cuid } from '@sap/cds/common';

entity BusinessPartner : cuid
{
    email : String(100);
    phoneNumber : String(20);
    companyName : String(100);
    address : Association to one Address;
    employees : Association to many Employee on employees.businessPartner = $self;
}

entity Address : cuid
{
    city : String(50);
    street : String(100);
    building : String(50);
    country : String(50);
    businessPartner : Association to one BusinessPartner;
}

entity Product : cuid
{
    productID : String(50)
        @mandatory;
    category : String(50);
    description : String(500);
    price : Decimal(10,2);
    dimensions : String(100);
    Supplier : Association to one BusinessPartner;
}

annotate Product with @assert.unique :
{
    productID : [ productID ],
};

entity PurchaseOrder : cuid
{
    orderID : String(50)
        @mandatory;
    status : String(20);
    gross : Decimal(10,2);
    net : Decimal(10,2);
    tax : Decimal(10,2);
    businessPartner : Association to one BusinessPartner;
    items : Association to many PurchaseOrderItems on items.purchaseOrder = $self;
}

annotate PurchaseOrder with @assert.unique :
{
    orderID : [ orderID ],
};

entity PurchaseOrderItems : cuid
{
    itemPosition : Integer;
    amounts : Decimal(10,2);
    purchaseOrder : Association to one PurchaseOrder;
    product : Association to one Product;
}

entity Employee : cuid
{
    employeeID : String(50)
        @mandatory;
    employeeName : String(100);
    employeeSalary : Decimal(10,2);
    department : String(50);
    businessPartner : Association to one BusinessPartner;
}
