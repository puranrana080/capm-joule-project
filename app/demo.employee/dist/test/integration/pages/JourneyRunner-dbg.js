sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"demo/employee/test/integration/pages/EmployeeList",
	"demo/employee/test/integration/pages/EmployeeObjectPage"
], function (JourneyRunner, EmployeeList, EmployeeObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('demo/employee') + '/test/flpSandbox.html#demoemployee-tile',
        pages: {
			onTheEmployeeList: EmployeeList,
			onTheEmployeeObjectPage: EmployeeObjectPage
        },
        async: true
    });

    return runner;
});

