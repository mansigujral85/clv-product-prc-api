%dw 2.0
import every from dw::core::Arrays
output application/java
var item     = payload.upsert.record
var cfList   = item.customFieldList.*customField default []
fun hasValue(v) = v != null and trim(v as String) != ""
fun cfVal(scriptId: String) =
    (cfList filter ((f) -> f.@scriptId == scriptId))[0].value
fun cfSelectName(scriptId: String) =
    (cfList filter ((f) -> f.@scriptId == scriptId))[0].value.name
var mandatoryFields = {
	taxSchedule: item.taxSchedule.name,
	itemId: item.itemId,
	incomeAccountName: item.incomeAccount.name,
	includeChildren: item.includeChildren,
	deferredRevAcctName: item.deferredRevenueAccount.name,
	revRecRuleName: item.revenueRecognitionRule.name,
	isFulfillable: item.isFulfillable,
	departmentName: item.department.name,
	createRevenuePlansOn: item.createRevenuePlansOn.@internalId,
	subsidiaryName: item.subsidiaryList.recordRef.name,
	businessUnitNumber: cfVal("custitem_business_unit_number"),
	businessLineNumber: cfVal("custitem_business_line_number"),
	lvl3ProductGroup: cfVal("custitem_level_three_product_group"),
	lvl3ProductGroupNum: cfVal("custitem_level_three_product_group_number"),
	acv: cfVal("custitem_annual_contract_value"),
	entitlement: cfVal("custitem_entitlement"),
	displayName: item.displayName,
	naicsCode: cfVal("custitem_naics_code"),
	ipOwner: cfVal("custitem_ip_owner"),
	transferPricingType: cfSelectName("custitem_transfer_pricing_type"),
	status: cfSelectName("custitem_status"),
	productSaleType: cfSelectName("custitem_product_sale_type")
}
var mandatoryValid = valuesOf(mandatoryFields) every ((v) -> hasValue(v))
var revCatValid    = hasValue(item.itemRevenueCategory.name) and hasValue(item.itemRevenueCategory.@internalId)
---
if ( !mandatoryValid ) "One or more following mandatory fields are Empty, check the respective IPCRM field value for Product: $(item.@externalId default '')\n \n" ++
    "1. Tax Schedule: $(mandatoryFields.taxSchedule default '')\n" ++
    "2. ItemID: $(mandatoryFields.itemId default '')\n" ++
    "3. IncomeAccount.name: $(mandatoryFields.incomeAccountName default '')\n" ++
    "4. IncludeChildren: $(mandatoryFields.includeChildren default '')\n" ++
    "5. DeferredRevenueAccount.name: $(mandatoryFields.deferredRevAcctName default '')\n" ++
    "6. RevenueRecognitionRule.name: $(mandatoryFields.revRecRuleName default '')\n" ++
    "7. IsFullFillable: $(mandatoryFields.isFulfillable default '')\n" ++
    "8. Department.name: $(mandatoryFields.departmentName default '')\n" ++
    "9. CreateRevenuePlansOn: $(mandatoryFields.createRevenuePlansOn default '')\n" ++
    "10. RecordRef.name: $(mandatoryFields.subsidiaryName default '')\n" ++
    "11. BusinessUnitNumber.value: $(mandatoryFields.businessUnitNumber default '')\n" ++
    "12. BusinessLineNumber.value: $(mandatoryFields.businessLineNumber default '')\n" ++
    "13. LevThreeProductGroup: $(mandatoryFields.lvl3ProductGroup default '')\n" ++
    "14. LevThreeProductGroupNumber: $(mandatoryFields.lvl3ProductGroupNum default '')\n" ++
    "15. ACV: $(mandatoryFields.acv default '')\n" ++
    "16. Entitlement: $(mandatoryFields.entitlement default '')\n" ++
    "17. DisplayName: $(mandatoryFields.displayName default '')\n" ++
    "18. NAICS_Code: $(mandatoryFields.naicsCode default '')\n" ++
    "19. IP_Owner: $(mandatoryFields.ipOwner default '')\n" ++
    "20. TransferPricingType: $(mandatoryFields.transferPricingType default '')\n" ++
    "21. Status: $(mandatoryFields.status default '')\n" ++
    "22. Product_Sale_Type: $(mandatoryFields.productSaleType default '')"
else if ( !revCatValid ) "The RevenueItemCategory field is empty, and no value has been provided for the record. Mule is unable to resolve the internal ID required for this field. To prevent errors during the create/update operation in NetSuite, the record is being rejected prior to the integration job."
else
    null