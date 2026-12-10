%dw 2.0
output application/json
---
{
    applicationName: vars.processName default Mule::p('app.processName'),
    executionId: vars.executionId default correlationId,
    trackingId: vars.docTrackingId default vars.originalProduct.IPCRM_NetSuite_Product_ID__c default correlationId,
    environment: Mule::p('mule.env'),
    severity: vars.severity default p('errorHandling.severityHigh'),
    incidentDate: now() as String {format: "yyyy-MM-dd'T'HH:mm:ss.SSS'Z'"},
    errorType: vars.errorType default p('errorHandling.errorTypeFunctional'),
    errorMessage: vars.errorMessage default error.description default "Unknown functional error",
    sourceApplication: Mule::p('errorHandling.sourceApplication'),
    targetApplication: Mule::p('errorHandling.targetApplication')
}