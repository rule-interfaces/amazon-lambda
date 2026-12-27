#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_Lambda
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AmazonLambdaContracts.API.Layers.Versions.Policy.GetLayerVersionPolicy.route", expected: 4) {
                Benchmark.consume(AmazonLambdaContracts.API.Layers.Versions.Policy.GetLayerVersionPolicy.route)
            }
            Self.record("AmazonLambdaContracts.API.Layers.Versions.Policy.AddLayerVersionPermission.route", expected: 4) {
                Benchmark.consume(AmazonLambdaContracts.API.Layers.Versions.Policy.AddLayerVersionPermission.route)
            }
            Self.record("AmazonLambdaContracts.API.Layers.Versions.Policy.RemoveLayerVersionPermission.route", expected: 4) {
                Benchmark.consume(AmazonLambdaContracts.API.Layers.Versions.Policy.RemoveLayerVersionPermission.route)
            }
            Self.record("AmazonLambdaContracts.API.Layers.Versions.GetLayerVersion.route", expected: 3) { Benchmark.consume(AmazonLambdaContracts.API.Layers.Versions.GetLayerVersion.route) }
            Self.record("AmazonLambdaContracts.API.Layers.Versions.DeleteLayerVersion.route", expected: 3) { Benchmark.consume(AmazonLambdaContracts.API.Layers.Versions.DeleteLayerVersion.route) }
            Self.record("AmazonLambdaContracts.API.Layers.Versions.ListLayerVersions.route", expected: 3) { Benchmark.consume(AmazonLambdaContracts.API.Layers.Versions.ListLayerVersions.route) }
            Self.record("AmazonLambdaContracts.API.Layers.Versions.PublishLayerVersion.route", expected: 3) { Benchmark.consume(AmazonLambdaContracts.API.Layers.Versions.PublishLayerVersion.route) }
            Self.record("AmazonLambdaContracts.API.Layers.GetLayerVersionByArn.route", expected: 2) { Benchmark.consume(AmazonLambdaContracts.API.Layers.GetLayerVersionByArn.route) }
            Self.record("AmazonLambdaContracts.API.Layers.ListLayers.route", expected: 4) { Benchmark.consume(AmazonLambdaContracts.API.Layers.ListLayers.route) }
            Self.record("AmazonLambdaContracts.API.Layers.CreateLayer.route", expected: 2) { Benchmark.consume(AmazonLambdaContracts.API.Layers.CreateLayer.route) }
            Self.record("AmazonLambdaContracts.API.Layers.GetLayer.route", expected: 2) { Benchmark.consume(AmazonLambdaContracts.API.Layers.GetLayer.route) }
            Self.record("AmazonLambdaContracts.API.Layers.UpdateLayer.route", expected: 2) { Benchmark.consume(AmazonLambdaContracts.API.Layers.UpdateLayer.route) }
            Self.record("AmazonLambdaContracts.API.Layers.DeleteLayer.route", expected: 2) { Benchmark.consume(AmazonLambdaContracts.API.Layers.DeleteLayer.route) }
            Self.record("AmazonLambdaContracts.API.Functions.ProvisionedConcurrency.ListProvisionedConcurrencyConfigs.route", expected: 3) {
                Benchmark.consume(AmazonLambdaContracts.API.Functions.ProvisionedConcurrency.ListProvisionedConcurrencyConfigs.route)
            }
            Self.record("AmazonLambdaContracts.API.Functions.ProvisionedConcurrency.GetProvisionedConcurrencyConfig.route", expected: 3) {
                Benchmark.consume(AmazonLambdaContracts.API.Functions.ProvisionedConcurrency.GetProvisionedConcurrencyConfig.route)
            }
            Self.record("AmazonLambdaContracts.API.Functions.ProvisionedConcurrency.PutProvisionedConcurrencyConfig.route", expected: 3) {
                Benchmark.consume(AmazonLambdaContracts.API.Functions.ProvisionedConcurrency.PutProvisionedConcurrencyConfig.route)
            }
            Self.record("AmazonLambdaContracts.API.Functions.ProvisionedConcurrency.DeleteProvisionedConcurrencyConfig.route", expected: 3) {
                Benchmark.consume(AmazonLambdaContracts.API.Functions.ProvisionedConcurrency.DeleteProvisionedConcurrencyConfig.route)
            }
            Self.record("AmazonLambdaContracts.API.Functions.Policy.GetPolicy.route", expected: 3) { Benchmark.consume(AmazonLambdaContracts.API.Functions.Policy.GetPolicy.route) }
            Self.record("AmazonLambdaContracts.API.Functions.Policy.AddPermission.route", expected: 3) { Benchmark.consume(AmazonLambdaContracts.API.Functions.Policy.AddPermission.route) }
            Self.record("AmazonLambdaContracts.API.Functions.Policy.RemovePermission.route", expected: 3) { Benchmark.consume(AmazonLambdaContracts.API.Functions.Policy.RemovePermission.route) }
            Self.record("AmazonLambdaContracts.API.Functions.DurableExecutionJobs.Cancel.CancelDurableExecutionJob.route", expected: 4) {
                Benchmark.consume(AmazonLambdaContracts.API.Functions.DurableExecutionJobs.Cancel.CancelDurableExecutionJob.route)
            }
            Self.record("AmazonLambdaContracts.API.Functions.DurableExecutionJobs.Job.GetDurableExecutionJob.route", expected: 4) {
                Benchmark.consume(AmazonLambdaContracts.API.Functions.DurableExecutionJobs.Job.GetDurableExecutionJob.route)
            }
            Self.record("AmazonLambdaContracts.API.Functions.DurableExecutionJobs.ListDurableExecutionJobs.route", expected: 5) {
                Benchmark.consume(AmazonLambdaContracts.API.Functions.DurableExecutionJobs.ListDurableExecutionJobs.route)
            }
            Self.record("AmazonLambdaContracts.API.Functions.Aliases.ListAliases.route", expected: 3) { Benchmark.consume(AmazonLambdaContracts.API.Functions.Aliases.ListAliases.route) }
            Self.record("AmazonLambdaContracts.API.Functions.Aliases.CreateAlias.route", expected: 3) { Benchmark.consume(AmazonLambdaContracts.API.Functions.Aliases.CreateAlias.route) }
            Self.record("AmazonLambdaContracts.API.Functions.Aliases.GetAlias.route", expected: 3) { Benchmark.consume(AmazonLambdaContracts.API.Functions.Aliases.GetAlias.route) }
            Self.record("AmazonLambdaContracts.API.Functions.Aliases.UpdateAlias.route", expected: 3) { Benchmark.consume(AmazonLambdaContracts.API.Functions.Aliases.UpdateAlias.route) }
            Self.record("AmazonLambdaContracts.API.Functions.Aliases.DeleteAlias.route", expected: 3) { Benchmark.consume(AmazonLambdaContracts.API.Functions.Aliases.DeleteAlias.route) }
            Self.record("AmazonLambdaContracts.API.Functions.Url.GetFunctionUrlConfig.route", expected: 3) { Benchmark.consume(AmazonLambdaContracts.API.Functions.Url.GetFunctionUrlConfig.route) }
            Self.record("AmazonLambdaContracts.API.Functions.Url.CreateFunctionUrlConfig.route", expected: 3) {
                Benchmark.consume(AmazonLambdaContracts.API.Functions.Url.CreateFunctionUrlConfig.route)
            }
            Self.record("AmazonLambdaContracts.API.Functions.Url.UpdateFunctionUrlConfig.route", expected: 3) {
                Benchmark.consume(AmazonLambdaContracts.API.Functions.Url.UpdateFunctionUrlConfig.route)
            }
            Self.record("AmazonLambdaContracts.API.Functions.Url.DeleteFunctionUrlConfig.route", expected: 3) {
                Benchmark.consume(AmazonLambdaContracts.API.Functions.Url.DeleteFunctionUrlConfig.route)
            }
            Self.record("AmazonLambdaContracts.API.Functions.CodeSigningConfig.GetFunctionCodeSigningConfig.route", expected: 3) {
                Benchmark.consume(AmazonLambdaContracts.API.Functions.CodeSigningConfig.GetFunctionCodeSigningConfig.route)
            }
            Self.record("AmazonLambdaContracts.API.Functions.CodeSigningConfig.PutFunctionCodeSigningConfig.route", expected: 3) {
                Benchmark.consume(AmazonLambdaContracts.API.Functions.CodeSigningConfig.PutFunctionCodeSigningConfig.route)
            }
            Self.record("AmazonLambdaContracts.API.Functions.CodeSigningConfig.DeleteFunctionCodeSigningConfig.route", expected: 3) {
                Benchmark.consume(AmazonLambdaContracts.API.Functions.CodeSigningConfig.DeleteFunctionCodeSigningConfig.route)
            }
            Self.record("AmazonLambdaContracts.API.Functions.Concurrency.PutFunctionConcurrency.route", expected: 3) {
                Benchmark.consume(AmazonLambdaContracts.API.Functions.Concurrency.PutFunctionConcurrency.route)
            }
            Self.record("AmazonLambdaContracts.API.Functions.Concurrency.DeleteFunctionConcurrency.route", expected: 3) {
                Benchmark.consume(AmazonLambdaContracts.API.Functions.Concurrency.DeleteFunctionConcurrency.route)
            }
            Self.record("AmazonLambdaContracts.API.Functions.Concurrency.GetFunctionConcurrency.route", expected: 3) {
                Benchmark.consume(AmazonLambdaContracts.API.Functions.Concurrency.GetFunctionConcurrency.route)
            }
            Self.record("AmazonLambdaContracts.API.Functions.EventInvokeConfig.List.ListFunctionEventInvokeConfigs.route", expected: 4) {
                Benchmark.consume(AmazonLambdaContracts.API.Functions.EventInvokeConfig.List.ListFunctionEventInvokeConfigs.route)
            }
            Self.record("AmazonLambdaContracts.API.Functions.EventInvokeConfig.GetFunctionEventInvokeConfig.route", expected: 3) {
                Benchmark.consume(AmazonLambdaContracts.API.Functions.EventInvokeConfig.GetFunctionEventInvokeConfig.route)
            }
            Self.record("AmazonLambdaContracts.API.Functions.EventInvokeConfig.UpdateFunctionEventInvokeConfig.route", expected: 3) {
                Benchmark.consume(AmazonLambdaContracts.API.Functions.EventInvokeConfig.UpdateFunctionEventInvokeConfig.route)
            }
            Self.record("AmazonLambdaContracts.API.Functions.EventInvokeConfig.PutFunctionEventInvokeConfig.route", expected: 3) {
                Benchmark.consume(AmazonLambdaContracts.API.Functions.EventInvokeConfig.PutFunctionEventInvokeConfig.route)
            }
            Self.record("AmazonLambdaContracts.API.Functions.EventInvokeConfig.DeleteFunctionEventInvokeConfig.route", expected: 3) {
                Benchmark.consume(AmazonLambdaContracts.API.Functions.EventInvokeConfig.DeleteFunctionEventInvokeConfig.route)
            }
            Self.record("AmazonLambdaContracts.API.Functions.Configuration.GetFunctionConfiguration.route", expected: 3) {
                Benchmark.consume(AmazonLambdaContracts.API.Functions.Configuration.GetFunctionConfiguration.route)
            }
            Self.record("AmazonLambdaContracts.API.Functions.Configuration.UpdateFunctionConfiguration.route", expected: 3) {
                Benchmark.consume(AmazonLambdaContracts.API.Functions.Configuration.UpdateFunctionConfiguration.route)
            }
            Self.record("AmazonLambdaContracts.API.Functions.RecursionConfig.GetFunctionRecursionConfig.route", expected: 3) {
                Benchmark.consume(AmazonLambdaContracts.API.Functions.RecursionConfig.GetFunctionRecursionConfig.route)
            }
            Self.record("AmazonLambdaContracts.API.Functions.RecursionConfig.PutFunctionRecursionConfig.route", expected: 3) {
                Benchmark.consume(AmazonLambdaContracts.API.Functions.RecursionConfig.PutFunctionRecursionConfig.route)
            }
            Self.record("AmazonLambdaContracts.API.Functions.FunctionScalingConfig.GetFunctionScalingConfig.route", expected: 3) {
                Benchmark.consume(AmazonLambdaContracts.API.Functions.FunctionScalingConfig.GetFunctionScalingConfig.route)
            }
            Self.record("AmazonLambdaContracts.API.Functions.FunctionScalingConfig.PutFunctionScalingConfig.route", expected: 3) {
                Benchmark.consume(AmazonLambdaContracts.API.Functions.FunctionScalingConfig.PutFunctionScalingConfig.route)
            }
            Self.record("AmazonLambdaContracts.API.Functions.RuntimeManagementConfig.GetRuntimeManagementConfig.route", expected: 3) {
                Benchmark.consume(AmazonLambdaContracts.API.Functions.RuntimeManagementConfig.GetRuntimeManagementConfig.route)
            }
        }

        @Test
        func `Routes 2`() {
            Self.record("AmazonLambdaContracts.API.Functions.RuntimeManagementConfig.PutRuntimeManagementConfig.route", expected: 3) {
                Benchmark.consume(AmazonLambdaContracts.API.Functions.RuntimeManagementConfig.PutRuntimeManagementConfig.route)
            }
            Self.record("AmazonLambdaContracts.API.Functions.DurableExecutions.Stop.StopDurableExecutionsByFunction.route", expected: 4) {
                Benchmark.consume(AmazonLambdaContracts.API.Functions.DurableExecutions.Stop.StopDurableExecutionsByFunction.route)
            }
            Self.record("AmazonLambdaContracts.API.Functions.DurableExecutions.ListDurableExecutionsByFunction.route", expected: 5) {
                Benchmark.consume(AmazonLambdaContracts.API.Functions.DurableExecutions.ListDurableExecutionsByFunction.route)
            }
            Self.record("AmazonLambdaContracts.API.Functions.Urls.ListFunctionUrlConfigs.route", expected: 3) {
                Benchmark.consume(AmazonLambdaContracts.API.Functions.Urls.ListFunctionUrlConfigs.route)
            }
            Self.record("AmazonLambdaContracts.API.Functions.Versions.ListVersionsByFunction.route", expected: 3) {
                Benchmark.consume(AmazonLambdaContracts.API.Functions.Versions.ListVersionsByFunction.route)
            }
            Self.record("AmazonLambdaContracts.API.Functions.Versions.PublishVersion.route", expected: 3) { Benchmark.consume(AmazonLambdaContracts.API.Functions.Versions.PublishVersion.route) }
            Self.record("AmazonLambdaContracts.API.Functions.Code.UpdateFunctionCode.route", expected: 3) { Benchmark.consume(AmazonLambdaContracts.API.Functions.Code.UpdateFunctionCode.route) }
            Self.record("AmazonLambdaContracts.API.Functions.ListFunctions.route", expected: 2) { Benchmark.consume(AmazonLambdaContracts.API.Functions.ListFunctions.route) }
            Self.record("AmazonLambdaContracts.API.Functions.CreateFunction.route", expected: 2) { Benchmark.consume(AmazonLambdaContracts.API.Functions.CreateFunction.route) }
            Self.record("AmazonLambdaContracts.API.Functions.GetFunction.route", expected: 2) { Benchmark.consume(AmazonLambdaContracts.API.Functions.GetFunction.route) }
            Self.record("AmazonLambdaContracts.API.Functions.DeleteFunction.route", expected: 2) { Benchmark.consume(AmazonLambdaContracts.API.Functions.DeleteFunction.route) }
            Self.record("AmazonLambdaContracts.API.Functions.Invoke.route", expected: 3) { Benchmark.consume(AmazonLambdaContracts.API.Functions.Invoke.route) }
            Self.record("AmazonLambdaContracts.API.Functions.InvokeAsync.route", expected: 3) { Benchmark.consume(AmazonLambdaContracts.API.Functions.InvokeAsync.route) }
            Self.record("AmazonLambdaContracts.API.Functions.InvokeWithResponseStream.route", expected: 3) { Benchmark.consume(AmazonLambdaContracts.API.Functions.InvokeWithResponseStream.route) }
            Self.record("AmazonLambdaContracts.API.DurableExecutions.History.GetDurableExecutionHistory.route", expected: 4) {
                Benchmark.consume(AmazonLambdaContracts.API.DurableExecutions.History.GetDurableExecutionHistory.route)
            }
            Self.record("AmazonLambdaContracts.API.DurableExecutions.State.GetDurableExecutionState.route", expected: 4) {
                Benchmark.consume(AmazonLambdaContracts.API.DurableExecutions.State.GetDurableExecutionState.route)
            }
            Self.record("AmazonLambdaContracts.API.DurableExecutions.CheckpointDurableExecution.route", expected: 4) {
                Benchmark.consume(AmazonLambdaContracts.API.DurableExecutions.CheckpointDurableExecution.route)
            }
            Self.record("AmazonLambdaContracts.API.DurableExecutions.GetDurableExecution.route", expected: 3) {
                Benchmark.consume(AmazonLambdaContracts.API.DurableExecutions.GetDurableExecution.route)
            }
            Self.record("AmazonLambdaContracts.API.DurableExecutions.DeleteDurableExecution.route", expected: 3) {
                Benchmark.consume(AmazonLambdaContracts.API.DurableExecutions.DeleteDurableExecution.route)
            }
            Self.record("AmazonLambdaContracts.API.DurableExecutions.PauseDurableExecution.route", expected: 4) {
                Benchmark.consume(AmazonLambdaContracts.API.DurableExecutions.PauseDurableExecution.route)
            }
            Self.record("AmazonLambdaContracts.API.DurableExecutions.ResumeDurableExecution.route", expected: 4) {
                Benchmark.consume(AmazonLambdaContracts.API.DurableExecutions.ResumeDurableExecution.route)
            }
            Self.record("AmazonLambdaContracts.API.DurableExecutions.StopDurableExecution.route", expected: 4) {
                Benchmark.consume(AmazonLambdaContracts.API.DurableExecutions.StopDurableExecution.route)
            }
            Self.record("AmazonLambdaContracts.API.CapacityProviders.FunctionVersions.ListFunctionVersionsByCapacityProvider.route", expected: 4) {
                Benchmark.consume(AmazonLambdaContracts.API.CapacityProviders.FunctionVersions.ListFunctionVersionsByCapacityProvider.route)
            }
            Self.record("AmazonLambdaContracts.API.CapacityProviders.ListCapacityProviders.route", expected: 3) {
                Benchmark.consume(AmazonLambdaContracts.API.CapacityProviders.ListCapacityProviders.route)
            }
            Self.record("AmazonLambdaContracts.API.CapacityProviders.CreateCapacityProvider.route", expected: 3) {
                Benchmark.consume(AmazonLambdaContracts.API.CapacityProviders.CreateCapacityProvider.route)
            }
            Self.record("AmazonLambdaContracts.API.CapacityProviders.GetCapacityProvider.route", expected: 3) {
                Benchmark.consume(AmazonLambdaContracts.API.CapacityProviders.GetCapacityProvider.route)
            }
            Self.record("AmazonLambdaContracts.API.CapacityProviders.UpdateCapacityProvider.route", expected: 3) {
                Benchmark.consume(AmazonLambdaContracts.API.CapacityProviders.UpdateCapacityProvider.route)
            }
            Self.record("AmazonLambdaContracts.API.CapacityProviders.DeleteCapacityProvider.route", expected: 3) {
                Benchmark.consume(AmazonLambdaContracts.API.CapacityProviders.DeleteCapacityProvider.route)
            }
            Self.record("AmazonLambdaContracts.API.CodeSigningConfigs.Functions.ListFunctionsByCodeSigningConfig.route", expected: 4) {
                Benchmark.consume(AmazonLambdaContracts.API.CodeSigningConfigs.Functions.ListFunctionsByCodeSigningConfig.route)
            }
            Self.record("AmazonLambdaContracts.API.CodeSigningConfigs.ListCodeSigningConfigs.route", expected: 3) {
                Benchmark.consume(AmazonLambdaContracts.API.CodeSigningConfigs.ListCodeSigningConfigs.route)
            }
            Self.record("AmazonLambdaContracts.API.CodeSigningConfigs.CreateCodeSigningConfig.route", expected: 3) {
                Benchmark.consume(AmazonLambdaContracts.API.CodeSigningConfigs.CreateCodeSigningConfig.route)
            }
            Self.record("AmazonLambdaContracts.API.CodeSigningConfigs.GetCodeSigningConfig.route", expected: 3) {
                Benchmark.consume(AmazonLambdaContracts.API.CodeSigningConfigs.GetCodeSigningConfig.route)
            }
            Self.record("AmazonLambdaContracts.API.CodeSigningConfigs.UpdateCodeSigningConfig.route", expected: 3) {
                Benchmark.consume(AmazonLambdaContracts.API.CodeSigningConfigs.UpdateCodeSigningConfig.route)
            }
            Self.record("AmazonLambdaContracts.API.CodeSigningConfigs.DeleteCodeSigningConfig.route", expected: 3) {
                Benchmark.consume(AmazonLambdaContracts.API.CodeSigningConfigs.DeleteCodeSigningConfig.route)
            }
            Self.record("AmazonLambdaContracts.API.EventSourceMappings.ListEventSourceMappings.route", expected: 3) {
                Benchmark.consume(AmazonLambdaContracts.API.EventSourceMappings.ListEventSourceMappings.route)
            }
            Self.record("AmazonLambdaContracts.API.EventSourceMappings.CreateEventSourceMapping.route", expected: 3) {
                Benchmark.consume(AmazonLambdaContracts.API.EventSourceMappings.CreateEventSourceMapping.route)
            }
            Self.record("AmazonLambdaContracts.API.EventSourceMappings.GetEventSourceMapping.route", expected: 3) {
                Benchmark.consume(AmazonLambdaContracts.API.EventSourceMappings.GetEventSourceMapping.route)
            }
            Self.record("AmazonLambdaContracts.API.EventSourceMappings.UpdateEventSourceMapping.route", expected: 3) {
                Benchmark.consume(AmazonLambdaContracts.API.EventSourceMappings.UpdateEventSourceMapping.route)
            }
            Self.record("AmazonLambdaContracts.API.EventSourceMappings.DeleteEventSourceMapping.route", expected: 3) {
                Benchmark.consume(AmazonLambdaContracts.API.EventSourceMappings.DeleteEventSourceMapping.route)
            }
            Self.record("AmazonLambdaContracts.API.ResourcePolicy.GetResourcePolicy.route", expected: 2) { Benchmark.consume(AmazonLambdaContracts.API.ResourcePolicy.GetResourcePolicy.route) }
            Self.record("AmazonLambdaContracts.API.ResourcePolicy.PutResourcePolicy.route", expected: 2) { Benchmark.consume(AmazonLambdaContracts.API.ResourcePolicy.PutResourcePolicy.route) }
            Self.record("AmazonLambdaContracts.API.ResourcePolicy.DeleteResourcePolicy.route", expected: 2) { Benchmark.consume(AmazonLambdaContracts.API.ResourcePolicy.DeleteResourcePolicy.route) }
            Self.record("AmazonLambdaContracts.API.AccountSettings.GetAccountSettings.route", expected: 3) { Benchmark.consume(AmazonLambdaContracts.API.AccountSettings.GetAccountSettings.route) }
            Self.record("AmazonLambdaContracts.API.Tags.ListTags.route", expected: 2) { Benchmark.consume(AmazonLambdaContracts.API.Tags.ListTags.route) }
            Self.record("AmazonLambdaContracts.API.Tags.TagResource.route", expected: 2) { Benchmark.consume(AmazonLambdaContracts.API.Tags.TagResource.route) }
            Self.record("AmazonLambdaContracts.API.Tags.UntagResource.route", expected: 4) { Benchmark.consume(AmazonLambdaContracts.API.Tags.UntagResource.route) }
            Self.record("AmazonLambdaContracts.API.DurableExecutionCallbacks.SendDurableExecutionCallbackFailure.route", expected: 4) {
                Benchmark.consume(AmazonLambdaContracts.API.DurableExecutionCallbacks.SendDurableExecutionCallbackFailure.route)
            }
            Self.record("AmazonLambdaContracts.API.DurableExecutionCallbacks.SendDurableExecutionCallbackHeartbeat.route", expected: 4) {
                Benchmark.consume(AmazonLambdaContracts.API.DurableExecutionCallbacks.SendDurableExecutionCallbackHeartbeat.route)
            }
            Self.record("AmazonLambdaContracts.API.DurableExecutionCallbacks.SendDurableExecutionCallbackSuccess.route", expected: 4) {
                Benchmark.consume(AmazonLambdaContracts.API.DurableExecutionCallbacks.SendDurableExecutionCallbackSuccess.route)
            }
        }
    }
#endif
