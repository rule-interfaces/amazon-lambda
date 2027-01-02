# amazon-lambda

An unofficial interface for the Amazon API. Not affiliated with or endorsed by Amazon.

Amazon's Lambda (AWS Lambda) as a typed Swift interface.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/amazon-lambda", branch: "main")`
- `.product(name: "Amazon Lambda", package: "amazon-lambda")`
- `.product(name: "Amazon Lambda HTTP Client", package: "amazon-lambda")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Amazon Lambda Test Support", package: "amazon-lambda")`

Module `Async` here has the same name as the one of vapor/core; to use both, write:

`.product(name: "Async", package: "core", moduleAliases: ["Async": "VaporAsync"])`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `HTTP` here has the same name as the one of Zewo/zewo, and no alias is known to build both into one app.

Module `Path` here has the same name as the one of mxcl/path.swift; to use both, write:

`.product(name: "Path", package: "path.swift", moduleAliases: ["Path": "MXPath"])`

Module `Path` here has the same name as the one of mxcl/swift-sh, and no alias is known to build both into one app.

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Start

`swift run --traits Generator "Amazon Lambda Generator" generate` writes the description and the code again, and `coverage` in the place of `generate` lists what is missing.

`Amazon.Lambda.client(credential:region:now:over:)` signs each call. The calls start at `Amazon.Lambda.Path(api)`.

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

## Interface

### Amazon_Lambda

