%dw 2.0
output application/java
---
{
    method: "POST",
    protocol: p('netsuite.protocol'),
    host: p('netsuite.host'),
    port: p('netsuite.port'),
    basePath: p('netsuite.basePath'),
    path: p('netsuite.transactionsPath'),
    headers: {
        "client_id": p('secure::netsuite.clientId'),
        "client_secret": p('secure::netsuite.clientSecret'),
        "x-correlation-id": vars.executionId default correlationId,
        "Content-Type": "application/json"
    },
    queryParams: {
        recordType: p('netsuite.recordType'),
        operation: p('netsuite.operation')
    },
    payload: payload
}