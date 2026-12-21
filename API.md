# Agent Gateway API

## Private adapter

Read a public HTTPS MCP server's tools using separately supplied account access.
This private operation performs discovery only and grants no tool authority.
`POST /discover`

Read one API-authorised MCP Data source using the exact reviewed tool fingerprint and bounded typed arguments. The private service credential is required; only bounded structured results are returned.
`POST /data-read`

Send one API-issued ticket through its reviewed MCP, A2A or native provider HTTP route. This private
endpoint returns `result_pending_check`; it does not release a result to an
assistant or establish that the business action succeeded.
`POST /dispatch`

Check adapter liveness.
`GET /health/live`

Check that the adapter has recently synchronized reviewed routing configuration.
`GET /health/ready`

The separate adapter listener requires the internal service credential for
dispatch. Its private gRPC listener implements the pinned gateway's
`agentgateway.dev.ext_mcp.ExtMcp/CheckRequest` and
`agentgateway.dev.ext_mcp.ExtMcp/CheckResponse` methods. These callbacks are used on the private network.

