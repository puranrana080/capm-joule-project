sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"demo/businesspartner/test/integration/pages/BusinessPartnerList",
	"demo/businesspartner/test/integration/pages/BusinessPartnerObjectPage"
], function (JourneyRunner, BusinessPartnerList, BusinessPartnerObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('demo/businesspartner') + '/test/flpSandbox.html#demobusinesspartner-tile',
        pages: {
			onTheBusinessPartnerList: BusinessPartnerList,
			onTheBusinessPartnerObjectPage: BusinessPartnerObjectPage
        },
        async: true
    });

    return runner;
});

