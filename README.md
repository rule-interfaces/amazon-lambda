# amazon-lambda

An unofficial interface for the Amazon API. Not affiliated with Amazon.

Amazon's Lambda (AWS Lambda) as a typed Swift interface.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/amazon-lambda", branch: "main")`
- `.product(name: "Amazon Lambda", package: "amazon-lambda")`
- `.product(name: "Amazon Lambda HTTP Client", package: "amazon-lambda")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Amazon Lambda Test Support", package: "amazon-lambda")`

## Products

- `Amazon Lambda` (library)
- `Amazon Lambda HTTP Client` (library)
- `Amazon Lambda Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Operations

### `AmazonLambdaContracts.API.AccountSettings`

- `getAccountSettings()`: `GET /2016-08-19/account-settings`

### `AmazonLambdaContracts.API.CapacityProviders`

- `listCapacityProviders(_:)`: `GET /2025-11-30/capacity-providers`
- `createCapacityProvider(_:)`: `POST /2025-11-30/capacity-providers`
- `getCapacityProvider(capacityProviderName:)`: `GET /2025-11-30/capacity-providers/{capacityProviderName}`
- `updateCapacityProvider(capacityProviderName:_:)`: `PUT /2025-11-30/capacity-providers/{capacityProviderName}`
- `deleteCapacityProvider(capacityProviderName:)`: `DELETE /2025-11-30/capacity-providers/{capacityProviderName}`

### `AmazonLambdaContracts.API.CapacityProviders.FunctionVersions`

- `listFunctionVersionsByCapacityProvider(capacityProviderName:_:)`: `GET /2025-11-30/capacity-providers/{capacityProviderName}/function-versions`

### `AmazonLambdaContracts.API.CodeSigningConfigs`

- `listCodeSigningConfigs(_:)`: `GET /2020-04-22/code-signing-configs`
- `createCodeSigningConfig(_:)`: `POST /2020-04-22/code-signing-configs`
- `getCodeSigningConfig(codeSigningConfigArn:)`: `GET /2020-04-22/code-signing-configs/{codeSigningConfigArn}`
- `updateCodeSigningConfig(codeSigningConfigArn:_:)`: `PUT /2020-04-22/code-signing-configs/{codeSigningConfigArn}`
- `deleteCodeSigningConfig(codeSigningConfigArn:)`: `DELETE /2020-04-22/code-signing-configs/{codeSigningConfigArn}`

### `AmazonLambdaContracts.API.CodeSigningConfigs.Functions`

- `listFunctionsByCodeSigningConfig(codeSigningConfigArn:_:)`: `GET /2020-04-22/code-signing-configs/{codeSigningConfigArn}/functions`

### `AmazonLambdaContracts.API.DurableExecutionCallbacks`

- `sendDurableExecutionCallbackFailure(callbackId:_:)`: `POST /2025-12-01/durable-execution-callbacks/{callbackId}/fail`
- `sendDurableExecutionCallbackHeartbeat(callbackId:)`: `POST /2025-12-01/durable-execution-callbacks/{callbackId}/heartbeat`
- `sendDurableExecutionCallbackSuccess(callbackId:_:)`: `POST /2025-12-01/durable-execution-callbacks/{callbackId}/succeed`

### `AmazonLambdaContracts.API.DurableExecutions`

- `checkpointDurableExecution(durableExecutionArn:_:)`: `POST /2025-12-01/durable-executions/{durableExecutionArn}/checkpoint`
- `getDurableExecution(durableExecutionArn:_:)`: `GET /2025-12-01/durable-executions/{durableExecutionArn}`
- `deleteDurableExecution(durableExecutionArn:)`: `DELETE /2025-12-01/durable-executions/{durableExecutionArn}`
- `pauseDurableExecution(durableExecutionArn:_:)`: `POST /2025-12-01/durable-executions/{durableExecutionArn}/pause`
- `resumeDurableExecution(durableExecutionArn:_:)`: `POST /2025-12-01/durable-executions/{durableExecutionArn}/resume`
- `stopDurableExecution(durableExecutionArn:_:)`: `POST /2025-12-01/durable-executions/{durableExecutionArn}/stop`

### `AmazonLambdaContracts.API.DurableExecutions.History`

- `getDurableExecutionHistory(durableExecutionArn:_:)`: `GET /2025-12-01/durable-executions/{durableExecutionArn}/history`

### `AmazonLambdaContracts.API.DurableExecutions.State`

- `getDurableExecutionState(durableExecutionArn:_:)`: `GET /2025-12-01/durable-executions/{durableExecutionArn}/state`

### `AmazonLambdaContracts.API.EventSourceMappings`

- `listEventSourceMappings(_:)`: `GET /2015-03-31/event-source-mappings`
- `createEventSourceMapping(_:)`: `POST /2015-03-31/event-source-mappings`
- `getEventSourceMapping(uuid:)`: `GET /2015-03-31/event-source-mappings/{uuid}`
- `updateEventSourceMapping(uuid:_:)`: `PUT /2015-03-31/event-source-mappings/{uuid}`
- `deleteEventSourceMapping(uuid:)`: `DELETE /2015-03-31/event-source-mappings/{uuid}`

### `AmazonLambdaContracts.API.Functions`

- `listFunctions(_:)`: `GET /2015-03-31/functions`
- `createFunction(_:)`: `POST /2015-03-31/functions`
- `getFunction(functionName:_:)`: `GET /2015-03-31/functions/{functionName}`
- `deleteFunction(functionName:_:)`: `DELETE /2015-03-31/functions/{functionName}`
- `invoke(functionName:_:_:_:)`: `POST /2015-03-31/functions/{functionName}/invocations`
- `invokeAsync(functionName:_:)`: `POST /2014-11-13/functions/{functionName}/invoke-async`
- `invokeWithResponseStream(functionName:_:_:_:)`: `POST /2021-11-15/functions/{functionName}/response-streaming-invocations`

### `AmazonLambdaContracts.API.Functions.Aliases`

- `listAliases(functionName:_:)`: `GET /2015-03-31/functions/{functionName}/aliases`
- `createAlias(functionName:_:)`: `POST /2015-03-31/functions/{functionName}/aliases`
- `getAlias(functionName:name:)`: `GET /2015-03-31/functions/{functionName}/aliases/{name}`
- `updateAlias(functionName:name:_:)`: `PUT /2015-03-31/functions/{functionName}/aliases/{name}`
- `deleteAlias(functionName:name:)`: `DELETE /2015-03-31/functions/{functionName}/aliases/{name}`

### `AmazonLambdaContracts.API.Functions.Code`

- `updateFunctionCode(functionName:_:)`: `PUT /2015-03-31/functions/{functionName}/code`

### `AmazonLambdaContracts.API.Functions.CodeSigningConfig`

- `getFunctionCodeSigningConfig(functionName:)`: `GET /2020-06-30/functions/{functionName}/code-signing-config`
- `putFunctionCodeSigningConfig(functionName:_:)`: `PUT /2020-06-30/functions/{functionName}/code-signing-config`
- `deleteFunctionCodeSigningConfig(functionName:)`: `DELETE /2020-06-30/functions/{functionName}/code-signing-config`

### `AmazonLambdaContracts.API.Functions.Concurrency`

- `putFunctionConcurrency(functionName:_:)`: `PUT /2017-10-31/functions/{functionName}/concurrency`
- `deleteFunctionConcurrency(functionName:)`: `DELETE /2017-10-31/functions/{functionName}/concurrency`
- `getFunctionConcurrency(functionName:)`: `GET /2019-09-30/functions/{functionName}/concurrency`

### `AmazonLambdaContracts.API.Functions.Configuration`

- `getFunctionConfiguration(functionName:_:)`: `GET /2015-03-31/functions/{functionName}/configuration`
- `updateFunctionConfiguration(functionName:_:)`: `PUT /2015-03-31/functions/{functionName}/configuration`

### `AmazonLambdaContracts.API.Functions.DurableExecutionJobs`

- `listDurableExecutionJobs(functionName:_:)`: `GET /2025-12-01/functions/{functionName}/durable-execution-jobs`

### `AmazonLambdaContracts.API.Functions.DurableExecutionJobs.Cancel`

- `cancelDurableExecutionJob(functionName:_:)`: `POST /2025-12-01/functions/{functionName}/durable-execution-jobs/cancel`

### `AmazonLambdaContracts.API.Functions.DurableExecutionJobs.Job`

- `getDurableExecutionJob(functionName:_:)`: `GET /2025-12-01/functions/{functionName}/durable-execution-jobs/job`

### `AmazonLambdaContracts.API.Functions.DurableExecutions`

- `listDurableExecutionsByFunction(functionName:_:)`: `GET /2025-12-01/functions/{functionName}/durable-executions`

### `AmazonLambdaContracts.API.Functions.DurableExecutions.Stop`

- `stopDurableExecutionsByFunction(functionName:_:_:)`: `POST /2025-12-01/functions/{functionName}/durable-executions/stop`

### `AmazonLambdaContracts.API.Functions.EventInvokeConfig`

- `getFunctionEventInvokeConfig(functionName:_:)`: `GET /2019-09-25/functions/{functionName}/event-invoke-config`
- `updateFunctionEventInvokeConfig(functionName:_:_:)`: `POST /2019-09-25/functions/{functionName}/event-invoke-config`
- `putFunctionEventInvokeConfig(functionName:_:_:)`: `PUT /2019-09-25/functions/{functionName}/event-invoke-config`
- `deleteFunctionEventInvokeConfig(functionName:_:)`: `DELETE /2019-09-25/functions/{functionName}/event-invoke-config`

### `AmazonLambdaContracts.API.Functions.EventInvokeConfig.List`

- `listFunctionEventInvokeConfigs(functionName:_:)`: `GET /2019-09-25/functions/{functionName}/event-invoke-config/list`

### `AmazonLambdaContracts.API.Functions.FunctionScalingConfig`

- `getFunctionScalingConfig(functionName:_:)`: `GET /2025-11-30/functions/{functionName}/function-scaling-config`
- `putFunctionScalingConfig(functionName:_:_:)`: `PUT /2025-11-30/functions/{functionName}/function-scaling-config`

### `AmazonLambdaContracts.API.Functions.Policy`

- `getPolicy(functionName:_:)`: `GET /2015-03-31/functions/{functionName}/policy`
- `addPermission(functionName:_:_:)`: `POST /2015-03-31/functions/{functionName}/policy`
- `removePermission(functionName:statementId:_:)`: `DELETE /2015-03-31/functions/{functionName}/policy/{statementId}`

### `AmazonLambdaContracts.API.Functions.ProvisionedConcurrency`

- `listProvisionedConcurrencyConfigs(functionName:_:)`: `GET /2019-09-30/functions/{functionName}/provisioned-concurrency?List=ALL`
- `getProvisionedConcurrencyConfig(functionName:_:)`: `GET /2019-09-30/functions/{functionName}/provisioned-concurrency`
- `putProvisionedConcurrencyConfig(functionName:_:_:)`: `PUT /2019-09-30/functions/{functionName}/provisioned-concurrency`
- `deleteProvisionedConcurrencyConfig(functionName:_:)`: `DELETE /2019-09-30/functions/{functionName}/provisioned-concurrency`

### `AmazonLambdaContracts.API.Functions.RecursionConfig`

- `getFunctionRecursionConfig(functionName:)`: `GET /2024-08-31/functions/{functionName}/recursion-config`
- `putFunctionRecursionConfig(functionName:_:)`: `PUT /2024-08-31/functions/{functionName}/recursion-config`

### `AmazonLambdaContracts.API.Functions.RuntimeManagementConfig`

- `getRuntimeManagementConfig(functionName:_:)`: `GET /2021-07-20/functions/{functionName}/runtime-management-config`
- `putRuntimeManagementConfig(functionName:_:_:)`: `PUT /2021-07-20/functions/{functionName}/runtime-management-config`

### `AmazonLambdaContracts.API.Functions.Url`

- `getFunctionUrlConfig(functionName:_:)`: `GET /2021-10-31/functions/{functionName}/url`
- `createFunctionUrlConfig(functionName:_:_:)`: `POST /2021-10-31/functions/{functionName}/url`
- `updateFunctionUrlConfig(functionName:_:_:)`: `PUT /2021-10-31/functions/{functionName}/url`
- `deleteFunctionUrlConfig(functionName:_:)`: `DELETE /2021-10-31/functions/{functionName}/url`

### `AmazonLambdaContracts.API.Functions.Urls`

- `listFunctionUrlConfigs(functionName:_:)`: `GET /2021-10-31/functions/{functionName}/urls`

### `AmazonLambdaContracts.API.Functions.Versions`

- `listVersionsByFunction(functionName:_:)`: `GET /2015-03-31/functions/{functionName}/versions`
- `publishVersion(functionName:_:)`: `POST /2015-03-31/functions/{functionName}/versions`

### `AmazonLambdaContracts.API.Layers`

- `getLayerVersionByArn(_:)`: `GET /2018-10-31/layers?find=LayerVersion`
- `listLayers(_:)`: `GET /2018-10-31/layers`
- `createLayer(_:)`: `POST /2018-10-31/layers`
- `getLayer(layerName:)`: `GET /2018-10-31/layers/{layerName}`
- `updateLayer(layerName:_:)`: `PUT /2018-10-31/layers/{layerName}`
- `deleteLayer(layerName:)`: `DELETE /2018-10-31/layers/{layerName}`

### `AmazonLambdaContracts.API.Layers.Versions`

- `getLayerVersion(layerName:versionNumber:)`: `GET /2018-10-31/layers/{layerName}/versions/{versionNumber}`
- `deleteLayerVersion(layerName:versionNumber:)`: `DELETE /2018-10-31/layers/{layerName}/versions/{versionNumber}`
- `listLayerVersions(layerName:_:)`: `GET /2018-10-31/layers/{layerName}/versions`
- `publishLayerVersion(layerName:_:)`: `POST /2018-10-31/layers/{layerName}/versions`

### `AmazonLambdaContracts.API.Layers.Versions.Policy`

- `getLayerVersionPolicy(layerName:versionNumber:)`: `GET /2018-10-31/layers/{layerName}/versions/{versionNumber}/policy`
- `addLayerVersionPermission(layerName:versionNumber:_:_:)`: `POST /2018-10-31/layers/{layerName}/versions/{versionNumber}/policy`
- `removeLayerVersionPermission(layerName:versionNumber:statementId:_:)`: `DELETE /2018-10-31/layers/{layerName}/versions/{versionNumber}/policy/{statementId}`

### `AmazonLambdaContracts.API.ResourcePolicy`

- `getResourcePolicy(resourceArn:)`: `GET /2026-07-09/resource-policy/{resourceArn}`
- `putResourcePolicy(resourceArn:_:)`: `PUT /2026-07-09/resource-policy/{resourceArn}`
- `deleteResourcePolicy(resourceArn:_:)`: `DELETE /2026-07-09/resource-policy/{resourceArn}`

### `AmazonLambdaContracts.API.Tags`

- `listTags(resource:)`: `GET /2017-03-31/tags/{resource}`
- `tagResource(resource:_:)`: `POST /2017-03-31/tags/{resource}`
- `untagResource(resource:_:)`: `DELETE /2017-03-31/tags/{resource}`

## Laws

- `Amazon.Lambda.API.Laws.reads(_:)`

## Left out

- A function's error arrives with status 200: `invokeReply` gives `headers.xAmzFunctionError`, and `invoke`, which gives the payload alone, throws nothing for it.
- A payload you hand to a call is printed as `hidden`, but the bytes a reply gives back print as any bytes: do not log them.
- The addresses of Amazon's partition in China and of its isolated regions: give `HTTP.Client.origin` an address of your own.
- Going through the pages of a list by itself: a reply holds `nextMarker`, which the next call takes.
- An `InvokeAsync` that Amazon has deprecated is offered as Amazon models it.
- A streamed request: Lambda takes a payload whole.

## Notice

`Tests/Fixtures/smithy.json` is Amazon's own model of the service, 99 operations, copied unchanged from [aws/api-models-aws](https://github.com/aws/api-models-aws/blob/2db75858fb106a3570a7f936172e785c7b2f12c1/models/lambda/service/2015-03-31/lambda-2015-03-31.json). It keeps its own licence, the Apache License 2.0 in `Tests/Fixtures/LICENSE`, with Amazon's notice in `Tests/Fixtures/NOTICE`; so does `Tests/Fixtures/openapi.json`, which [amazon-smithy](https://github.com/rule-codes/amazon-smithy) makes from it. The licences of this package cover only what we add. This package is independent of Amazon, which neither makes nor endorses it.

`swift run --traits Generator "Amazon Lambda Generator" generate` writes the description and the code again, and `coverage` in the place of `generate` lists what is missing.

`Amazon.Lambda.client(credential:region:now:over:)` signs each call. The calls start at `Amazon.Lambda.Path(api)`.