- `Amazon.Lambda.API` (typealias)
- `Amazon.Lambda.Path` (struct)
- `Amazon.Lambda.Path.AccountSettings` (struct)
- `Amazon.Lambda.Path.Callback` (struct)
- `Amazon.Lambda.Path.CapacityProvider` (struct)
- `Amazon.Lambda.Path.CapacityProvider.FunctionVersions` (struct)
- `Amazon.Lambda.Path.CapacityProviders` (struct)
- `Amazon.Lambda.Path.CodeSigningConfigArn` (struct)
- `Amazon.Lambda.Path.CodeSigningConfigArn.Functions` (struct)
- `Amazon.Lambda.Path.CodeSigningConfigs` (struct)
- `Amazon.Lambda.Path.DurableExecutionArn` (struct)
- `Amazon.Lambda.Path.DurableExecutionArn.History` (struct)
- `Amazon.Lambda.Path.DurableExecutionArn.State` (struct)
- `Amazon.Lambda.Path.DurableExecutionCallbacks` (struct)
- `Amazon.Lambda.Path.DurableExecutions` (struct)
- `Amazon.Lambda.Path.EventSourceMappings` (struct)
- `Amazon.Lambda.Path.Function` (struct)
- `Amazon.Lambda.Path.Function.Aliases` (struct)
- `Amazon.Lambda.Path.Function.Aliases.Item` (struct)
- `Amazon.Lambda.Path.Function.Code` (struct)
- `Amazon.Lambda.Path.Function.CodeSigningConfig` (struct)
- `Amazon.Lambda.Path.Function.Concurrency` (struct)
- `Amazon.Lambda.Path.Function.Configuration` (struct)
- `Amazon.Lambda.Path.Function.DurableExecutionJobs` (struct)
- `Amazon.Lambda.Path.Function.DurableExecutionJobs.Cancel` (struct)
- `Amazon.Lambda.Path.Function.DurableExecutionJobs.Job` (struct)
- `Amazon.Lambda.Path.Function.DurableExecutions` (struct)
- `Amazon.Lambda.Path.Function.DurableExecutions.Stop` (struct)
- `Amazon.Lambda.Path.Function.EventInvokeConfig` (struct)
- `Amazon.Lambda.Path.Function.EventInvokeConfig.List` (struct)
- `Amazon.Lambda.Path.Function.FunctionScalingConfig` (struct)
- `Amazon.Lambda.Path.Function.Policy` (struct)
- `Amazon.Lambda.Path.Function.ProvisionedConcurrency` (struct)
- `Amazon.Lambda.Path.Function.RecursionConfig` (struct)
- `Amazon.Lambda.Path.Function.RuntimeManagementConfig` (struct)
- `Amazon.Lambda.Path.Function.Statement` (struct)
- `Amazon.Lambda.Path.Function.Url` (struct)
- `Amazon.Lambda.Path.Function.Urls` (struct)
- `Amazon.Lambda.Path.Function.Versions` (struct)
- `Amazon.Lambda.Path.Functions` (struct)
- `Amazon.Lambda.Path.Layer` (struct)
- `Amazon.Lambda.Path.Layer.Version` (struct)
- `Amazon.Lambda.Path.Layer.Version.Policy` (struct)
- `Amazon.Lambda.Path.Layer.Version.Statement` (struct)
- `Amazon.Lambda.Path.Layer.Versions` (struct)
- `Amazon.Lambda.Path.Layers` (struct)
- `Amazon.Lambda.Path.Resource` (struct)
- `Amazon.Lambda.Path.ResourceArn` (struct)
- `Amazon.Lambda.Path.ResourcePolicy` (struct)
- `Amazon.Lambda.Path.Tags` (struct)
- `Amazon.Lambda.Path.Uuid` (struct)
- `AmazonLambdaContracts` (enum)
- `AmazonLambdaContracts.API` (struct)
- `AmazonLambdaContracts.API.AccountSettings` (struct)
- `AmazonLambdaContracts.API.AccountSettings.Interface` (protocol)
- `AmazonLambdaContracts.API.CapacityProviders` (struct)
- `AmazonLambdaContracts.API.CapacityProviders.FunctionVersions` (struct)
- `AmazonLambdaContracts.API.CapacityProviders.FunctionVersions.Interface` (protocol)
- `AmazonLambdaContracts.API.CapacityProviders.FunctionVersions.Request` (enum)
- `AmazonLambdaContracts.API.CapacityProviders.FunctionVersions.Request.ListFunctionVersionsByCapacityProviderQuery` (struct)
- `AmazonLambdaContracts.API.CapacityProviders.Interface` (protocol)
- `AmazonLambdaContracts.API.CapacityProviders.Request` (enum)
- `AmazonLambdaContracts.API.CapacityProviders.Request.CreateCapacityProvider` (struct)
- `AmazonLambdaContracts.API.CapacityProviders.Request.ListCapacityProvidersQuery` (struct)
- `AmazonLambdaContracts.API.CapacityProviders.Request.ListCapacityProvidersQuery.State` (enum)
- `AmazonLambdaContracts.API.CapacityProviders.Request.UpdateCapacityProvider` (struct)
- `AmazonLambdaContracts.API.CodeSigningConfigs` (struct)
- `AmazonLambdaContracts.API.CodeSigningConfigs.Functions` (struct)
- `AmazonLambdaContracts.API.CodeSigningConfigs.Functions.Interface` (protocol)
- `AmazonLambdaContracts.API.CodeSigningConfigs.Functions.Request` (enum)
- `AmazonLambdaContracts.API.CodeSigningConfigs.Functions.Request.ListFunctionsByCodeSigningConfigQuery` (struct)
- `AmazonLambdaContracts.API.CodeSigningConfigs.Interface` (protocol)
- `AmazonLambdaContracts.API.CodeSigningConfigs.Request` (enum)
- `AmazonLambdaContracts.API.CodeSigningConfigs.Request.CreateCodeSigningConfig` (struct)
- `AmazonLambdaContracts.API.CodeSigningConfigs.Request.ListCodeSigningConfigsQuery` (struct)
- `AmazonLambdaContracts.API.CodeSigningConfigs.Request.UpdateCodeSigningConfig` (struct)
- `AmazonLambdaContracts.API.DurableExecutionCallbacks` (struct)
- `AmazonLambdaContracts.API.DurableExecutionCallbacks.Interface` (protocol)
- `AmazonLambdaContracts.API.DurableExecutionCallbacks.Request` (enum)
- `AmazonLambdaContracts.API.DurableExecutionCallbacks.Request.SendDurableExecutionCallbackFailure` (struct)
- `AmazonLambdaContracts.API.DurableExecutions` (struct)
- `AmazonLambdaContracts.API.DurableExecutions.History` (struct)
- `AmazonLambdaContracts.API.DurableExecutions.History.Interface` (protocol)
- `AmazonLambdaContracts.API.DurableExecutions.History.Request` (enum)
- `AmazonLambdaContracts.API.DurableExecutions.History.Request.GetDurableExecutionHistoryQuery` (struct)
- `AmazonLambdaContracts.API.DurableExecutions.Interface` (protocol)
- `AmazonLambdaContracts.API.DurableExecutions.Request` (enum)
- `AmazonLambdaContracts.API.DurableExecutions.Request.CheckpointDurableExecution` (struct)
- `AmazonLambdaContracts.API.DurableExecutions.Request.GetDurableExecutionQuery` (struct)
- `AmazonLambdaContracts.API.DurableExecutions.Request.PauseDurableExecution` (struct)
- `AmazonLambdaContracts.API.DurableExecutions.Request.ResumeDurableExecution` (struct)
- `AmazonLambdaContracts.API.DurableExecutions.Request.StopDurableExecution` (struct)
- `AmazonLambdaContracts.API.DurableExecutions.State` (struct)
- `AmazonLambdaContracts.API.DurableExecutions.State.Interface` (protocol)
- `AmazonLambdaContracts.API.DurableExecutions.State.Request` (enum)
- `AmazonLambdaContracts.API.DurableExecutions.State.Request.GetDurableExecutionStateQuery` (struct)
- `AmazonLambdaContracts.API.EventSourceMappings` (struct)
- `AmazonLambdaContracts.API.EventSourceMappings.Interface` (protocol)
- `AmazonLambdaContracts.API.EventSourceMappings.Request` (enum)
- `AmazonLambdaContracts.API.EventSourceMappings.Request.CreateEventSourceMapping` (struct)
- `AmazonLambdaContracts.API.EventSourceMappings.Request.CreateEventSourceMapping.StartingPosition` (enum)
- `AmazonLambdaContracts.API.EventSourceMappings.Request.ListEventSourceMappingsQuery` (struct)
- `AmazonLambdaContracts.API.EventSourceMappings.Request.UpdateEventSourceMapping` (struct)
- `AmazonLambdaContracts.API.Functions` (struct)
- `AmazonLambdaContracts.API.Functions.Aliases` (struct)
- `AmazonLambdaContracts.API.Functions.Aliases.Interface` (protocol)
- `AmazonLambdaContracts.API.Functions.Aliases.Request` (enum)
- `AmazonLambdaContracts.API.Functions.Aliases.Request.CreateAlias` (struct)
- `AmazonLambdaContracts.API.Functions.Aliases.Request.ListAliasesQuery` (struct)
- `AmazonLambdaContracts.API.Functions.Aliases.Request.UpdateAlias` (struct)
- `AmazonLambdaContracts.API.Functions.Code` (struct)
- `AmazonLambdaContracts.API.Functions.Code.Interface` (protocol)
- `AmazonLambdaContracts.API.Functions.Code.Request` (enum)
- `AmazonLambdaContracts.API.Functions.Code.Request.UpdateFunctionCode` (struct)
- `AmazonLambdaContracts.API.Functions.Code.Request.UpdateFunctionCode.Architectures` (enum)
- `AmazonLambdaContracts.API.Functions.Code.Request.UpdateFunctionCode.S3ObjectStorageMode` (enum)
- `AmazonLambdaContracts.API.Functions.CodeSigningConfig` (struct)
- `AmazonLambdaContracts.API.Functions.CodeSigningConfig.Interface` (protocol)
- `AmazonLambdaContracts.API.Functions.CodeSigningConfig.Request` (enum)
- `AmazonLambdaContracts.API.Functions.CodeSigningConfig.Request.PutFunctionCodeSigningConfig` (struct)
- `AmazonLambdaContracts.API.Functions.Concurrency` (struct)
- `AmazonLambdaContracts.API.Functions.Concurrency.Interface` (protocol)
- `AmazonLambdaContracts.API.Functions.Concurrency.Request` (enum)
- `AmazonLambdaContracts.API.Functions.Concurrency.Request.PutFunctionConcurrency` (struct)
- `AmazonLambdaContracts.API.Functions.Configuration` (struct)
- `AmazonLambdaContracts.API.Functions.Configuration.Interface` (protocol)
- `AmazonLambdaContracts.API.Functions.Configuration.Request` (enum)
- `AmazonLambdaContracts.API.Functions.Configuration.Request.GetFunctionConfigurationQuery` (struct)
- `AmazonLambdaContracts.API.Functions.Configuration.Request.UpdateFunctionConfiguration` (struct)
- `AmazonLambdaContracts.API.Functions.Configuration.Request.UpdateFunctionConfiguration.Runtime` (enum)
- `AmazonLambdaContracts.API.Functions.DurableExecutionJobs` (struct)
- `AmazonLambdaContracts.API.Functions.DurableExecutionJobs.Cancel` (struct)
- `AmazonLambdaContracts.API.Functions.DurableExecutionJobs.Cancel.Interface` (protocol)
- `AmazonLambdaContracts.API.Functions.DurableExecutionJobs.Cancel.Request` (enum)
- `AmazonLambdaContracts.API.Functions.DurableExecutionJobs.Cancel.Request.CancelDurableExecutionJobQuery` (struct)
- `AmazonLambdaContracts.API.Functions.DurableExecutionJobs.Interface` (protocol)
- `AmazonLambdaContracts.API.Functions.DurableExecutionJobs.Job` (struct)
- `AmazonLambdaContracts.API.Functions.DurableExecutionJobs.Job.Interface` (protocol)
- `AmazonLambdaContracts.API.Functions.DurableExecutionJobs.Job.Request` (enum)
- `AmazonLambdaContracts.API.Functions.DurableExecutionJobs.Job.Request.GetDurableExecutionJobQuery` (struct)
- `AmazonLambdaContracts.API.Functions.DurableExecutionJobs.Request` (enum)
- `AmazonLambdaContracts.API.Functions.DurableExecutionJobs.Request.ListDurableExecutionJobsQuery` (struct)
- `AmazonLambdaContracts.API.Functions.DurableExecutionJobs.Request.ListDurableExecutionJobsQuery.JobStatuses` (enum)
- `AmazonLambdaContracts.API.Functions.DurableExecutions` (struct)
- `AmazonLambdaContracts.API.Functions.DurableExecutions.Interface` (protocol)
- `AmazonLambdaContracts.API.Functions.DurableExecutions.Request` (enum)
- `AmazonLambdaContracts.API.Functions.DurableExecutions.Request.ListDurableExecutionsByFunctionQuery` (struct)
- `AmazonLambdaContracts.API.Functions.DurableExecutions.Request.ListDurableExecutionsByFunctionQuery.Statuses` (enum)
- `AmazonLambdaContracts.API.Functions.DurableExecutions.Stop` (struct)
- `AmazonLambdaContracts.API.Functions.DurableExecutions.Stop.Interface` (protocol)
- `AmazonLambdaContracts.API.Functions.DurableExecutions.Stop.Request` (enum)
- `AmazonLambdaContracts.API.Functions.DurableExecutions.Stop.Request.StopDurableExecutionsByFunction` (struct)
- `AmazonLambdaContracts.API.Functions.DurableExecutions.Stop.Request.StopDurableExecutionsByFunction.ExecutionStatuses` (enum)
- `AmazonLambdaContracts.API.Functions.DurableExecutions.Stop.Request.StopDurableExecutionsByFunctionQuery` (struct)
- `AmazonLambdaContracts.API.Functions.EventInvokeConfig` (struct)
- `AmazonLambdaContracts.API.Functions.EventInvokeConfig.Interface` (protocol)
- `AmazonLambdaContracts.API.Functions.EventInvokeConfig.List` (struct)
- `AmazonLambdaContracts.API.Functions.EventInvokeConfig.List.Interface` (protocol)
- `AmazonLambdaContracts.API.Functions.EventInvokeConfig.List.Request` (enum)
- `AmazonLambdaContracts.API.Functions.EventInvokeConfig.List.Request.ListFunctionEventInvokeConfigsQuery` (struct)
- `AmazonLambdaContracts.API.Functions.EventInvokeConfig.Request` (enum)
- `AmazonLambdaContracts.API.Functions.EventInvokeConfig.Request.DeleteFunctionEventInvokeConfigQuery` (struct)
- `AmazonLambdaContracts.API.Functions.EventInvokeConfig.Request.GetFunctionEventInvokeConfigQuery` (struct)
- `AmazonLambdaContracts.API.Functions.EventInvokeConfig.Request.PutFunctionEventInvokeConfig` (struct)
- `AmazonLambdaContracts.API.Functions.EventInvokeConfig.Request.PutFunctionEventInvokeConfigQuery` (struct)
- `AmazonLambdaContracts.API.Functions.EventInvokeConfig.Request.UpdateFunctionEventInvokeConfig` (struct)
- `AmazonLambdaContracts.API.Functions.EventInvokeConfig.Request.UpdateFunctionEventInvokeConfigQuery` (struct)
- `AmazonLambdaContracts.API.Functions.FunctionScalingConfig` (struct)
- `AmazonLambdaContracts.API.Functions.FunctionScalingConfig.Interface` (protocol)
- `AmazonLambdaContracts.API.Functions.FunctionScalingConfig.Request` (enum)
- `AmazonLambdaContracts.API.Functions.FunctionScalingConfig.Request.GetFunctionScalingConfigQuery` (struct)
- `AmazonLambdaContracts.API.Functions.FunctionScalingConfig.Request.PutFunctionScalingConfig` (struct)
- `AmazonLambdaContracts.API.Functions.FunctionScalingConfig.Request.PutFunctionScalingConfigQuery` (struct)
- `AmazonLambdaContracts.API.Functions.Interface` (protocol)
- `AmazonLambdaContracts.API.Functions.InvokeWithResponseStream.Part` (typealias)
- `AmazonLambdaContracts.API.Functions.Policy` (struct)
- `AmazonLambdaContracts.API.Functions.Policy.Interface` (protocol)
- `AmazonLambdaContracts.API.Functions.Policy.Request` (enum)
- `AmazonLambdaContracts.API.Functions.Policy.Request.AddPermission` (struct)
- `AmazonLambdaContracts.API.Functions.Policy.Request.AddPermission.FunctionUrlAuthType` (enum)
- `AmazonLambdaContracts.API.Functions.Policy.Request.AddPermissionQuery` (struct)
- `AmazonLambdaContracts.API.Functions.Policy.Request.GetPolicyQuery` (struct)
- `AmazonLambdaContracts.API.Functions.Policy.Request.RemovePermissionQuery` (struct)
- `AmazonLambdaContracts.API.Functions.ProvisionedConcurrency` (struct)
- `AmazonLambdaContracts.API.Functions.ProvisionedConcurrency.Interface` (protocol)
- `AmazonLambdaContracts.API.Functions.ProvisionedConcurrency.Request` (enum)
- `AmazonLambdaContracts.API.Functions.ProvisionedConcurrency.Request.DeleteProvisionedConcurrencyConfigQuery` (struct)
- `AmazonLambdaContracts.API.Functions.ProvisionedConcurrency.Request.GetProvisionedConcurrencyConfigQuery` (struct)
- `AmazonLambdaContracts.API.Functions.ProvisionedConcurrency.Request.ListProvisionedConcurrencyConfigsQuery` (struct)
- `AmazonLambdaContracts.API.Functions.ProvisionedConcurrency.Request.PutProvisionedConcurrencyConfig` (struct)
- `AmazonLambdaContracts.API.Functions.ProvisionedConcurrency.Request.PutProvisionedConcurrencyConfigQuery` (struct)
- `AmazonLambdaContracts.API.Functions.RecursionConfig` (struct)
- `AmazonLambdaContracts.API.Functions.RecursionConfig.Interface` (protocol)
- `AmazonLambdaContracts.API.Functions.RecursionConfig.Request` (enum)
- `AmazonLambdaContracts.API.Functions.RecursionConfig.Request.PutFunctionRecursionConfig` (struct)
- `AmazonLambdaContracts.API.Functions.RecursionConfig.Request.PutFunctionRecursionConfig.RecursiveLoop` (enum)
- `AmazonLambdaContracts.API.Functions.Reply` (enum)
- `AmazonLambdaContracts.API.Functions.Reply.InvokeHeaders` (struct)
- `AmazonLambdaContracts.API.Functions.Reply.InvokeHeaders.Values` (struct)
- `AmazonLambdaContracts.API.Functions.Reply.InvokeWithResponseStreamHeaders` (struct)
- `AmazonLambdaContracts.API.Functions.Reply.InvokeWithResponseStreamHeaders.Values` (struct)
- `AmazonLambdaContracts.API.Functions.Request` (enum)
- `AmazonLambdaContracts.API.Functions.Request.CreateFunction` (struct)
- `AmazonLambdaContracts.API.Functions.Request.CreateFunction.Architectures` (enum)
- `AmazonLambdaContracts.API.Functions.Request.CreateFunction.PackageType` (enum)
- `AmazonLambdaContracts.API.Functions.Request.CreateFunction.Runtime` (enum)
- `AmazonLambdaContracts.API.Functions.Request.DeleteFunctionQuery` (struct)
- `AmazonLambdaContracts.API.Functions.Request.GetFunctionQuery` (struct)
- `AmazonLambdaContracts.API.Functions.Request.InvokeHeaders` (struct)
- `AmazonLambdaContracts.API.Functions.Request.InvokeHeaders.Values` (struct)
- `AmazonLambdaContracts.API.Functions.Request.InvokeHeaders.Values.XAmzInvocationType` (enum)
- `AmazonLambdaContracts.API.Functions.Request.InvokeHeaders.Values.XAmzLogType` (enum)
- `AmazonLambdaContracts.API.Functions.Request.InvokeQuery` (struct)
- `AmazonLambdaContracts.API.Functions.Request.InvokeWithResponseStreamHeaders` (struct)
- `AmazonLambdaContracts.API.Functions.Request.InvokeWithResponseStreamHeaders.Values` (struct)
- `AmazonLambdaContracts.API.Functions.Request.InvokeWithResponseStreamHeaders.Values.XAmzInvocationType` (enum)
- `AmazonLambdaContracts.API.Functions.Request.InvokeWithResponseStreamHeaders.Values.XAmzLogType` (enum)
- `AmazonLambdaContracts.API.Functions.Request.InvokeWithResponseStreamQuery` (struct)
- `AmazonLambdaContracts.API.Functions.Request.ListFunctionsQuery` (struct)
- `AmazonLambdaContracts.API.Functions.RuntimeManagementConfig` (struct)
- `AmazonLambdaContracts.API.Functions.RuntimeManagementConfig.Interface` (protocol)
- `AmazonLambdaContracts.API.Functions.RuntimeManagementConfig.Request` (enum)
- `AmazonLambdaContracts.API.Functions.RuntimeManagementConfig.Request.GetRuntimeManagementConfigQuery` (struct)
- `AmazonLambdaContracts.API.Functions.RuntimeManagementConfig.Request.PutRuntimeManagementConfig` (struct)
- `AmazonLambdaContracts.API.Functions.RuntimeManagementConfig.Request.PutRuntimeManagementConfig.UpdateRuntimeOn` (enum)
- `AmazonLambdaContracts.API.Functions.RuntimeManagementConfig.Request.PutRuntimeManagementConfigQuery` (struct)
- `AmazonLambdaContracts.API.Functions.Url` (struct)
- `AmazonLambdaContracts.API.Functions.Url.Interface` (protocol)
- `AmazonLambdaContracts.API.Functions.Url.Request` (enum)
- `AmazonLambdaContracts.API.Functions.Url.Request.CreateFunctionUrlConfig` (struct)
- `AmazonLambdaContracts.API.Functions.Url.Request.CreateFunctionUrlConfig.AuthType` (enum)
- `AmazonLambdaContracts.API.Functions.Url.Request.CreateFunctionUrlConfig.InvokeMode` (enum)
- `AmazonLambdaContracts.API.Functions.Url.Request.CreateFunctionUrlConfigQuery` (struct)
- `AmazonLambdaContracts.API.Functions.Url.Request.DeleteFunctionUrlConfigQuery` (struct)
- `AmazonLambdaContracts.API.Functions.Url.Request.GetFunctionUrlConfigQuery` (struct)
- `AmazonLambdaContracts.API.Functions.Url.Request.UpdateFunctionUrlConfig` (struct)
- `AmazonLambdaContracts.API.Functions.Url.Request.UpdateFunctionUrlConfig.AuthType` (enum)
- `AmazonLambdaContracts.API.Functions.Url.Request.UpdateFunctionUrlConfig.InvokeMode` (enum)
- `AmazonLambdaContracts.API.Functions.Url.Request.UpdateFunctionUrlConfigQuery` (struct)
- `AmazonLambdaContracts.API.Functions.Urls` (struct)
- `AmazonLambdaContracts.API.Functions.Urls.Interface` (protocol)
- `AmazonLambdaContracts.API.Functions.Urls.Request` (enum)
- `AmazonLambdaContracts.API.Functions.Urls.Request.ListFunctionUrlConfigsQuery` (struct)
- `AmazonLambdaContracts.API.Functions.Versions` (struct)
- `AmazonLambdaContracts.API.Functions.Versions.Interface` (protocol)
- `AmazonLambdaContracts.API.Functions.Versions.Request` (enum)
- `AmazonLambdaContracts.API.Functions.Versions.Request.ListVersionsByFunctionQuery` (struct)
- `AmazonLambdaContracts.API.Functions.Versions.Request.PublishVersion` (struct)
- `AmazonLambdaContracts.API.Interface` (protocol)
- `AmazonLambdaContracts.API.Layers` (struct)
- `AmazonLambdaContracts.API.Layers.Interface` (protocol)
- `AmazonLambdaContracts.API.Layers.Request` (enum)
- `AmazonLambdaContracts.API.Layers.Request.CreateLayer` (struct)
- `AmazonLambdaContracts.API.Layers.Request.GetLayerVersionByArnQuery` (struct)
- `AmazonLambdaContracts.API.Layers.Request.ListLayersQuery` (struct)
- `AmazonLambdaContracts.API.Layers.Request.ListLayersQuery.CompatibleArchitecture` (enum)
- `AmazonLambdaContracts.API.Layers.Request.ListLayersQuery.CompatibleRuntime` (enum)
- `AmazonLambdaContracts.API.Layers.Request.ListLayersQuery.States` (enum)
- `AmazonLambdaContracts.API.Layers.Request.UpdateLayer` (struct)
- `AmazonLambdaContracts.API.Layers.Versions` (struct)
- `AmazonLambdaContracts.API.Layers.Versions.Interface` (protocol)
- `AmazonLambdaContracts.API.Layers.Versions.Policy` (struct)
- `AmazonLambdaContracts.API.Layers.Versions.Policy.Interface` (protocol)
- `AmazonLambdaContracts.API.Layers.Versions.Policy.Request` (enum)
- `AmazonLambdaContracts.API.Layers.Versions.Policy.Request.AddLayerVersionPermission` (struct)
- `AmazonLambdaContracts.API.Layers.Versions.Policy.Request.AddLayerVersionPermissionQuery` (struct)
- `AmazonLambdaContracts.API.Layers.Versions.Policy.Request.RemoveLayerVersionPermissionQuery` (struct)
- `AmazonLambdaContracts.API.Layers.Versions.Request` (enum)
- `AmazonLambdaContracts.API.Layers.Versions.Request.ListLayerVersionsQuery` (struct)
- `AmazonLambdaContracts.API.Layers.Versions.Request.ListLayerVersionsQuery.CompatibleArchitecture` (enum)
- `AmazonLambdaContracts.API.Layers.Versions.Request.ListLayerVersionsQuery.CompatibleRuntime` (enum)
- `AmazonLambdaContracts.API.Layers.Versions.Request.PublishLayerVersion` (struct)
- `AmazonLambdaContracts.API.Layers.Versions.Request.PublishLayerVersion.CompatibleArchitectures` (enum)
- `AmazonLambdaContracts.API.Layers.Versions.Request.PublishLayerVersion.CompatibleRuntimes` (enum)
- `AmazonLambdaContracts.API.ResourcePolicy` (struct)
- `AmazonLambdaContracts.API.ResourcePolicy.Interface` (protocol)
- `AmazonLambdaContracts.API.ResourcePolicy.Request` (enum)
- `AmazonLambdaContracts.API.ResourcePolicy.Request.DeleteResourcePolicyQuery` (struct)
- `AmazonLambdaContracts.API.ResourcePolicy.Request.PutResourcePolicy` (struct)
- `AmazonLambdaContracts.API.Tags` (struct)
- `AmazonLambdaContracts.API.Tags.Interface` (protocol)
- `AmazonLambdaContracts.API.Tags.Request` (enum)
- `AmazonLambdaContracts.API.Tags.Request.TagResource` (struct)
- `AmazonLambdaContracts.API.Tags.Request.UntagResourceQuery` (struct)

