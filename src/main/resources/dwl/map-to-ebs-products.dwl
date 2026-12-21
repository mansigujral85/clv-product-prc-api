%dw 2.0
output application/java
fun asNullableString(val) =
    if ( !isEmpty(val) ) (val as String) else null
---
payload map ((record, index) -> {
	SFDC_PRODUCT_ID: asNullableString(record.Id),
	STATUS: asNullableString(record.APTPS_Product_Status__c),
	THIRD_PARTY_PRODUCT_FLAG: asNullableString(record.APTPS_Third_Party_Product__c),
	PRIMARY_SELLING_ENTITY: asNullableString(record.APTS_Primary_Selling_Entity__c),
	ROYALTY_PRICING_REQ_FLAG: asNullableString(record.APTS_Royalty_Pricing_Required__c),
	TAX_CODE: asNullableString(record.APTS_Tax_Code__c),
	DESCRIPTION: asNullableString(record.Description),
	ACTIVE_FLAG: asNullableString(record.IsActive),
	SFDC_PRODUCT_NAME: asNullableString(record.Name),
	EBS_PRODUCT_NAME: asNullableString(record.Oracle_Product_ID__c),
	THIRD_PARTY_REN_ROY_FACTOR: asNullableString(record.PQ_Renewal_Third_Party_Royalty_Factor__c),
	PRODUCT_ATTRIBUTE_REQ_FLAG: asNullableString(record.Product_Attribute_Required__c),
	PRODUCT_TYPE: asNullableString(record.Product_Type__c),
	THIRD_PARTY_ROY_FACTOR: asNullableString(record.Third_Party_Royalty_Factor__c),
	HAS_ATTRIBUTES_FLAG: asNullableString(record.Apttus_Config2__HasAttributes__c),
	ONEADMIN_AUTHENTICATION_FLAG: asNullableString(record.OneAdmin_Authentication__c),
	HYPERION_SBU: asNullableString(record.Hyperion_SBU_Picklist__c),
	HYPERION_BU: asNullableString(record.Hyperion_BU_Picklist__c),
	HYPERION_PF: asNullableString(record.Hyperion_PF_Picklist__c),
	COMMISION_GROUP: asNullableString(record.Commission_Group__c),
	PRODUCT_CODE: asNullableString(record.ProductCode),
	INC_IN_GAP_ANALYSIS: asNullableString(record.Include_in_Gap_Analysis__c),
	EXL_PRODUCT_ID: asNullableString(record.EXLProductID__c),
	ERP: asNullableString(record.PQ_ERP__c),
	CONFIGURATION_TYPE: asNullableString(record.Apttus_Config2__ConfigurationType__c),
	EXTERNAL_ID: asNullableString(record.PQ_Clarivate_External_Product_ID__c)
})