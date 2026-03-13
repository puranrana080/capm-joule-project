sap.ui.define([
    "sap/ui/test/opaQunit",
    "./pages/JourneyRunner"
], function (opaTest, runner) {
    "use strict";

    function journey() {
        QUnit.module("First journey");

        opaTest("Start application", function (Given, When, Then) {
            Given.iStartMyApp();

            Then.onTheBusinessPartnerList.iSeeThisPage();
            Then.onTheBusinessPartnerList.onFilterBar().iCheckFilterField("Address");
            Then.onTheBusinessPartnerList.onTable().iCheckColumns(4, {"email":{"header":"Email"},"phoneNumber":{"header":"Phone Number"},"companyName":{"header":"Company Name"},"address_ID":{"header":"Address"}});

        });


        opaTest("Navigate to ObjectPage", function (Given, When, Then) {
            // Note: this test will fail if the ListReport page doesn't show any data
            
            When.onTheBusinessPartnerList.onFilterBar().iExecuteSearch();
            
            Then.onTheBusinessPartnerList.onTable().iCheckRows();

            When.onTheBusinessPartnerList.onTable().iPressRow(0);
            Then.onTheBusinessPartnerObjectPage.iSeeThisPage();

        });

        opaTest("Teardown", function (Given, When, Then) { 
            // Cleanup
            Given.iTearDownMyApp();
        });
    }

    runner.run([journey]);
});