### Amazon_Lambda_Test_Support

- `AmazonLambdaContracts.API.Laws` (enum)

### Amazon_Lambda_Types

- `Amazon.Lambda` (enum)
- `Amazon.Lambda.AcceleratorConfig` (struct)
- `Amazon.Lambda.AccountLimit` (struct)
- `Amazon.Lambda.AccountUsage` (struct)
- `Amazon.Lambda.AddLayerVersionPermissionResponse` (struct)
- `Amazon.Lambda.AddPermissionResponse` (struct)
- `Amazon.Lambda.AliasConfiguration` (struct)
- `Amazon.Lambda.AliasRoutingConfiguration` (struct)
- `Amazon.Lambda.AllowedPublishers` (struct)
- `Amazon.Lambda.Alternatives` (struct)
- `Amazon.Lambda.Alternatives.Buffer` (typealias)
- `Amazon.Lambda.Alternatives.Failure` (typealias)
- `Amazon.Lambda.Alternatives.Input` (typealias)
- `Amazon.Lambda.AmazonManagedKafkaEventSourceConfig` (struct)
- `Amazon.Lambda.CallbackDetails` (struct)
- `Amazon.Lambda.CallbackFailedDetails` (struct)
- `Amazon.Lambda.CallbackOptions` (struct)
- `Amazon.Lambda.CallbackStartedDetails` (struct)
- `Amazon.Lambda.CallbackSucceededDetails` (struct)
- `Amazon.Lambda.CallbackTimedOutDetails` (struct)
- `Amazon.Lambda.CancelDurableExecutionJobResponse` (struct)
- `Amazon.Lambda.CancelDurableExecutionJobResponse.JobStatus` (enum)
- `Amazon.Lambda.CancelDurableExecutionJobResponse.JobType` (enum)
- `Amazon.Lambda.CapacityProvider` (struct)
- `Amazon.Lambda.CapacityProvider.State` (enum)
- `Amazon.Lambda.CapacityProviderConfig` (struct)
- `Amazon.Lambda.CapacityProviderLoggingConfig` (struct)
- `Amazon.Lambda.CapacityProviderLoggingConfig.SystemLogLevel` (enum)
- `Amazon.Lambda.CapacityProviderPermissionsConfig` (struct)
- `Amazon.Lambda.CapacityProviderScalingConfig` (struct)
- `Amazon.Lambda.CapacityProviderScalingConfig.ScalingMode` (enum)
- `Amazon.Lambda.CapacityProviderTelemetryConfig` (struct)
- `Amazon.Lambda.CapacityProviderVpcConfig` (struct)
- `Amazon.Lambda.ChainedInvokeDetails` (struct)
- `Amazon.Lambda.ChainedInvokeFailedDetails` (struct)
- `Amazon.Lambda.ChainedInvokeOptions` (struct)
- `Amazon.Lambda.ChainedInvokeStartedDetails` (struct)
- `Amazon.Lambda.ChainedInvokeStoppedDetails` (struct)
- `Amazon.Lambda.ChainedInvokeSucceededDetails` (struct)
- `Amazon.Lambda.ChainedInvokeTimedOutDetails` (struct)
- `Amazon.Lambda.CheckpointDurableExecutionResponse` (struct)
- `Amazon.Lambda.CheckpointUpdatedExecutionState` (struct)
- `Amazon.Lambda.CodeSigningConfig` (struct)
- `Amazon.Lambda.CodeSigningPolicies` (struct)
- `Amazon.Lambda.CodeSigningPolicies.UntrustedArtifactOnDeployment` (enum)
- `Amazon.Lambda.Concurrency` (struct)
- `Amazon.Lambda.ContextDetails` (struct)
- `Amazon.Lambda.ContextFailedDetails` (struct)
- `Amazon.Lambda.ContextOptions` (struct)
- `Amazon.Lambda.ContextSucceededDetails` (struct)
- `Amazon.Lambda.Cors` (struct)
- `Amazon.Lambda.CreateCapacityProviderResponse` (struct)
- `Amazon.Lambda.CreateCodeSigningConfigResponse` (struct)
- `Amazon.Lambda.CreateFunctionUrlConfigResponse` (struct)
- `Amazon.Lambda.CreateFunctionUrlConfigResponse.AuthType` (enum)
- `Amazon.Lambda.CreateFunctionUrlConfigResponse.InvokeMode` (enum)
- `Amazon.Lambda.CreateLayerResponse` (struct)
- `Amazon.Lambda.CreateLayerResponse.LastUpdateStatus` (enum)
- `Amazon.Lambda.CreateLayerResponse.State` (enum)
- `Amazon.Lambda.DeadLetterConfig` (struct)
- `Amazon.Lambda.DeleteCapacityProviderResponse` (struct)
- `Amazon.Lambda.DeleteDurableExecutionResponse` (struct)
- `Amazon.Lambda.DeleteLayerResponse` (struct)
- `Amazon.Lambda.DeleteLayerResponse.State` (enum)
- `Amazon.Lambda.DestinationConfig` (struct)
- `Amazon.Lambda.DocumentDBEventSourceConfig` (struct)
- `Amazon.Lambda.DocumentDBEventSourceConfig.FullDocument` (enum)
- `Amazon.Lambda.DurableConfig` (struct)
- `Amazon.Lambda.DurableExecutionJob` (struct)
- `Amazon.Lambda.DurableExecutionJob.JobStatus` (enum)
- `Amazon.Lambda.DurableExecutionJob.JobType` (enum)
- `Amazon.Lambda.Environment` (struct)
- `Amazon.Lambda.EnvironmentError` (struct)
- `Amazon.Lambda.EnvironmentResponse` (struct)
- `Amazon.Lambda.EphemeralStorage` (struct)
- `Amazon.Lambda.ErrorObject` (struct)
- `Amazon.Lambda.Event` (struct)
- `Amazon.Lambda.Event.EventType` (enum)
- `Amazon.Lambda.EventError` (struct)
- `Amazon.Lambda.EventInput` (struct)
- `Amazon.Lambda.EventPauseReason` (struct)
- `Amazon.Lambda.EventResult` (struct)
- `Amazon.Lambda.EventResumeReason` (struct)
- `Amazon.Lambda.EventSourceMappingConfiguration` (struct)
- `Amazon.Lambda.EventSourceMappingConfiguration.StartingPosition` (enum)
- `Amazon.Lambda.EventSourceMappingLoggingConfig` (struct)
- `Amazon.Lambda.EventSourceMappingLoggingConfig.SystemLogLevel` (enum)
- `Amazon.Lambda.EventSourceMappingMetricsConfig` (struct)
- `Amazon.Lambda.EventSourceMappingMetricsConfig.Metrics` (enum)
- `Amazon.Lambda.Execution` (struct)
- `Amazon.Lambda.Execution.Status` (enum)
- `Amazon.Lambda.ExecutionDetails` (struct)
- `Amazon.Lambda.ExecutionFailedDetails` (struct)
- `Amazon.Lambda.ExecutionPausedDetails` (struct)
- `Amazon.Lambda.ExecutionResumedDetails` (struct)
- `Amazon.Lambda.ExecutionStartedDetails` (struct)
- `Amazon.Lambda.ExecutionStoppedDetails` (struct)
- `Amazon.Lambda.ExecutionSucceededDetails` (struct)
- `Amazon.Lambda.ExecutionTimedOutDetails` (struct)
- `Amazon.Lambda.Failure` (enum)
- `Amazon.Lambda.Failure.Reason` (struct)
- `Amazon.Lambda.Failure.Refusal` (struct)
- `Amazon.Lambda.Failure.Refusal.Body` (typealias)
- `Amazon.Lambda.Failure.Refusal.Buffer` (typealias)
- `Amazon.Lambda.Failure.Refusal.Failure` (typealias)
- `Amazon.Lambda.Failure.Refusal.Input` (typealias)
- `Amazon.Lambda.Failure.Refusal.Output` (typealias)
- `Amazon.Lambda.FileSystemConfig` (struct)
- `Amazon.Lambda.Filter` (struct)
- `Amazon.Lambda.FilterCriteria` (struct)
- `Amazon.Lambda.FilterCriteriaError` (struct)
- `Amazon.Lambda.FunctionCode` (struct)
- `Amazon.Lambda.FunctionCode.S3ObjectStorageMode` (enum)
- `Amazon.Lambda.FunctionCodeLocation` (struct)
- `Amazon.Lambda.FunctionCodeLocationError` (struct)
- `Amazon.Lambda.FunctionConfiguration` (struct)
- `Amazon.Lambda.FunctionConfiguration.Architectures` (enum)
- `Amazon.Lambda.FunctionConfiguration.LastUpdateStatus` (enum)
- `Amazon.Lambda.FunctionConfiguration.LastUpdateStatusReasonCode` (enum)
- `Amazon.Lambda.FunctionConfiguration.PackageType` (enum)
- `Amazon.Lambda.FunctionConfiguration.Runtime` (enum)
- `Amazon.Lambda.FunctionConfiguration.State` (enum)
- `Amazon.Lambda.FunctionConfiguration.StateReasonCode` (enum)
- `Amazon.Lambda.FunctionEventInvokeConfig` (struct)
- `Amazon.Lambda.FunctionRuntimeConfig` (struct)
- `Amazon.Lambda.FunctionScalingConfig` (struct)
- `Amazon.Lambda.FunctionUrlConfig` (struct)
- `Amazon.Lambda.FunctionUrlConfig.AuthType` (enum)
- `Amazon.Lambda.FunctionUrlConfig.InvokeMode` (enum)
- `Amazon.Lambda.FunctionVersionsByCapacityProviderListItem` (struct)
- `Amazon.Lambda.FunctionVersionsByCapacityProviderListItem.State` (enum)
- `Amazon.Lambda.GetAccountSettingsResponse` (struct)
- `Amazon.Lambda.GetCapacityProviderResponse` (struct)
- `Amazon.Lambda.GetCodeSigningConfigResponse` (struct)
- `Amazon.Lambda.GetDurableExecutionHistoryResponse` (struct)
- `Amazon.Lambda.GetDurableExecutionJobResponse` (struct)
- `Amazon.Lambda.GetDurableExecutionJobResponse.JobStatus` (enum)
- `Amazon.Lambda.GetDurableExecutionJobResponse.JobType` (enum)
- `Amazon.Lambda.GetDurableExecutionResponse` (struct)
- `Amazon.Lambda.GetDurableExecutionResponse.Status` (enum)
- `Amazon.Lambda.GetDurableExecutionStateResponse` (struct)
- `Amazon.Lambda.GetFunctionCodeSigningConfigResponse` (struct)
- `Amazon.Lambda.GetFunctionConcurrencyResponse` (struct)
- `Amazon.Lambda.GetFunctionRecursionConfigResponse` (struct)
- `Amazon.Lambda.GetFunctionRecursionConfigResponse.RecursiveLoop` (enum)
- `Amazon.Lambda.GetFunctionResponse` (struct)
- `Amazon.Lambda.GetFunctionScalingConfigResponse` (struct)
- `Amazon.Lambda.GetFunctionUrlConfigResponse` (struct)
- `Amazon.Lambda.GetFunctionUrlConfigResponse.AuthType` (enum)
- `Amazon.Lambda.GetFunctionUrlConfigResponse.InvokeMode` (enum)
- `Amazon.Lambda.GetLayerResponse` (struct)
- `Amazon.Lambda.GetLayerResponse.LastUpdateStatus` (enum)
- `Amazon.Lambda.GetLayerResponse.State` (enum)
- `Amazon.Lambda.GetLayerVersionPolicyResponse` (struct)
- `Amazon.Lambda.GetLayerVersionResponse` (struct)
- `Amazon.Lambda.GetLayerVersionResponse.CompatibleArchitectures` (enum)
- `Amazon.Lambda.GetLayerVersionResponse.CompatibleRuntimes` (enum)
- `Amazon.Lambda.GetPolicyResponse` (struct)
- `Amazon.Lambda.GetProvisionedConcurrencyConfigResponse` (struct)
- `Amazon.Lambda.GetProvisionedConcurrencyConfigResponse.Status` (enum)
- `Amazon.Lambda.GetResourcePolicyResponse` (struct)
- `Amazon.Lambda.GetRuntimeManagementConfigResponse` (struct)
- `Amazon.Lambda.GetRuntimeManagementConfigResponse.UpdateRuntimeOn` (enum)
- `Amazon.Lambda.ImageConfig` (struct)
- `Amazon.Lambda.ImageConfigError` (struct)
- `Amazon.Lambda.ImageConfigResponse` (struct)
- `Amazon.Lambda.InstanceRequirements` (struct)
- `Amazon.Lambda.InstanceRequirements.Architectures` (enum)
- `Amazon.Lambda.InvocationCompletedDetails` (struct)
- `Amazon.Lambda.InvokeResponseStreamUpdate` (struct)
- `Amazon.Lambda.InvokeWithResponseStreamCompleteEvent` (struct)
- `Amazon.Lambda.InvokeWithResponseStreamResponseEvent` (enum)
- `Amazon.Lambda.KafkaSchemaRegistryAccessConfig` (struct)
- `Amazon.Lambda.KafkaSchemaRegistryAccessConfig.TypeValue` (enum)
- `Amazon.Lambda.KafkaSchemaRegistryConfig` (struct)
- `Amazon.Lambda.KafkaSchemaRegistryConfig.EventRecordFormat` (enum)
- `Amazon.Lambda.KafkaSchemaValidationConfig` (struct)
- `Amazon.Lambda.KafkaSchemaValidationConfig.Attribute` (enum)
- `Amazon.Lambda.LambdaManagedInstancesCapacityProviderConfig` (struct)
- `Amazon.Lambda.Layer` (struct)
- `Amazon.Lambda.LayerVersionContentInput` (struct)
- `Amazon.Lambda.LayerVersionContentInput.S3ObjectStorageMode` (enum)
- `Amazon.Lambda.LayerVersionContentOutput` (struct)
- `Amazon.Lambda.LayerVersionsListItem` (struct)
- `Amazon.Lambda.LayerVersionsListItem.CompatibleArchitectures` (enum)
- `Amazon.Lambda.LayerVersionsListItem.CompatibleRuntimes` (enum)
- `Amazon.Lambda.LayersListItem` (struct)
- `Amazon.Lambda.LayersListItem.State` (enum)
- `Amazon.Lambda.ListAliasesResponse` (struct)
- `Amazon.Lambda.ListCapacityProvidersResponse` (struct)
- `Amazon.Lambda.ListCodeSigningConfigsResponse` (struct)
- `Amazon.Lambda.ListDurableExecutionJobsResponse` (struct)
- `Amazon.Lambda.ListDurableExecutionsByFunctionResponse` (struct)
- `Amazon.Lambda.ListEventSourceMappingsResponse` (struct)
- `Amazon.Lambda.ListFunctionEventInvokeConfigsResponse` (struct)
- `Amazon.Lambda.ListFunctionUrlConfigsResponse` (struct)
- `Amazon.Lambda.ListFunctionVersionsByCapacityProviderResponse` (struct)
- `Amazon.Lambda.ListFunctionsByCodeSigningConfigResponse` (struct)
- `Amazon.Lambda.ListFunctionsResponse` (struct)
- `Amazon.Lambda.ListLayerVersionsResponse` (struct)
- `Amazon.Lambda.ListLayersResponse` (struct)
- `Amazon.Lambda.ListProvisionedConcurrencyConfigsResponse` (struct)
- `Amazon.Lambda.ListTagsResponse` (struct)
- `Amazon.Lambda.ListVersionsByFunctionResponse` (struct)
- `Amazon.Lambda.LoggingConfig` (struct)
- `Amazon.Lambda.LoggingConfig.ApplicationLogLevel` (enum)
- `Amazon.Lambda.LoggingConfig.LogFormat` (enum)
- `Amazon.Lambda.LoggingConfig.SystemLogLevel` (enum)
- `Amazon.Lambda.OnFailure` (struct)
- `Amazon.Lambda.OnSuccess` (struct)
- `Amazon.Lambda.Operation` (struct)
- `Amazon.Lambda.Operation.Status` (enum)
- `Amazon.Lambda.Operation.TypeValue` (enum)
- `Amazon.Lambda.OperationUpdate` (struct)
- `Amazon.Lambda.OperationUpdate.Action` (enum)
- `Amazon.Lambda.OperationUpdate.TypeValue` (enum)
- `Amazon.Lambda.PauseDetails` (struct)
- `Amazon.Lambda.PropagateTags` (struct)
- `Amazon.Lambda.PropagateTags.Mode` (enum)
- `Amazon.Lambda.ProvisionedConcurrencyConfigListItem` (struct)
- `Amazon.Lambda.ProvisionedConcurrencyConfigListItem.Status` (enum)
- `Amazon.Lambda.ProvisionedPollerConfig` (struct)
- `Amazon.Lambda.PublishLayerVersionResponse` (struct)
- `Amazon.Lambda.PublishLayerVersionResponse.CompatibleArchitectures` (enum)
- `Amazon.Lambda.PublishLayerVersionResponse.CompatibleRuntimes` (enum)
- `Amazon.Lambda.PutFunctionCodeSigningConfigResponse` (struct)
- `Amazon.Lambda.PutFunctionRecursionConfigResponse` (struct)
- `Amazon.Lambda.PutFunctionRecursionConfigResponse.RecursiveLoop` (enum)
- `Amazon.Lambda.PutFunctionScalingConfigResponse` (struct)
- `Amazon.Lambda.PutFunctionScalingConfigResponse.FunctionState` (enum)
- `Amazon.Lambda.PutProvisionedConcurrencyConfigResponse` (struct)
- `Amazon.Lambda.PutProvisionedConcurrencyConfigResponse.Status` (enum)
- `Amazon.Lambda.PutResourcePolicyResponse` (struct)
- `Amazon.Lambda.PutRuntimeManagementConfigResponse` (struct)
- `Amazon.Lambda.PutRuntimeManagementConfigResponse.UpdateRuntimeOn` (enum)
- `Amazon.Lambda.ResolvedS3Object` (struct)
- `Amazon.Lambda.RetryDetails` (struct)
- `Amazon.Lambda.RuntimeVersionConfig` (struct)
- `Amazon.Lambda.RuntimeVersionError` (struct)
- `Amazon.Lambda.S3FilesConfig` (struct)
- `Amazon.Lambda.S3FilesConfig.DirectS3Read` (enum)
- `Amazon.Lambda.ScalingConfig` (struct)
- `Amazon.Lambda.SelfManagedEventSource` (struct)
- `Amazon.Lambda.SelfManagedKafkaEventSourceConfig` (struct)
- `Amazon.Lambda.SelfManagedKafkaEventSourceConfig.ConsumptionMode` (enum)
- `Amazon.Lambda.SnapStart` (struct)
- `Amazon.Lambda.SnapStart.ApplyOn` (enum)
- `Amazon.Lambda.SnapStartResponse` (struct)
- `Amazon.Lambda.SnapStartResponse.ApplyOn` (enum)
- `Amazon.Lambda.SnapStartResponse.OptimizationStatus` (enum)
- `Amazon.Lambda.SourceAccessConfiguration` (struct)
- `Amazon.Lambda.SourceAccessConfiguration.TypeValue` (enum)
- `Amazon.Lambda.StepDetails` (struct)
- `Amazon.Lambda.StepFailedDetails` (struct)
- `Amazon.Lambda.StepOptions` (struct)
- `Amazon.Lambda.StepSucceededDetails` (struct)
- `Amazon.Lambda.StopDurableExecutionResponse` (struct)
- `Amazon.Lambda.StopDurableExecutionsByFunctionDetails` (struct)
- `Amazon.Lambda.StopDurableExecutionsByFunctionDetails.ExecutionStatuses` (enum)
- `Amazon.Lambda.StopDurableExecutionsByFunctionResponse` (struct)
- `Amazon.Lambda.StopDurableExecutionsByFunctionResponse.JobStatus` (enum)
- `Amazon.Lambda.StopDurableExecutionsByFunctionResponse.JobType` (enum)
- `Amazon.Lambda.TagsError` (struct)
- `Amazon.Lambda.TargetTrackingScalingPolicy` (struct)
- `Amazon.Lambda.TargetTrackingScalingPolicy.PredefinedMetricType` (enum)
- `Amazon.Lambda.TenancyConfig` (struct)
- `Amazon.Lambda.TenancyConfig.TenantIsolationMode` (enum)
- `Amazon.Lambda.TraceHeader` (struct)
- `Amazon.Lambda.TracingConfig` (struct)
- `Amazon.Lambda.TracingConfig.Mode` (enum)
- `Amazon.Lambda.TracingConfigResponse` (struct)
- `Amazon.Lambda.TracingConfigResponse.Mode` (enum)
- `Amazon.Lambda.UpdateCapacityProviderResponse` (struct)
- `Amazon.Lambda.UpdateCodeSigningConfigResponse` (struct)
- `Amazon.Lambda.UpdateFunctionUrlConfigResponse` (struct)
- `Amazon.Lambda.UpdateFunctionUrlConfigResponse.AuthType` (enum)
- `Amazon.Lambda.UpdateFunctionUrlConfigResponse.InvokeMode` (enum)
- `Amazon.Lambda.UpdateLayerResponse` (struct)
- `Amazon.Lambda.UpdateLayerResponse.LastUpdateStatus` (enum)
- `Amazon.Lambda.UpdateLayerResponse.State` (enum)
- `Amazon.Lambda.VpcConfig` (struct)
- `Amazon.Lambda.VpcConfigResponse` (struct)
- `Amazon.Lambda.WaitCancelledDetails` (struct)
- `Amazon.Lambda.WaitDetails` (struct)
- `Amazon.Lambda.WaitOptions` (struct)
- `Amazon.Lambda.WaitStartedDetails` (struct)
- `Amazon.Lambda.WaitSucceededDetails` (struct)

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

`Tests/Fixtures/smithy.json` is Amazon's own model of the service, copied unchanged from [aws/api-models-aws](https://github.com/aws/api-models-aws/blob/main/models/lambda/service/2015-03-31/lambda-2015-03-31.json). The [weekly update](.github/workflows/update.yml) copies it again. It keeps its own licence, the Apache License 2.0 in `Tests/Fixtures/LICENSE`, with Amazon's notice in `Tests/Fixtures/NOTICE`; so does `Tests/Fixtures/openapi.json`, which [amazon-smithy](https://github.com/rule-codes/amazon-smithy) makes from it. The licences of this package cover only what we add. This package is independent of Amazon, which neither makes nor endorses it.
