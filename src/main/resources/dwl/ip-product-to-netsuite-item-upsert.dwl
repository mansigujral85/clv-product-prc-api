%dw 2.0
output application/json skipNullOn="everywhere"

var convertIpToNsXref  = readUrl("classpath://xref/convert-product-ip-to-ns.json", "application/json")
var nsProductIdXref    = readUrl("classpath://xref/internal-id-netsuite-product.json", "application/json")
var revAllocAndTaxXref = readUrl("classpath://xref/revenue-allocation-group-and-tax.json", "application/json")
var nsInternalIdXref   = readUrl("classpath://xref/netsuite-internal-id.json", "application/json")

var src = payload.Product2 default payload

fun mapBusinessUnitKey(val) =
    if (val == "N/A") "BUN/A"
    else if (val == "Agent Commission") "BUAgent Commission"
    else val

fun setPrecisionZero(val) =
    if (!isEmpty(val))
        ((val as Number) as String {format: "0"})
    else
        null

// [Validation]_Product_SFDCtoNS Step 21: SubscriptionType -> Renewable flag
fun isRenewable(val) =
    if (val == "Renewable") "true" else "false"

fun invertActive(val) =
    if ((val as String) == "true") "false"
    else if ((val as String) == "false") "true"
    else null

fun formatNsDate(val) =
    if (!isEmpty(val) and sizeOf(val as String) >= 10)
        ((((val as String)[0 to 9]) as Date {format: "yyyy-MM-dd"}) ++ |00:00:00.000Z|) as String {format: "yyyy-MM-dd'T'HH:mm:ss.SSS'Z'"}
    else
        null

