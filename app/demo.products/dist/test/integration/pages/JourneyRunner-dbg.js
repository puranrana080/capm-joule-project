sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"demo/products/test/integration/pages/ProductList",
	"demo/products/test/integration/pages/ProductObjectPage"
], function (JourneyRunner, ProductList, ProductObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('demo/products') + '/test/flpSandbox.html#demoproducts-tile',
        pages: {
			onTheProductList: ProductList,
			onTheProductObjectPage: ProductObjectPage
        },
        async: true
    });

    return runner;
});

