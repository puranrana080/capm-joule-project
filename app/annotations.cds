using { demoSrv } from '../srv/service.cds';

annotate demoSrv.BusinessPartner with @UI.HeaderInfo: { TypeName: 'Business Partner', TypeNamePlural: 'Business Partners' };
annotate demoSrv.BusinessPartner with {
  address @Common.ValueList: {
    CollectionPath: 'Address',
    Parameters    : [
      {
        $Type            : 'Common.ValueListParameterInOut',
        LocalDataProperty: address_ID, 
        ValueListProperty: 'ID'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'city'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'street'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'building'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'country'
      },
    ],
  }
};
annotate demoSrv.BusinessPartner with {
  email @title: 'Email';
  phoneNumber @title: 'Phone Number';
  companyName @title: 'Company Name'
};

annotate demoSrv.BusinessPartner with @UI.LineItem: [
 { $Type: 'UI.DataField', Value: email },
 { $Type: 'UI.DataField', Value: phoneNumber },
 { $Type: 'UI.DataField', Value: companyName },
    { $Type: 'UI.DataField', Label: 'Address', Value: address_ID }
];

annotate demoSrv.BusinessPartner with @UI.FieldGroup #Main: {
  $Type: 'UI.FieldGroupType', Data: [
 { $Type: 'UI.DataField', Value: email },
 { $Type: 'UI.DataField', Value: phoneNumber },
 { $Type: 'UI.DataField', Value: companyName },
    { $Type: 'UI.DataField', Label: 'Address', Value: address_ID }
  ]
};

annotate demoSrv.BusinessPartner with {
  address @Common.Label: 'Address';
  products @Common.Label: 'Products';
  purchaseOrders @Common.Label: 'Purchase Orders'
};

annotate demoSrv.BusinessPartner with @UI.Facets: [
  { $Type: 'UI.ReferenceFacet', ID: 'Main', Label: 'General Information', Target: '@UI.FieldGroup#Main' }
];

annotate demoSrv.BusinessPartner with @UI.SelectionFields: [
  address_ID
];

annotate demoSrv.Address with @UI.HeaderInfo: { TypeName: 'Address', TypeNamePlural: 'Addresses' };
annotate demoSrv.Address with {
  businessPartner @Common.ValueList: {
    CollectionPath: 'BusinessPartner',
    Parameters    : [
      {
        $Type            : 'Common.ValueListParameterInOut',
        LocalDataProperty: businessPartner_ID, 
        ValueListProperty: 'ID'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'email'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'phoneNumber'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'companyName'
      },
    ],
  }
};
annotate demoSrv.Address with {
  city @title: 'City';
  street @title: 'Street';
  building @title: 'Building';
  country @title: 'Country'
};

annotate demoSrv.Address with @UI.LineItem: [
 { $Type: 'UI.DataField', Value: city },
 { $Type: 'UI.DataField', Value: street },
 { $Type: 'UI.DataField', Value: building },
 { $Type: 'UI.DataField', Value: country },
    { $Type: 'UI.DataField', Label: 'Business Partner', Value: businessPartner_ID }
];

annotate demoSrv.Address with @UI.FieldGroup #Main: {
  $Type: 'UI.FieldGroupType', Data: [
 { $Type: 'UI.DataField', Value: city },
 { $Type: 'UI.DataField', Value: street },
 { $Type: 'UI.DataField', Value: building },
 { $Type: 'UI.DataField', Value: country },
    { $Type: 'UI.DataField', Label: 'Business Partner', Value: businessPartner_ID }
  ]
};

annotate demoSrv.Address with {
  businessPartner @Common.Label: 'Business Partner'
};

annotate demoSrv.Address with @UI.Facets: [
  { $Type: 'UI.ReferenceFacet', ID: 'Main', Label: 'General Information', Target: '@UI.FieldGroup#Main' }
];

annotate demoSrv.Address with @UI.SelectionFields: [
  businessPartner_ID
];