fun lookupConvertIpToNs(key)  = if (!isEmpty(key)) convertIpToNsXref[key] else null
fun lookupNsProductId(key)    = if (!isEmpty(key)) nsProductIdXref[key] else null
fun lookupRevAllocAndTax(key) = if (!isEmpty(key)) revAllocAndTaxXref[key] else null
fun lookupNsInternalId(key)   = if (!isEmpty(key)) nsInternalIdXref[key] else null
---
{
    NonInventorySaleItem: {
        externalId: src.IPCRM_NetSuite_Product_ID__c,
        itemId: src.IPCRM_Product_Number__c,
        displayName: src.Name,
        salesDescription: src.Description,
        includeChildren: p('netsuite.includeChildren'),
        isFulfillable: src.IPCRM_Can_be_Fulfilled_Received_Yes_No__c,
        vsoeSopGroup: lookupConvertIpToNs(src.IPCRM_Allocation_Type__c).nsField,
        vsoePermitDiscount: lookupConvertIpToNs(src.CA_Permit_Discount__c).nsField,

        incomeAccount: {
            externalId: setPrecisionZero(src.IPCRM_GL_Revenue_Account__c),
            name: src.IPCRM_GL_Revenue_Account__c
        },
        deferredRevenueAccount: {
            externalId: src.IPCRM_GL_Deferred_Revenue_Account__c,
            name: src.IPCRM_GL_Deferred_Revenue_Account__c
        },
        taxSchedule: {
            internalId: lookupNsInternalId(src.IPCRM_Tax_Schedule__c),
            name: src.IPCRM_Tax_Schedule__c
        },
        itemRevenueCategory: {
            internalId: lookupNsInternalId(src.IPCRM_Item_Revenue_Category__c),
            name: src.IPCRM_Item_Revenue_Category__c
        },
        revenueRecognitionRule: {
            internalId: lookupNsInternalId(src.IPCRM_Revenue_Recognition_Method__c),
            name: src.IPCRM_Revenue_Recognition_Method__c
        },
        revenueAllocationGroup: {
            internalId: lookupRevAllocAndTax(src.IPCRM_Revenue_Allocation_Group__c),
            name: src.IPCRM_Revenue_Allocation_Group__c
        },
        createRevenuePlansOn: {
            internalId: lookupConvertIpToNs(src.IPCRM_Revenue_Plan_Created_On__c).internalId
        },
        department: {
            externalId: src.IPCRM_Center_Number__c,
            name: src.IPCRM_Center_Number__c
        },
        subsidiaryList: {
            recordRef: {
                externalId: p('netsuite.subsidiary.externalId'),
                name: p('netsuite.subsidiary.name')
            }
        },

        // --- Custom Fields (55) ---
        customFieldList: {
            // Select / List Custom Fields (value.internalId + value.name)
            Revenue_Type: {
                value: {
                    internalId: lookupNsInternalId(src.IPCRM_Revenue_Type_Values__c),
                    name: src.IPCRM_Revenue_Type_Values__c
                }
            },
            Tax_Liable: {
                value: {
                    internalId: lookupRevAllocAndTax(src.IPCRM_Tax_Liable__c),
                    name: src.IPCRM_Tax_Liable__c
                }
            },
            Type_Of_Goods_Services: {
                value: {
                    internalId: lookupRevAllocAndTax(src.IPCRM_Type_of_Goods_Services__c),
                    name: src.IPCRM_Type_of_Goods_Services__c
                }
            },
            HSN_Category: {
                value: {
                    internalId: lookupRevAllocAndTax(src.IPCRM_HSN_SAC_Category__c),
                    name: src.IPCRM_HSN_SAC_Category__c
                }
            },
            UNSOSC_Tax_Code: {
                value: {
                    internalId: lookupNsInternalId(src.IPCRM_UNSOSC_Tax_Code__c),
                    name: src.IPCRM_UNSOSC_Tax_Code__c
                }
            },
            Business_Unit: {
                value: {
                    internalId: lookupNsInternalId(mapBusinessUnitKey(src.IPCRM_Business_Unit__c)),
                    name: src.IPCRM_Business_Unit__c
                }
            },
            Business_Line: {
                value: {
                    internalId: lookupNsInternalId(src.Family),
                    name: src.Family
                }
            },
            Transfer_Pricing_Type: {
                value: {
                    internalId: lookupNsInternalId(src.IPCRM_Transfer_Pricing_Type__c),
                    name: src.IPCRM_Transfer_Pricing_Type__c
                }
            },
            Status: {
                value: {
                    internalId: lookupNsInternalId(src.APTS_Product_Status__c),
                    name: src.APTS_Product_Status__c
                }
            },
            Product_Sale_Type: {
                value: {
                    internalId: lookupNsInternalId(src.IPCRM_Product_Sale_Type__c),
                    name: src.IPCRM_Product_Sale_Type__c
                }
            },
            Center_Driven___Business_Unit: {
                value: {
                    internalId: lookupNsProductId(src.IPCRM_Center_Driven_Business_Unit__c),
                    name: src.IPCRM_Center_Driven_Business_Unit__c
                }
            },
            Center_Driven___Sub_Business_Unit: {
                value: {
                    internalId: lookupNsProductId(src.IPCRM_Center_Driven_Sub_Business_Unit__c),
                    name: src.IPCRM_Center_Driven_Sub_Business_Unit__c
                }
            },

            // Scalar / Boolean / String / Date Custom Fields (value)
            EXPENSE_OUT: { value: src.IPCRM_Expense_Out__c },
            GST_Liable: { value: src.IPCRM_GST_Liable__c },
            RCM_Applicable: { value: src.IPCRM_RCM_Applicable__c },
            VENDOR_NOT_REGISTERED: { value: src.IPCRM_Vendor_Not_Registered__c },
            Entitlement: { value: src.IPCRM_Entitlement__c },
            Business_Unit_Number: { value: src.IPCRM_Business_Unit_Number__c },
            Business_Line_Number: { value: src.IPCRM_Business_Line_Number__c },
            Level_Three__Product_Group: { value: src.IPCRM_Product_Group__c },
            Level_Three___Product_Group_Number: { value: src.IPCRM_Product_Group_Number__c },
            Annual_Contract_Value: { value: src.IPCRM_ACV__c },
            Customer_Service_Product_Group: { value: src.IPCRM_Customer_Service_Product_Group__c },
            Tax_Transaction_Type: { value: src.IPCRM_Transaction_Types__c },
            UNSPSC_Title: { value: src.IPCRM_UNSPSC_Title__c },
            CRI_Country: { value: src.IPCRM_CRI_Country__c },
            Product_Description: { value: src.Description },
            Renewable: { value: isRenewable(src.IPCRM_SubscriptionType__c) },
            Boundary_Invoicing_System: { value: src.IPCRM_Boundary_System__c },
            Foreign_Currency_Account: { value: src.IPCRM_FX_Adjustment_Account__c },
            Item_SubType: { value: src.IPCRM_Quoting_Category__c },
            IDT___Commodity_Code: { value: src.IPCRM_UNSPSC_Code__c },
            Tax___Commodity_Classification_Description: { value: src.IPCRM_TaxCommodity_Classification_Descri__c },
            Product_Name__SAP_: { value: src.IPCRM_Legacy_Product_Name__c },
            Material_Number__SAP_: { value: src.IPCRM_Legacy_Material_Number__c },
            IP_Owner_Name: { value: src.IPCRM_IP_Owner__c },
            IP_Owner: { value: src.IPCRM_IP_Owner_Legal_Entity_Number__c },
            NAICS_Code: { value: src.IPCRM_NAICS_Code__c },
            Commodity_Code: { value: src.IPCRM_Tax_Commodity_Classification__c },
            Application_Domain: { value: src.IPCRM_Entitlement_System__c },
            Publication_Actual_Date: { value: formatNsDate(src.IPCRM_Publication_Actual_Date__c) },
            Publication_Adjusted_Date: { value: formatNsDate(src.IPCRM_Publication_Adjusted_Date__c) },
            Publication_Projected_Date: { value: formatNsDate(src.IPCRM_Publication_Projected_Date__c) }
        }
    }
}