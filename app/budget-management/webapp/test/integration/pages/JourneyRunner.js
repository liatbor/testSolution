sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"purchasecontractmanagement/budgetmanagement/budgetmanagement/test/integration/pages/ContractBudgetsList",
	"purchasecontractmanagement/budgetmanagement/budgetmanagement/test/integration/pages/ContractBudgetsObjectPage"
], function (JourneyRunner, ContractBudgetsList, ContractBudgetsObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('purchasecontractmanagement/budgetmanagement/budgetmanagement') + '/test/flpSandbox.html#purchasecontractmanagementbudg-tile',
        pages: {
			onTheContractBudgetsList: ContractBudgetsList,
			onTheContractBudgetsObjectPage: ContractBudgetsObjectPage
        },
        async: true
    });

    return runner;
});

