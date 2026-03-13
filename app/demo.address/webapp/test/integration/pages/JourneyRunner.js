sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"demo/address/test/integration/pages/AddressList",
	"demo/address/test/integration/pages/AddressObjectPage"
], function (JourneyRunner, AddressList, AddressObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('demo/address') + '/test/flpSandbox.html#demoaddress-tile',
        pages: {
			onTheAddressList: AddressList,
			onTheAddressObjectPage: AddressObjectPage
        },
        async: true
    });

    return runner;
});

