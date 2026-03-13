sap.ui.define([
    "sap/ui/test/opaQunit",
    "./pages/JourneyRunner"
], function (opaTest, runner) {
    "use strict";

    function journey() {
        QUnit.module("First journey");

        opaTest("Start application", function (Given, When, Then) {
            Given.iStartMyApp();

            Then.onTheProductList.iSeeThisPage();
            Then.onTheProductList.onFilterBar().iCheckFilterField("businessPartner_ID");
            Then.onTheProductList.onTable().iCheckColumns(6, {"productID":{"header":"Product ID"},"category":{"header":"Category"},"description":{"header":"Description"},"price":{"header":"Price"},"dimensions":{"header":"Dimensions"},"businessPartner_ID":{"header":"Business Partner"}});

        });


        opaTest("Navigate to ObjectPage", function (Given, When, Then) {
            // Note: this test will fail if the ListReport page doesn't show any data
            
            When.onTheProductList.onFilterBar().iExecuteSearch();
            
            Then.onTheProductList.onTable().iCheckRows();

            When.onTheProductList.onTable().iPressRow(0);
            Then.onTheProductObjectPage.iSeeThisPage();

        });

        opaTest("Teardown", function (Given, When, Then) { 
            // Cleanup
            Given.iTearDownMyApp();
        });
    }

    runner.run([journey]);
});