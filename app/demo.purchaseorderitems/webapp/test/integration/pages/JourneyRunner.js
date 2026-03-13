sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"demo/purchaseorderitems/test/integration/pages/PurchaseOrderItemsList",
	"demo/purchaseorderitems/test/integration/pages/PurchaseOrderItemsObjectPage"
], function (JourneyRunner, PurchaseOrderItemsList, PurchaseOrderItemsObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('demo/purchaseorderitems') + '/test/flpSandbox.html#demopurchaseorderitems-tile',
        pages: {
			onThePurchaseOrderItemsList: PurchaseOrderItemsList,
			onThePurchaseOrderItemsObjectPage: PurchaseOrderItemsObjectPage
        },
        async: true
    });

    return runner;
});

