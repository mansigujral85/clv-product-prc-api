%dw 2.0
import every from dw::core::Arrays
output application/json
var item = payload.NonInventorySaleItem
var cf   = item.customFieldList
var fields = {
	taxSchedule: item.taxSchedule.name,
	itemId: item.itemId,
	incomeAccountName: item.incomeAccount.name,
	includeChildren: item.includeChildren,
	deferredRevAcctName: item.deferredRevenueAccount.name,
	revRecRuleName: item.revenueRecognitionRule.name,
	isFulfillable: item.isFulfillable,
	departmentName: item.department.name,
	createRevenuePlansOn: item.createRevenuePlansOn.internalId,
	subsidiaryName: item.subsidiaryList.recordRef.name,
	businessUnitNumber: cf.Business_Unit_Number.value,
	businessLineNumber: cf.Business_Line_Number.value,
	lvl3ProductGroup: cf.Level_Three__Product_Group.value,
	lvl3ProductGroupNum: cf.Level_Three___Product_Group_Number.value,
	acv: cf.Annual_Contract_Value.value,
	entitlement: cf.Entitlement.value,
	displayName: item.displayName,
	naicsCode: cf.NAICS_Code.value,
	ipOwner: cf.IP_Owner.value,
	transferPricingType: cf.Transfer_Pricing_Type.value.name,
	status: cf.Status.value.name,
	productSaleType: cf.Product_Sale_Type.value.name
}
var allPresent = valuesOf(fields) every ((v) -> !isEmpty(v))
---
{
	isValid: allPresent,
	errorMessage: if ( allPresent ) null else ("One or more following mandatory fields are Empty, check the respective IPCRM field value for Product: $(item.externalId default '')\n \n" ++
        "1. Tax Schedule: $(fields.taxSchedule default '')\n" ++
        "2. ItemID: $(fields.itemId default '')\n" ++
        "3. IncomeAccount.name: $(fields.incomeAccountName default '')\n" ++
        "4. IncludeChildren: $(fields.includeChildren default '')\n" ++
        "5. DeferredRevenueAccount.name: $(fields.deferredRevAcctName default '')\n" ++
        "6. RevenueRecognitionRule.name: $(fields.revRecRuleName default '')\n" ++
        "7. IsFullFillable: $(fields.isFulfillable default '')\n" ++
        "8. Department.name: $(fields.departmentName default '')\n" ++
        "9. CreateRevenuePlansOn: $(fields.createRevenuePlansOn default '')\n" ++
        "10. RecordRef.name: $(fields.subsidiaryName default '')\n" ++
        "11. BusinessUnitNumber.value: $(fields.businessUnitNumber default '')\n" ++
        "12. BusinessLineNumber.value: $(fields.businessLineNumber default '')\n" ++
        "13. LevThreeProductGroup: $(fields.lvl3ProductGroup default '')\n" ++
        "14. LevThreeProductGroupNumber: $(fields.lvl3ProductGroupNum default '')\n" ++
        "15. ACV: $(fields.acv default '')\n" ++
        "16. Entitlement: $(fields.entitlement default '')\n" ++
        "17. DisplayName: $(fields.displayName default '')\n" ++
        "18. NAICS_Code: $(fields.naicsCode default '')\n" ++
        "19. IP_Owner: $(fields.ipOwner default '')\n" ++
        "20. TransferPricingType: $(fields.transferPricingType default '')\n" ++
        "21. Status: $(fields.status default '')\n" ++
        "22. Product_Sale_Type: $(fields.productSaleType default '')")
}