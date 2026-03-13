sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"demo/purchaseorders/test/integration/pages/PurchaseOrderList",
	"demo/purchaseorders/test/integration/pages/PurchaseOrderObjectPage"
], function (JourneyRunner, PurchaseOrderList, PurchaseOrderObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('demo/purchaseorders') + '/test/flpSandbox.html#demopurchaseorders-tile',
        pages: {
			onThePurchaseOrderList: PurchaseOrderList,
			onThePurchaseOrderObjectPage: PurchaseOrderObjectPage
        },
        async: true
    });

    return runner;
});

