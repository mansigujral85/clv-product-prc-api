%dw 2.0
output application/json
---
{
    applicationName: app.name,
    flowName: vars.processId default flow.name,
    executionId: vars.executionId default correlationId,
    trackingId: vars.docTrackingId default vars.executionId default correlationId,
    environment: Mule::p('mule.env'),
    severity: vars.severity default Mule::p('errorHandling.severityHigh'),
    incidentDate: now() as String {format: "yyyy-MM-dd'T'HH:mm:ss.SSS'Z'"},
    errorType: vars.errorType default Mule::p('errorHandling.errorTypeTechnical'),
    errorCode: error.errorType.identifier default "UNKNOWN",
    errorMessage: vars.errorMessage default error.description default "Unhandled technical error",
    sourceApplication: Mule::p('errorHandling.sourceApplication'),
    targetApplication: Mule::p('errorHandling.targetApplication')
}