annotate demoSrv.Product with @UI.HeaderInfo: { TypeName: 'Product', TypeNamePlural: 'Products', Title: { Value: productID } };
annotate demoSrv.Product with {
  ID @UI.Hidden @Common.Text: { $value: productID, ![@UI.TextArrangement]: #TextOnly }
};
annotate demoSrv.Product with @UI.Identification: [{ Value: productID }];
annotate demoSrv.Product with {
  businessPartner @Common.ValueList: {
    CollectionPath: 'BusinessPartner',
    Parameters    : [
      {
        $Type            : 'Common.ValueListParameterInOut',
        LocalDataProperty: businessPartner_ID, 
        ValueListProperty: 'ID'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'email'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'phoneNumber'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'companyName'
      },
    ],
  }
};
annotate demoSrv.Product with {
  productID @title: 'Product ID';
  category @title: 'Category';
  description @title: 'Description';
  price @title: 'Price';
  dimensions @title: 'Dimensions'
};

annotate demoSrv.Product with {
  price @Measures.ISOCurrency: Currency_code
};

annotate demoSrv.Product with @UI.LineItem: [
 { $Type: 'UI.DataField', Value: productID },
 { $Type: 'UI.DataField', Value: category },
 { $Type: 'UI.DataField', Value: description },
 { $Type: 'UI.DataField', Value: price },
 { $Type: 'UI.DataField', Value: dimensions },
    { $Type: 'UI.DataField', Label: 'Business Partner', Value: businessPartner_ID }
];

annotate demoSrv.Product with @UI.FieldGroup #Main: {
  $Type: 'UI.FieldGroupType', Data: [
 { $Type: 'UI.DataField', Value: productID },
 { $Type: 'UI.DataField', Value: category },
 { $Type: 'UI.DataField', Value: description },
 { $Type: 'UI.DataField', Value: price },
 { $Type: 'UI.DataField', Value: dimensions },
    { $Type: 'UI.DataField', Label: 'Business Partner', Value: businessPartner_ID }
  ]
};

annotate demoSrv.Product with {
  businessPartner @Common.Label: 'Business Partner';
  purchaseOrderItems @Common.Label: 'Purchase Order Items'
};

annotate demoSrv.Product with @UI.Facets: [
  { $Type: 'UI.ReferenceFacet', ID: 'Main', Label: 'General Information', Target: '@UI.FieldGroup#Main' }
];

annotate demoSrv.Product with @UI.SelectionFields: [
  businessPartner_ID
];

annotate demoSrv.PurchaseOrder with @UI.HeaderInfo: { TypeName: 'Purchase Order', TypeNamePlural: 'Purchase Orders', Title: { Value: orderID } };
annotate demoSrv.PurchaseOrder with {
  ID @UI.Hidden @Common.Text: { $value: orderID, ![@UI.TextArrangement]: #TextOnly }
};
annotate demoSrv.PurchaseOrder with @UI.Identification: [{ Value: orderID }];
annotate demoSrv.PurchaseOrder with {
  businessPartner @Common.ValueList: {
    CollectionPath: 'BusinessPartner',
    Parameters    : [
      {
        $Type            : 'Common.ValueListParameterInOut',
        LocalDataProperty: businessPartner_ID, 
        ValueListProperty: 'ID'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'email'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'phoneNumber'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'companyName'
      },
    ],
  }
};
annotate demoSrv.PurchaseOrder with {
  orderID @title: 'Order ID';
  status @title: 'Status';
  gross @title: 'Gross';
  net @title: 'Net';
  tax @title: 'Tax'
};

annotate demoSrv.PurchaseOrder with {
  gross @Measures.ISOCurrency: Currency_code;
  net @Measures.ISOCurrency: Currency_code;
  tax @Measures.ISOCurrency: Currency_code
};

annotate demoSrv.PurchaseOrder with @UI.LineItem: [
 { $Type: 'UI.DataField', Value: orderID },
 { $Type: 'UI.DataField', Value: status },
 { $Type: 'UI.DataField', Value: gross },
 { $Type: 'UI.DataField', Value: net },
 { $Type: 'UI.DataField', Value: tax },
    { $Type: 'UI.DataField', Label: 'Business Partner', Value: businessPartner_ID }
];

annotate demoSrv.PurchaseOrder with @UI.FieldGroup #Main: {
  $Type: 'UI.FieldGroupType', Data: [
 { $Type: 'UI.DataField', Value: orderID },
 { $Type: 'UI.DataField', Value: status },
 { $Type: 'UI.DataField', Value: gross },
 { $Type: 'UI.DataField', Value: net },
 { $Type: 'UI.DataField', Value: tax },
    { $Type: 'UI.DataField', Label: 'Business Partner', Value: businessPartner_ID }
  ]
};

