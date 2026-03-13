sap.ui.define([
    "sap/ui/test/opaQunit",
    "./pages/JourneyRunner"
], function (opaTest, runner) {
    "use strict";

    function journey() {
        QUnit.module("First journey");

        opaTest("Start application", function (Given, When, Then) {
            Given.iStartMyApp();

            Then.onThePurchaseOrderItemsList.iSeeThisPage();
            Then.onThePurchaseOrderItemsList.onFilterBar().iCheckFilterField("Purchase Order");
            Then.onThePurchaseOrderItemsList.onFilterBar().iCheckFilterField("Product");
            Then.onThePurchaseOrderItemsList.onTable().iCheckColumns(4, {"itemPosition":{"header":"Item Position"},"amounts":{"header":"Amounts"},"purchaseOrder_ID":{"header":"Purchase Order"},"product_ID":{"header":"Product"}});

        });


        opaTest("Navigate to ObjectPage", function (Given, When, Then) {
            // Note: this test will fail if the ListReport page doesn't show any data
            
            When.onThePurchaseOrderItemsList.onFilterBar().iExecuteSearch();
            
            Then.onThePurchaseOrderItemsList.onTable().iCheckRows();

            When.onThePurchaseOrderItemsList.onTable().iPressRow(0);
            Then.onThePurchaseOrderItemsObjectPage.iSeeThisPage();

        });

        opaTest("Teardown", function (Given, When, Then) { 
            // Cleanup
            Given.iTearDownMyApp();
        });
    }

    runner.run([journey]);
});