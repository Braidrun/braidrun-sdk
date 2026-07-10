# Created with Openapi Generator

<a id="cli"></a>
## Creating the library
Create a config.yaml file similar to what is below, then run the following powershell command to generate the library `java -jar "<path>/openapi-generator/modules/openapi-generator-cli/target/openapi-generator-cli.jar" generate -c config.yaml`

```yaml
generatorName: csharp
inputSpec: /Users/Alex/work/braidrun/braidrun/braidrun-web/docs/openapi/braidrun-web-openapi.yaml
outputDir: out

# https://openapi-generator.tech/docs/generators/csharp
additionalProperties:
  packageGuid: '{44F05922-0133-4504-8030-ADC2595A4780}'

# https://openapi-generator.tech/docs/integrations/#github-integration
# gitHost:
# gitUserId:
# gitRepoId:

# https://openapi-generator.tech/docs/globals
# globalProperties:

# https://openapi-generator.tech/docs/customization/#inline-schema-naming
# inlineSchemaOptions:

# https://openapi-generator.tech/docs/customization/#name-mapping
# modelNameMappings:
# nameMappings:

# https://openapi-generator.tech/docs/customization/#openapi-normalizer
# openapiNormalizer:

# templateDir: https://openapi-generator.tech/docs/templating/#modifying-templates

# releaseNote:
```

<a id="usage"></a>
## Using the library in your project

```cs
using Microsoft.Extensions.Hosting;
using Microsoft.Extensions.DependencyInjection;
using Braidrun.Sdk.Api;
using Braidrun.Sdk.Client;
using Braidrun.Sdk.Model;
using Org.OpenAPITools.Extensions;

namespace YourProject
{
    public class Program
    {
        public static async Task Main(string[] args)
        {
            var host = CreateHostBuilder(args).Build();
            var api = host.Services.GetRequiredService<IApprovalsApi>();
            IApproveApprovalApiResponse apiResponse = await api.ApproveApprovalAsync("todo");
            ApprovalRecord? model = apiResponse.Ok();
        }

        public static IHostBuilder CreateHostBuilder(string[] args) => Host.CreateDefaultBuilder(args)
          .ConfigureApi((context, services, options) =>
          {
              // The type of token here depends on the api security specifications
              // Available token types are ApiKeyToken, BasicToken, BearerToken, HttpSigningToken, and OAuthToken.
              BearerToken token = new("<your token>");
              options.AddTokens(token);

              // optionally choose the method the tokens will be provided with, default is RateLimitProvider
              options.UseProvider<RateLimitProvider<BearerToken>, BearerToken>();

              options.ConfigureJsonOptions((jsonOptions) =>
              {
                  // your custom converters if any
              });

              options.AddApiHttpClients(client =>
              {
                  // client configuration
              }, builder =>
              {
                  builder
                      .AddRetryPolicy(2)
                      .AddTimeoutPolicy(TimeSpan.FromSeconds(5))
                      .AddCircuitBreakerPolicy(10, TimeSpan.FromSeconds(30));
                      // add whatever middleware you prefer
                  }
              );
          });
    }
}
```
<a id="questions"></a>
## Questions

- What about HttpRequest failures and retries?
  Configure Polly in the IHttpClientBuilder
- How are tokens used?
  Tokens are provided by a TokenProvider class. The default is RateLimitProvider which will perform client side rate limiting.
  Other providers can be used with the UseProvider method.
- Does an HttpRequest throw an error when the server response is not Ok?
  It depends how you made the request. If the return type is ApiResponse<T> no error will be thrown, though the Content property will be null.
  StatusCode and ReasonPhrase will contain information about the error.
  If the return type is T, then it will throw. If the return type is TOrDefault, it will return null.
- How do I validate requests and process responses?
  Use the provided On and After partial methods in the api classes.

## Api Information
- appName: Braidrun Workflow — Web API &amp; Webhooks
- appVersion: 1.0.0
- appDescription: Public HTTP API for the Braidrun Workflow platform.  ## Authentication  Every request to the Open Platform API and to authenticated webhook triggers is authenticated with an **Open Platform API key**. The full token has the shape:  &#x60;&#x60;&#x60; dyk_&lt;id&gt;_&lt;secret&gt; &#x60;&#x60;&#x60;  and is presented in one of three ways (in order of preference):  | Method  | Location                                            | |- -- -- -- --|- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- --| | Bearer  | &#x60;Authorization: Bearer dyk_&lt;id&gt;_&lt;secret&gt;&#x60;           | | Header  | &#x60;X-API-Key: dyk_&lt;id&gt;_&lt;secret&gt;&#x60;                      | | Query   | &#x60;?api_key&#x3D;dyk_&lt;id&gt;_&lt;secret&gt;&#x60; (last resort only)     |  API keys are **scoped**. Each operation documents the scope it requires (e.g. &#x60;WORKFLOW_EXECUTE&#x60;). A key that authenticates successfully but lacks the required scope is rejected with &#x60;401&#x60;.  ### Scopes  | Scope              | Grants                                           | |- -- -- -- -- -- -- -- -- -- -|- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -| | &#x60;WORKFLOW_READ&#x60;    | List / read workflow definitions                 | | &#x60;WORKFLOW_EXECUTE&#x60; | Start a workflow execution                       | | &#x60;EXECUTION_READ&#x60;   | Read execution status, history and results       | | &#x60;EXECUTION_CANCEL&#x60; | Cancel a running execution                       | | &#x60;ARTIFACT_READ&#x60;    | Read execution artifact metadata                 | | &#x60;APPROVAL_RESPOND&#x60; | Read and decide &#x60;manual_approval&#x60; steps          | | &#x60;WEBHOOK_TRIGGER&#x60;  | Invoke a workflow via a webhook trigger URL       |  The **webhook management** endpoints (&#x60;/api/webhooks/_*&#x60;, excluding the trigger sub-paths) are part of the interactive product surface. They are authenticated by the browser session (JWT) or an admin service-account key, not by narrowly-scoped Open Platform keys. They are documented here because they let you configure the webhook interface programmatically.  ## Rate limiting  Authenticated endpoints may return &#x60;429 Too Many Requests&#x60; with &#x60;Retry-After&#x60;, &#x60;X-RateLimit-Limit&#x60; and &#x60;X-RateLimit-Window&#x60; response headers. Well-behaved clients should honour &#x60;Retry-After&#x60;. 

## Build
This C# SDK is automatically generated by the [OpenAPI Generator](https://openapi-generator.tech) project.

- SDK version: 1.0.0
- Generator version: 7.23.0
- Build package: org.openapitools.codegen.languages.CSharpClientCodegen