annotate demoSrv.PurchaseOrder with {
  businessPartner @Common.Label: 'Business Partner';
  purchaseOrderItems @Common.Label: 'Purchase Order Items'
};

annotate demoSrv.PurchaseOrder with @UI.Facets: [
  { $Type: 'UI.ReferenceFacet', ID: 'Main', Label: 'General Information', Target: '@UI.FieldGroup#Main' }
];

annotate demoSrv.PurchaseOrder with @UI.SelectionFields: [
  businessPartner_ID
];

annotate demoSrv.PurchaseOrderItems with @UI.HeaderInfo: { TypeName: 'Purchase Order Item', TypeNamePlural: 'Purchase Order Items' };
annotate demoSrv.PurchaseOrderItems with {
  purchaseOrder @Common.ValueList: {
    CollectionPath: 'PurchaseOrder',
    Parameters    : [
      {
        $Type            : 'Common.ValueListParameterInOut',
        LocalDataProperty: purchaseOrder_ID, 
        ValueListProperty: 'ID'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'orderID'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'status'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'gross'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'net'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'tax'
      },
    ],
  }
};
annotate demoSrv.PurchaseOrderItems with {
  product @Common.ValueList: {
    CollectionPath: 'Product',
    Parameters    : [
      {
        $Type            : 'Common.ValueListParameterInOut',
        LocalDataProperty: product_ID, 
        ValueListProperty: 'ID'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'productID'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'category'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'description'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'price'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'dimensions'
      },
    ],
  }
};
annotate demoSrv.PurchaseOrderItems with {
  itemPosition @title: 'Item Position';
  amounts @title: 'Amounts'
};

annotate demoSrv.PurchaseOrderItems with @UI.LineItem: [
 { $Type: 'UI.DataField', Value: itemPosition },
 { $Type: 'UI.DataField', Value: amounts },
    { $Type: 'UI.DataField', Label: 'Purchase Order', Value: purchaseOrder_ID },
    { $Type: 'UI.DataField', Label: 'Product', Value: product_ID }
];

annotate demoSrv.PurchaseOrderItems with @UI.FieldGroup #Main: {
  $Type: 'UI.FieldGroupType', Data: [
 { $Type: 'UI.DataField', Value: itemPosition },
 { $Type: 'UI.DataField', Value: amounts },
    { $Type: 'UI.DataField', Label: 'Purchase Order', Value: purchaseOrder_ID },
    { $Type: 'UI.DataField', Label: 'Product', Value: product_ID }
  ]
};

annotate demoSrv.PurchaseOrderItems with {
  purchaseOrder @Common.Text: { $value: purchaseOrder.orderID, ![@UI.TextArrangement]: #TextOnly };
  product @Common.Text: { $value: product.productID, ![@UI.TextArrangement]: #TextOnly }
};

annotate demoSrv.PurchaseOrderItems with {
  purchaseOrder @Common.Label: 'Purchase Order';
  product @Common.Label: 'Product'
};

annotate demoSrv.PurchaseOrderItems with @UI.Facets: [
  { $Type: 'UI.ReferenceFacet', ID: 'Main', Label: 'General Information', Target: '@UI.FieldGroup#Main' }
];

annotate demoSrv.PurchaseOrderItems with @UI.SelectionFields: [
  purchaseOrder_ID,
  product_ID
];

