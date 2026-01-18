namespace purchaseContractManagement;
using { cuid, managed, Currency } from '@sap/cds/common';

@assert.unique: { supplierCode: [supplierCode] }
entity Suppliers : cuid, managed {
  supplierCode: String(20) @mandatory;
  name: String(100);
  contactPerson: String(100);
  email: String(100);
  phone: String(20);
  address: String(200);
  city: String(50);
  country: String(50);
  status: String(20);
}

@assert.unique: { contractNumber: [contractNumber] }
entity PurchaseContracts : cuid, managed {
  contractNumber: String(20) @mandatory;
  title: String(100);
  description: String(500);
  startDate: Date;
  endDate: Date;
  contractType: String(50);
  status: String(20);
  terms: String(1000);
  supplier: Association to Suppliers;
}

entity ContractBudgets : cuid, managed {
  budgetPeriod: String(20);
  targetAmount: Decimal(15,2);
  Currency: Currency;
  spentAmount: Decimal(15,2);
  budgetStatus: String(20);
  remainingAmount: Decimal(15,2) = (targetAmount - spentAmount) stored;
  utilizationPercentage: Decimal(5,2) = ((spentAmount / targetAmount) * 100) stored;
  contract: Association to PurchaseContracts;
}

