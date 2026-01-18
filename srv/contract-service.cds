using { purchaseContractManagement } from '../db/schema.cds';

service ContractService {
  @odata.draft.enabled
  entity Suppliers as projection on purchaseContractManagement.Suppliers;
  @odata.draft.enabled
  entity PurchaseContracts as projection on purchaseContractManagement.PurchaseContracts;
  @odata.draft.enabled
  entity ContractBudgets as projection on purchaseContractManagement.ContractBudgets;
}