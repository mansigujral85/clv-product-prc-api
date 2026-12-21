%dw 2.0

fun buildSapiOperation(sapiPrefix: String, opts: Object) = {
    protocol: p(sapiPrefix ++ '.protocol'),
    host: p(sapiPrefix ++ '.host'),
    port: p(sapiPrefix ++ '.port'),
    method: opts.sapiMethod,
    path: p(sapiPrefix ++ '.endpoint'),
    responseTimeout: p(sapiPrefix ++ '.responseTimeout'),
    headers: {
        "client_id": p('secure::' ++ sapiPrefix ++ '.clientId'),
        "client_secret": p('secure::' ++ sapiPrefix ++ '.clientSecret'),
        "x-correlation-id": opts.correlationId
    },
    body: {
        method: opts.targetMethod,
        (path: opts.path) if (!isEmpty(opts.path)),
        (headers: opts.headers) if (!isEmpty(opts.headers)),
        (uriParams: opts.uriParams) if (!isEmpty(opts.uriParams)),
        (queryParams: opts.queryParams) if (!isEmpty(opts.queryParams)),
        (payload: opts.payload) if (!isEmpty(opts.payload))
    }
}