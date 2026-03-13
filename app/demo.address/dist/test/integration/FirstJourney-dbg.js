sap.ui.define([
    "sap/ui/test/opaQunit",
    "./pages/JourneyRunner"
], function (opaTest, runner) {
    "use strict";

    function journey() {
        QUnit.module("First journey");

        opaTest("Start application", function (Given, When, Then) {
            Given.iStartMyApp();

            Then.onTheAddressList.iSeeThisPage();
            Then.onTheAddressList.onFilterBar().iCheckFilterField("Business Partner");
            Then.onTheAddressList.onTable().iCheckColumns(5, {"city":{"header":"City"},"street":{"header":"Street"},"building":{"header":"Building"},"country":{"header":"Country"},"businessPartner_ID":{"header":"Business Partner"}});

        });


        opaTest("Navigate to ObjectPage", function (Given, When, Then) {
            // Note: this test will fail if the ListReport page doesn't show any data
            
            When.onTheAddressList.onFilterBar().iExecuteSearch();
            
            Then.onTheAddressList.onTable().iCheckRows();

            When.onTheAddressList.onTable().iPressRow(0);
            Then.onTheAddressObjectPage.iSeeThisPage();

        });

        opaTest("Teardown", function (Given, When, Then) { 
            // Cleanup
            Given.iTearDownMyApp();
        });
    }

    runner.run([journey]);
});