#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_Lambda
    import Benchmark
    import Byte
    import HTTP
    import HTTP_Router
    import HTTP_Router_Interface
    import IETF_RFC_9110
    import Testing

    extension Allocations {
        static func path(answering body: String) -> Amazon.Lambda.Path {
            let content = body.utf8.map(Byte.init(bitPattern:))
            let api = Amazon.Lambda.API(sending: { (_: HTTP.Router.Request) async throws(Never) -> HTTP.Router.Response in
                HTTP.Router.Response(status: .ok, headers: [], content: content)
            })
            return Amazon.Lambda.Path(api)
        }

        @Test
        func `Steps of the chain of calls`() {
            let api = Amazon.Lambda.API(sending: { _ in HTTP.Router.Response(status: .ok) })
            let path = Amazon.Lambda.Path(api)
            Self.record("Amazon.Lambda.Path.init(_:)", expected: 0) {
                Benchmark.consume(Amazon.Lambda.Path(api))
            }
            Self.record("Amazon.Lambda.Path.layers", expected: 0) {
                Benchmark.consume(path.layers)
            }
            Self.record("Amazon.Lambda.Path.functions", expected: 0) {
                Benchmark.consume(path.functions)
            }
            Self.record("Amazon.Lambda.Path.durableExecutions", expected: 0) {
                Benchmark.consume(path.durableExecutions)
            }
            Self.record("Amazon.Lambda.Path.capacityProviders", expected: 0) {
                Benchmark.consume(path.capacityProviders)
            }
            Self.record("Amazon.Lambda.Path.codeSigningConfigs", expected: 0) {
                Benchmark.consume(path.codeSigningConfigs)
            }
            Self.record("Amazon.Lambda.Path.eventSourceMappings", expected: 0) {
                Benchmark.consume(path.eventSourceMappings)
            }
            Self.record("Amazon.Lambda.Path.resourcePolicy", expected: 0) {
                Benchmark.consume(path.resourcePolicy)
            }
            Self.record("Amazon.Lambda.Path.accountSettings", expected: 0) {
                Benchmark.consume(path.accountSettings)
            }
            Self.record("Amazon.Lambda.Path.tags", expected: 0) {
                Benchmark.consume(path.tags)
            }
            Self.record("Amazon.Lambda.Path.durableExecutionCallbacks", expected: 0) {
                Benchmark.consume(path.durableExecutionCallbacks)
            }
            Self.record("Amazon.Lambda.Path.layer(_:)", expected: 0) {
                Benchmark.consume(path.layer("a"))
            }
            Self.record("Amazon.Lambda.Path.Layer.versions", expected: 0) {
                Benchmark.consume(path.layer("a").versions)
            }
            Self.record("Amazon.Lambda.Path.Layer.version(_:)", expected: 0) {
                Benchmark.consume(path.layer("a").version(1))
            }
            Self.record("Amazon.Lambda.Path.Layer.Version.policy", expected: 0) {
                Benchmark.consume(path.layer("a").version(1).policy)
            }
            Self.record("Amazon.Lambda.Path.Layer.Version.statement(_:)", expected: 0) {
                Benchmark.consume(path.layer("a").version(1).statement("a"))
            }
            Self.record("Amazon.Lambda.Path.function(_:)", expected: 0) {
                Benchmark.consume(path.function("a"))
            }
            Self.record("Amazon.Lambda.Path.Function.provisionedConcurrency", expected: 0) {
                Benchmark.consume(path.function("a").provisionedConcurrency)
            }
            Self.record("Amazon.Lambda.Path.Function.policy", expected: 0) {
                Benchmark.consume(path.function("a").policy)
            }
            Self.record("Amazon.Lambda.Path.Function.durableExecutionJobs", expected: 0) {
                Benchmark.consume(path.function("a").durableExecutionJobs)
            }
            Self.record("Amazon.Lambda.Path.Function.DurableExecutionJobs.cancel", expected: 0) {
                Benchmark.consume(path.function("a").durableExecutionJobs.cancel)
            }
            Self.record("Amazon.Lambda.Path.Function.DurableExecutionJobs.job", expected: 0) {
                Benchmark.consume(path.function("a").durableExecutionJobs.job)
            }
            Self.record("Amazon.Lambda.Path.Function.aliases", expected: 0) {
                Benchmark.consume(path.function("a").aliases)
            }
            Self.record("Amazon.Lambda.Path.Function.Aliases.callAsFunction(_:)", expected: 0) {
                Benchmark.consume(path.function("a").aliases.callAsFunction("a"))
            }
            Self.record("Amazon.Lambda.Path.Function.url", expected: 0) {
                Benchmark.consume(path.function("a").url)
            }
            Self.record("Amazon.Lambda.Path.Function.codeSigningConfig", expected: 0) {
                Benchmark.consume(path.function("a").codeSigningConfig)
            }
            Self.record("Amazon.Lambda.Path.Function.concurrency", expected: 0) {
                Benchmark.consume(path.function("a").concurrency)
            }
            Self.record("Amazon.Lambda.Path.Function.eventInvokeConfig", expected: 0) {
                Benchmark.consume(path.function("a").eventInvokeConfig)
            }
            Self.record("Amazon.Lambda.Path.Function.EventInvokeConfig.list", expected: 0) {
                Benchmark.consume(path.function("a").eventInvokeConfig.list)
            }
            Self.record("Amazon.Lambda.Path.Function.configuration", expected: 0) {
                Benchmark.consume(path.function("a").configuration)
            }
            Self.record("Amazon.Lambda.Path.Function.recursionConfig", expected: 0) {
                Benchmark.consume(path.function("a").recursionConfig)
            }
            Self.record("Amazon.Lambda.Path.Function.functionScalingConfig", expected: 0) {
                Benchmark.consume(path.function("a").functionScalingConfig)
            }
            Self.record("Amazon.Lambda.Path.Function.runtimeManagementConfig", expected: 0) {
                Benchmark.consume(path.function("a").runtimeManagementConfig)
            }
            Self.record("Amazon.Lambda.Path.Function.durableExecutions", expected: 0) {
                Benchmark.consume(path.function("a").durableExecutions)
            }
            Self.record("Amazon.Lambda.Path.Function.DurableExecutions.stop", expected: 0) {
                Benchmark.consume(path.function("a").durableExecutions.stop)
            }
            Self.record("Amazon.Lambda.Path.Function.urls", expected: 0) {
                Benchmark.consume(path.function("a").urls)
            }
            Self.record("Amazon.Lambda.Path.Function.versions", expected: 0) {
                Benchmark.consume(path.function("a").versions)
            }
            Self.record("Amazon.Lambda.Path.Function.code", expected: 0) {
                Benchmark.consume(path.function("a").code)
            }
            Self.record("Amazon.Lambda.Path.Function.statement(_:)", expected: 0) {
                Benchmark.consume(path.function("a").statement("a"))
            }
            Self.record("Amazon.Lambda.Path.durableExecutionArn(_:)", expected: 0) {
                Benchmark.consume(path.durableExecutionArn("a"))
            }
            Self.record("Amazon.Lambda.Path.DurableExecutionArn.history", expected: 0) {
                Benchmark.consume(path.durableExecutionArn("a").history)
            }
            Self.record("Amazon.Lambda.Path.DurableExecutionArn.state", expected: 0) {
                Benchmark.consume(path.durableExecutionArn("a").state)
            }
            Self.record("Amazon.Lambda.Path.capacityProvider(_:)", expected: 0) {
                Benchmark.consume(path.capacityProvider("a"))
            }
            Self.record("Amazon.Lambda.Path.CapacityProvider.functionVersions", expected: 0) {
                Benchmark.consume(path.capacityProvider("a").functionVersions)
            }
            Self.record("Amazon.Lambda.Path.codeSigningConfigArn(_:)", expected: 0) {
                Benchmark.consume(path.codeSigningConfigArn("a"))
            }
            Self.record("Amazon.Lambda.Path.CodeSigningConfigArn.functions", expected: 0) {
                Benchmark.consume(path.codeSigningConfigArn("a").functions)
            }
            Self.record("Amazon.Lambda.Path.uuid(_:)", expected: 0) {
                Benchmark.consume(path.uuid("a"))
            }
            Self.record("Amazon.Lambda.Path.resourceArn(_:)", expected: 0) {
                Benchmark.consume(path.resourceArn("a"))
            }
            Self.record("Amazon.Lambda.Path.resource(_:)", expected: 0) {
                Benchmark.consume(path.resource("a"))
            }
            Self.record("Amazon.Lambda.Path.callback(_:)", expected: 0) {
                Benchmark.consume(path.callback("a"))
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Layers.getLayerVersionByArn of the chain`() async {
            let path = Self.path(
                answering:
                    #"{"CompatibleRuntimes":["python3.8"],"Content":{"CodeSha256":"6x+xmpl/M3BnQUk7gS9sGmfeFsR/npojXoA3fZUv4eU=","CodeSize":9529009,"Location":"https://awslambda-us-east-2-layers.s3.us-east-2.amazonaws.com/snapshots/123456789012/blank-python-lib-e5212378-xmpl-44ee-8398-9d8ec5113949?versionId=WbZnvf..."},"CreatedDate":"2020-03-31T00:35:18.949+0000","Description":"Dependencies for the blank-python sample app.","LayerArn":"arn:aws:lambda:us-east-2:123456789012:layer:blank-python-lib","LayerVersionArn":"arn:aws:lambda:us-east-2:123456789012:layer:blank-python-lib:3","Version":3}"#
            )
            Self.record("Amazon.Lambda.Path.Layers.getLayerVersionByArn(arn:)", expected: 20) {
                do { Benchmark.consume(try await path.layers.getLayerVersionByArn(arn: "a")) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Layers.listLayers of the chain`() async {
            let path = Self.path(
                answering:
                    #"{"Layers":[{"LatestMatchingVersion":{"CompatibleRuntimes":["python3.6","python3.7"],"CreatedDate":"2018-11-15T00:37:46.592+0000","Description":"My layer","LayerVersionArn":"arn:aws:lambda:us-east-2:123456789012:layer:my-layer:2","Version":2},"LayerArn":"arn:aws:lambda:us-east-2:123456789012:layer:my-layer","LayerName":"my-layer"}]}"#
            )
            Self.record("Amazon.Lambda.Path.Layers.listLayers(compatibleArchitecture:compatibleRuntime:marker:maxItems:states:)", expected: 14) {
                do { Benchmark.consume(try await path.layers.listLayers()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Layers.createLayer of the chain`() async {
            let path = Self.path(answering: #"{}"#)
            Self.record("Amazon.Lambda.Path.Layers.createLayer(layerName:description:tags:)", expected: 11) {
                do { Benchmark.consume(try await path.layers.createLayer(layerName: "a")) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Functions.listFunctions of the chain`() async {
            let path = Self.path(
                answering:
                    #"{"Functions":[{"CodeSha256":"dBG9m8SGdmlEjw/JYXlhhvCrAv5TxvXsbL/RMr0fT/I=","CodeSize":294,"Description":"","FunctionArn":"arn:aws:lambda:us-west-2:123456789012:function:helloworld","FunctionName":"helloworld","Handler":"helloworld.handler","LastModified":"2019-09-23T18:32:33.857+0000","MemorySize":128,"RevisionId":"1718e831-badf-4253-9518-d0644210af7b","Role":"arn:aws:iam::123456789012:role/service-role/MyTestFunction-role-zgur6bf4","Runtime":"nodejs10.x","Timeout":3,"TracingConfig":{"Mode":"PassThrough"},"Version":"$LATEST"},{"CodeSha256":"sU0cJ2/hOZevwV/lTxCuQqK3gDZP3i8gUoqUUVRmY6E=","CodeSize":266,"Description":"","DurableConfig":{"ExecutionTimeout":31622400,"RetentionPeriodInDays":30},"FunctionArn":"arn:aws:lambda:us-west-2:123456789012:function:my-function","FunctionName":"my-function","Handler":"index.handler","LastModified":"2019-10-01T16:47:28.490+0000","MemorySize":256,"RevisionId":"93017fc9-59cb-41dc-901b-4845ce4bf668","Role":"arn:aws:iam::123456789012:role/service-role/helloWorldPython-role-uy3l9qyq","Runtime":"nodejs10.x","Timeout":3,"TracingConfig":{"Mode":"PassThrough"},"Version":"$LATEST","VpcConfig":{"SecurityGroupIds":[],"SubnetIds":[],"VpcId":""}}],"NextMarker":""}"#
            )
            Self.record("Amazon.Lambda.Path.Functions.listFunctions(masterRegion:functionVersion:marker:maxItems:)", expected: 21) {
                do { Benchmark.consume(try await path.functions.listFunctions()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Functions.createFunction of the chain`() async {
            let path = Self.path(
                answering:
                    #"{"CodeSha256":"YFgDgEKG3ugvF1+pX64gV6tu9qNuIYNUdgJm8nCxsm4=","CodeSize":5797206,"Description":"Process image objects from Amazon S3.","DurableConfig":{"ExecutionTimeout":31622400,"RetentionPeriodInDays":30},"Environment":{"Variables":{"BUCKET":"my-bucket-1xpuxmplzrlbh","PREFIX":"inbound"}},"FunctionArn":"arn:aws:lambda:us-west-2:123456789012:function:my-function","FunctionName":"my-function","Handler":"index.handler","KMSKeyArn":"arn:aws:kms:us-west-2:123456789012:key/b0844d6c-xmpl-4463-97a4-d49f50839966","LastModified":"2020-04-10T19:06:32.563+0000","LastUpdateStatus":"Successful","MemorySize":256,"RevisionId":"b75dcd81-xmpl-48a8-a75a-93ba8b5b9727","Role":"arn:aws:iam::123456789012:role/lambda-role","Runtime":"nodejs12.x","State":"Active","Timeout":15,"TracingConfig":{"Mode":"Active"},"Version":"1"}"#
            )
            Self.record(
                "Amazon.Lambda.Path.Functions.createFunction(functionName:role:code:runtime:handler:description:timeout:memorySize:publish:publishTo:vpcConfig:packageType:deadLetterConfig:environment:kmsKeyArn:tracingConfig:tags:layers:fileSystemConfigs:codeSigningConfigArn:imageConfig:architectures:ephemeralStorage:snapStart:loggingConfig:tenancyConfig:capacityProviderConfig:durableConfig:runtimeConfig:acceleratorConfig:)",
                expected: 31
            ) {
                do { Benchmark.consume(try await path.functions.createFunction(functionName: "a", role: "a", code: .init())) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call CapacityProviders.listCapacityProviders of the chain`() async {
            let path = Self.path(answering: #"{}"#)
            Self.record("Amazon.Lambda.Path.CapacityProviders.listCapacityProviders(state:marker:maxItems:)", expected: 6) {
                do { Benchmark.consume(try await path.capacityProviders.listCapacityProviders()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call CapacityProviders.createCapacityProvider of the chain`() async {
            let path = Self.path(answering: #"{}"#)
            Self.record(
                "Amazon.Lambda.Path.CapacityProviders.createCapacityProvider(capacityProviderName:vpcConfig:permissionsConfig:instanceRequirements:capacityProviderScalingConfig:kmsKeyArn:tags:propagateTags:telemetryConfig:)",
                expected: 18
            ) {
                do {
                    Benchmark.consume(
                        try await path.capacityProviders.createCapacityProvider(
                            capacityProviderName: "a",
                            vpcConfig: .init(subnetIds: [], securityGroupIds: []),
                            permissionsConfig: .init(capacityProviderOperatorRoleArn: "a")
                        )
                    )
                } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call CodeSigningConfigs.listCodeSigningConfigs of the chain`() async {
            let path = Self.path(answering: #"{}"#)
            Self.record("Amazon.Lambda.Path.CodeSigningConfigs.listCodeSigningConfigs(marker:maxItems:)", expected: 5) {
                do { Benchmark.consume(try await path.codeSigningConfigs.listCodeSigningConfigs()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call CodeSigningConfigs.createCodeSigningConfig of the chain`() async {
            let path = Self.path(answering: #"{}"#)
            Self.record("Amazon.Lambda.Path.CodeSigningConfigs.createCodeSigningConfig(allowedPublishers:description:codeSigningPolicies:tags:)", expected: 13) {
                do { Benchmark.consume(try await path.codeSigningConfigs.createCodeSigningConfig(allowedPublishers: .init(signingProfileVersionArns: []))) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call EventSourceMappings.listEventSourceMappings of the chain`() async {
            let path = Self.path(
                answering:
                    #"{"EventSourceMappings":[{"BatchSize":5,"EventSourceArn":"arn:aws:sqs:us-west-2:123456789012:mySQSqueue","FunctionArn":"arn:aws:lambda:us-west-2:123456789012:function:my-function","LastModified":1569284520.333,"State":"Enabled","StateTransitionReason":"USER_INITIATED","UUID":"a1b2c3d4-5678-90ab-cdef-11111EXAMPLE"}]}"#
            )
            Self.record("Amazon.Lambda.Path.EventSourceMappings.listEventSourceMappings(eventSourceArn:functionName:marker:maxItems:)", expected: 13) {
                do { Benchmark.consume(try await path.eventSourceMappings.listEventSourceMappings()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call EventSourceMappings.createEventSourceMapping of the chain`() async {
            let path = Self.path(
                answering:
                    #"{"BatchSize":5,"EventSourceArn":"arn:aws:sqs:us-west-2:123456789012:my-queue","FunctionArn":"arn:aws:lambda:us-west-2:123456789012:function:my-function","LastModified":1569284520.333,"State":"Creating","StateTransitionReason":"USER_INITIATED","UUID":"a1b2c3d4-5678-90ab-cdef-11111EXAMPLE"}"#
            )
            Self.record(
                "Amazon.Lambda.Path.EventSourceMappings.createEventSourceMapping(functionName:eventSourceArn:enabled:batchSize:filterCriteria:kmsKeyArn:metricsConfig:loggingConfig:scalingConfig:maximumBatchingWindowInSeconds:parallelizationFactor:startingPosition:startingPositionTimestamp:destinationConfig:maximumRecordAgeInSeconds:bisectBatchOnFunctionError:maximumRetryAttempts:tags:tumblingWindowInSeconds:topics:queues:sourceAccessConfigurations:selfManagedEventSource:functionResponseTypes:amazonManagedKafkaEventSourceConfig:selfManagedKafkaEventSourceConfig:documentDbEventSourceConfig:provisionedPollerConfig:)",
                expected: 22
            ) {
                do { Benchmark.consume(try await path.eventSourceMappings.createEventSourceMapping(functionName: "a")) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call AccountSettings.getAccountSettings of the chain`() async {
            let path = Self.path(
                answering:
                    #"{"AccountLimit":{"CodeSizeUnzipped":262144000,"CodeSizeZipped":52428800,"ConcurrentExecutions":1000,"TotalCodeSize":80530636800,"UnreservedConcurrentExecutions":1000},"AccountUsage":{"FunctionCount":4,"TotalCodeSize":9426}}"#
            )
            Self.record("Amazon.Lambda.Path.AccountSettings.getAccountSettings()", expected: 8) {
                do { Benchmark.consume(try await path.accountSettings.getAccountSettings()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Layer.getLayer of the chain`() async {
            let path = Self.path(answering: #"{}"#)
            Self.record("Amazon.Lambda.Path.Layer.getLayer()", expected: 6) {
                do { Benchmark.consume(try await path.layer("a").getLayer()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Layer.updateLayer of the chain`() async {
            let path = Self.path(answering: #"{}"#)
            Self.record("Amazon.Lambda.Path.Layer.updateLayer(description:)", expected: 11) {
                do { Benchmark.consume(try await path.layer("a").updateLayer()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Layer.deleteLayer of the chain`() async {
            let path = Self.path(answering: #"{}"#)
            Self.record("Amazon.Lambda.Path.Layer.deleteLayer()", expected: 5) {
                do { Benchmark.consume(try await path.layer("a").deleteLayer()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Layer.Versions.listLayerVersions of the chain`() async {
            let path = Self.path(
                answering:
                    #"{"LayerVersions":[{"CompatibleRuntimes":["java8"],"CreatedDate":"2020-03-18T23:38:42.284+0000","Description":"Dependencies for the blank-java sample app.","LayerVersionArn":"arn:aws:lambda:us-east-2:123456789012:layer:blank-java-lib:7","Version":7},{"CompatibleRuntimes":["java8"],"CreatedDate":"2020-03-17T07:24:21.960+0000","Description":"Dependencies for the blank-java sample app.","LayerVersionArn":"arn:aws:lambda:us-east-2:123456789012:layer:blank-java-lib:6","Version":6}]}"#
            )
            Self.record("Amazon.Lambda.Path.Layer.Versions.listLayerVersions(compatibleArchitecture:compatibleRuntime:marker:maxItems:)", expected: 18) {
                do { Benchmark.consume(try await path.layer("a").versions.listLayerVersions()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Layer.Versions.publishLayerVersion of the chain`() async {
            let path = Self.path(
                answering:
                    #"{"CompatibleRuntimes":["python3.6","python3.7"],"Content":{"CodeSha256":"tv9jJO+rPbXUUXuRKi7CwHzKtLDkDRJLB3cC3Z/ouXo=","CodeSize":169,"Location":"https://awslambda-us-west-2-layers.s3.us-west-2.amazonaws.com/snapshots/123456789012/my-layer-4aaa2fbb-ff77-4b0a-ad92-5b78a716a96a?versionId=27iWyA73cCAYqyH..."},"CreatedDate":"2018-11-14T23:03:52.894+0000","Description":"My Python layer","LayerArn":"arn:aws:lambda:us-west-2:123456789012:layer:my-layer","LayerVersionArn":"arn:aws:lambda:us-west-2:123456789012:layer:my-layer:1","LicenseInfo":"MIT","Version":1}"#
            )
            Self.record("Amazon.Lambda.Path.Layer.Versions.publishLayerVersion(content:description:compatibleArchitectures:compatibleRuntimes:licenseInfo:)", expected: 23) {
                do { Benchmark.consume(try await path.layer("a").versions.publishLayerVersion(content: .init())) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Layer.Version.getLayerVersion of the chain`() async {
            let path = Self.path(
                answering:
                    #"{"CompatibleRuntimes":["python3.6","python3.7"],"Content":{"CodeSha256":"tv9jJO+rPbXUUXuRKi7CwHzKtLDkDRJLB3cC3Z/ouXo=","CodeSize":169,"Location":"https://awslambda-us-east-2-layers.s3.us-east-2.amazonaws.com/snapshots/123456789012/my-layer-4aaa2fbb-ff77-4b0a-ad92-5b78a716a96a?versionId=27iWyA73cCAYqyH..."},"CreatedDate":"2018-11-14T23:03:52.894+0000","Description":"My Python layer","LayerArn":"arn:aws:lambda:us-east-2:123456789012:layer:my-layer","LayerVersionArn":"arn:aws:lambda:us-east-2:123456789012:layer:my-layer:1","LicenseInfo":"MIT","Version":1}"#
            )
            Self.record("Amazon.Lambda.Path.Layer.Version.getLayerVersion()", expected: 16) {
                do { Benchmark.consume(try await path.layer("a").version(1).getLayerVersion()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Layer.Version.deleteLayerVersion of the chain`() async {
            let path = Self.path(answering: #"{}"#)
            Self.record("Amazon.Lambda.Path.Layer.Version.deleteLayerVersion()", expected: 8) {
                do { Benchmark.consume(try await path.layer("a").version(1).deleteLayerVersion()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Layer.Version.Policy.getLayerVersionPolicy of the chain`() async {
            let path = Self.path(answering: #"{}"#)
            Self.record("Amazon.Lambda.Path.Layer.Version.Policy.getLayerVersionPolicy()", expected: 10) {
                do { Benchmark.consume(try await path.layer("a").version(1).policy.getLayerVersionPolicy()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Layer.Version.Policy.addLayerVersionPermission of the chain`() async {
            let path = Self.path(
                answering:
                    #"{"RevisionId":"35d87451-f796-4a3f-a618-95a3671b0a0c","Statement":"{\"Sid\":\"xaccount\",\"Effect\":\"Allow\",\"Principal\":{\"AWS\":\"arn:aws:iam::223456789012:root\"},\"Action\":\"lambda:GetLayerVersion\",\"Resource\":\"arn:aws:lambda:us-east-2:123456789012:layer:my-layer:1\"}"}"#
            )
            Self.record("Amazon.Lambda.Path.Layer.Version.Policy.addLayerVersionPermission(_:_:)", expected: 24) {
                do { Benchmark.consume(try await path.layer("a").version(1).policy.addLayerVersionPermission(.init(), .init(statementId: "a", action: "a", principal: "a"))) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Layer.Version.Statement.removeLayerVersionPermission of the chain`() async {
            let path = Self.path(answering: #"{}"#)
            Self.record("Amazon.Lambda.Path.Layer.Version.Statement.removeLayerVersionPermission(revisionId:)", expected: 11) {
                do { Benchmark.consume(try await path.layer("a").version(1).statement("a").removeLayerVersionPermission()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Function.getFunction of the chain`() async {
            let path = Self.path(
                answering:
                    #"{"Code":{"Location":"https://awslambda-us-west-2-tasks.s3.us-west-2.amazonaws.com/snapshots/123456789012/my-function-e7d9d1ed-xmpl-4f79-904a-4b87f2681f30?versionId=sH3TQwBOaUy...","RepositoryType":"S3"},"Configuration":{"CodeSha256":"YFgDgEKG3ugvF1+pX64gV6tu9qNuIYNUdgJm8nCxsm4=","CodeSize":5797206,"Description":"Process image objects from Amazon S3.","DurableConfig":{"ExecutionTimeout":31622400,"RetentionPeriodInDays":30},"Environment":{"Variables":{"BUCKET":"my-bucket-1xpuxmplzrlbh","PREFIX":"inbound"}},"FunctionArn":"arn:aws:lambda:us-west-2:123456789012:function:my-function","FunctionName":"my-function","Handler":"index.handler","KMSKeyArn":"arn:aws:kms:us-west-2:123456789012:key/b0844d6c-xmpl-4463-97a4-d49f50839966","LastModified":"2020-04-10T19:06:32.563+0000","LastUpdateStatus":"Successful","MemorySize":256,"RevisionId":"b75dcd81-xmpl-48a8-a75a-93ba8b5b9727","Role":"arn:aws:iam::123456789012:role/lambda-role","Runtime":"nodejs12.x","State":"Active","Timeout":15,"TracingConfig":{"Mode":"Active"},"Version":"$LATEST"},"Tags":{"DEPARTMENT":"Assets"}}"#
            )
            Self.record("Amazon.Lambda.Path.Function.getFunction(qualifier:)", expected: 26) {
                do { Benchmark.consume(try await path.function("a").getFunction()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Function.deleteFunction of the chain`() async {
            let path = Self.path(answering: #"{}"#)
            Self.record("Amazon.Lambda.Path.Function.deleteFunction(qualifier:)", expected: 5) {
                do { Benchmark.consume(try await path.function("a").deleteFunction()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Function.invoke of the chain`() async {
            let path = Self.path(answering: #"{}"#)
            Self.record("Amazon.Lambda.Path.Function.invoke(_:_:_:)", expected: 10) {
                do { Benchmark.consume(try await path.function("a").invoke(.init(), .init(), [])) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Function.invokeAsync of the chain`() async {
            let path = Self.path(answering: #"{}"#)
            Self.record("Amazon.Lambda.Path.Function.invokeAsync(_:)", expected: 9) {
                do { Benchmark.consume(try await path.function("a").invokeAsync([])) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Function.invokeWithResponseStream of the chain`() async {
            let path = Self.path(answering: #"{}"#)
            Self.record("Amazon.Lambda.Path.Function.invokeWithResponseStream(_:_:_:)", expected: 15) {
                do { Benchmark.consume(try await path.function("a").invokeWithResponseStream(.init(), .init(), [])) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Function.deleteFunctionReply of the chain`() async {
            let path = Self.path(answering: #"{}"#)
            Self.record("Amazon.Lambda.Path.Function.deleteFunctionReply(qualifier:)", expected: 5) {
                do { Benchmark.consume(try await path.function("a").deleteFunctionReply()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Function.invokeReply of the chain`() async {
            let path = Self.path(answering: #"{}"#)
            Self.record("Amazon.Lambda.Path.Function.invokeReply(_:_:_:)", expected: 10) {
                do { Benchmark.consume(try await path.function("a").invokeReply(.init(), .init(), [])) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Function.invokeAsyncReply of the chain`() async {
            let path = Self.path(answering: #"{}"#)
            Self.record("Amazon.Lambda.Path.Function.invokeAsyncReply(_:)", expected: 9) {
                do { Benchmark.consume(try await path.function("a").invokeAsyncReply([])) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Function.invokeWithResponseStreamReply of the chain`() async {
            let path = Self.path(answering: #"{}"#)
            Self.record("Amazon.Lambda.Path.Function.invokeWithResponseStreamReply(_:_:_:)", expected: 15) {
                do { Benchmark.consume(try await path.function("a").invokeWithResponseStreamReply(.init(), .init(), [])) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Function.ProvisionedConcurrency.listProvisionedConcurrencyConfigs of the chain`() async {
            let path = Self.path(
                answering:
                    #"{"ProvisionedConcurrencyConfigs":[{"AllocatedProvisionedConcurrentExecutions":100,"AvailableProvisionedConcurrentExecutions":100,"FunctionArn":"arn:aws:lambda:us-east-2:123456789012:function:my-function:GREEN","LastModified":"2019-12-31T20:29:00+0000","RequestedProvisionedConcurrentExecutions":100,"Status":"READY"},{"AllocatedProvisionedConcurrentExecutions":100,"AvailableProvisionedConcurrentExecutions":100,"FunctionArn":"arn:aws:lambda:us-east-2:123456789012:function:my-function:BLUE","LastModified":"2019-12-31T20:28:49+0000","RequestedProvisionedConcurrentExecutions":100,"Status":"READY"}]}"#
            )
            Self.record("Amazon.Lambda.Path.Function.ProvisionedConcurrency.listProvisionedConcurrencyConfigs(marker:maxItems:)", expected: 20) {
                do { Benchmark.consume(try await path.function("a").provisionedConcurrency.listProvisionedConcurrencyConfigs()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Function.ProvisionedConcurrency.getProvisionedConcurrencyConfig of the chain`() async {
            let path = Self.path(
                answering:
                    #"{"AllocatedProvisionedConcurrentExecutions":100,"AvailableProvisionedConcurrentExecutions":100,"LastModified":"2019-12-31T20:28:49+0000","RequestedProvisionedConcurrentExecutions":100,"Status":"READY"}"#
            )
            Self.record("Amazon.Lambda.Path.Function.ProvisionedConcurrency.getProvisionedConcurrencyConfig(qualifier:)", expected: 15) {
                do { Benchmark.consume(try await path.function("a").provisionedConcurrency.getProvisionedConcurrencyConfig(qualifier: "a")) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Function.ProvisionedConcurrency.putProvisionedConcurrencyConfig of the chain`() async {
            let path = Self.path(
                answering: #"{"AllocatedProvisionedConcurrentExecutions":0,"LastModified":"2019-11-21T19:32:12+0000","RequestedProvisionedConcurrentExecutions":100,"Status":"IN_PROGRESS"}"#
            )
            Self.record("Amazon.Lambda.Path.Function.ProvisionedConcurrency.putProvisionedConcurrencyConfig(_:_:)", expected: 20) {
                do { Benchmark.consume(try await path.function("a").provisionedConcurrency.putProvisionedConcurrencyConfig(.init(qualifier: "a"), .init(provisionedConcurrentExecutions: 1))) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Function.ProvisionedConcurrency.deleteProvisionedConcurrencyConfig of the chain`() async {
            let path = Self.path(answering: #"{}"#)
            Self.record("Amazon.Lambda.Path.Function.ProvisionedConcurrency.deleteProvisionedConcurrencyConfig(qualifier:)", expected: 11) {
                do { Benchmark.consume(try await path.function("a").provisionedConcurrency.deleteProvisionedConcurrencyConfig(qualifier: "a")) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Function.Policy.getPolicy of the chain`() async {
            let path = Self.path(
                answering:
                    #"{"Policy":"{\"Version\":\"2012-10-17\",\"Id\":\"default\",\"Statement\":[{\"Sid\":\"xaccount\",\"Effect\":\"Allow\",\"Principal\":{\"AWS\":\"arn:aws:iam::123456789012:root\"},\"Action\":\"lambda:InvokeFunction\",\"Resource\":\"arn:aws:lambda:us-east-2:123456789012:function:my-function:1\"}]}","RevisionId":"4843f2f6-7c59-4fda-b484-afd0bc0e22b8"}"#
            )
            Self.record("Amazon.Lambda.Path.Function.Policy.getPolicy(qualifier:)", expected: 15) {
                do { Benchmark.consume(try await path.function("a").policy.getPolicy()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Function.Policy.addPermission of the chain`() async {
            let path = Self.path(
                answering:
                    #"{"Statement":"{\"Sid\":\"s3\",\"Effect\":\"Allow\",\"Principal\":{\"Service\":\"s3.amazonaws.com\"},\"Action\":\"lambda:InvokeFunction\",\"Resource\":\"arn:aws:lambda:us-east-2:123456789012:function:my-function\",\"Condition\":{\"StringEquals\":{\"AWS:SourceAccount\":\"123456789012\"},\"ArnLike\":{\"AWS:SourceArn\":\"arn:aws:s3:::my-bucket-1xpuxmplzrlbh\"}}}"}"#
            )
            Self.record("Amazon.Lambda.Path.Function.Policy.addPermission(_:_:)", expected: 22) {
                do { Benchmark.consume(try await path.function("a").policy.addPermission(.init(), .init(statementId: "a", action: "a", principal: "a"))) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Function.DurableExecutionJobs.listDurableExecutionJobs of the chain`() async {
            let path = Self.path(answering: #"{}"#)
            Self.record("Amazon.Lambda.Path.Function.DurableExecutionJobs.listDurableExecutionJobs(qualifier:jobStatuses:jobType:dryRun:marker:maxItems:)", expected: 13) {
                do { Benchmark.consume(try await path.function("a").durableExecutionJobs.listDurableExecutionJobs()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Function.DurableExecutionJobs.Cancel.cancelDurableExecutionJob of the chain`() async {
            let path = Self.path(answering: #"{}"#)
            Self.record("Amazon.Lambda.Path.Function.DurableExecutionJobs.Cancel.cancelDurableExecutionJob(jobId:)", expected: 13) {
                do { Benchmark.consume(try await path.function("a").durableExecutionJobs.cancel.cancelDurableExecutionJob(jobId: "a")) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Function.DurableExecutionJobs.Job.getDurableExecutionJob of the chain`() async {
            let path = Self.path(answering: #"{}"#)
            Self.record("Amazon.Lambda.Path.Function.DurableExecutionJobs.Job.getDurableExecutionJob(jobId:)", expected: 14) {
                do { Benchmark.consume(try await path.function("a").durableExecutionJobs.job.getDurableExecutionJob(jobId: "a")) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Function.Aliases.listAliases of the chain`() async {
            let path = Self.path(
                answering:
                    #"{"Aliases":[{"AliasArn":"arn:aws:lambda:us-west-2:123456789012:function:my-function:BETA","Description":"Production environment BLUE.","FunctionVersion":"2","Name":"BLUE","RevisionId":"a410117f-xmpl-494e-8035-7e204bb7933b","RoutingConfig":{"AdditionalVersionWeights":{"1":0.7}}},{"AliasArn":"arn:aws:lambda:us-west-2:123456789012:function:my-function:LIVE","Description":"Production environment GREEN.","FunctionVersion":"1","Name":"GREEN","RevisionId":"21d40116-xmpl-40ba-9360-3ea284da1bb5"}]}"#
            )
            Self.record("Amazon.Lambda.Path.Function.Aliases.listAliases(functionVersion:marker:maxItems:)", expected: 16) {
                do { Benchmark.consume(try await path.function("a").aliases.listAliases()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Function.Aliases.createAlias of the chain`() async {
            let path = Self.path(
                answering:
                    #"{"AliasArn":"arn:aws:lambda:us-east-2:123456789012:function:my-function:LIVE","Description":"alias for live version of function","FunctionVersion":"1","Name":"LIVE","RevisionId":"873282ed-xmpl-4dc8-a069-d0c647e470c6"}"#
            )
            Self.record("Amazon.Lambda.Path.Function.Aliases.createAlias(name:functionVersion:description:routingConfig:)", expected: 19) {
                do { Benchmark.consume(try await path.function("a").aliases.createAlias(name: "a", functionVersion: "a")) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Function.Aliases.Item.getAlias of the chain`() async {
            let path = Self.path(
                answering:
                    #"{"AliasArn":"arn:aws:lambda:us-west-2:123456789012:function:my-function:BLUE","Description":"Production environment BLUE.","FunctionVersion":"3","Name":"BLUE","RevisionId":"594f41fb-xmpl-4c20-95c7-6ca5f2a92c93"}"#
            )
            Self.record("Amazon.Lambda.Path.Function.Aliases.Item.getAlias()", expected: 11) {
                do { Benchmark.consume(try await path.function("a").aliases.callAsFunction("a").getAlias()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Function.Aliases.Item.updateAlias of the chain`() async {
            let path = Self.path(
                answering:
                    #"{"AliasArn":"arn:aws:lambda:us-west-2:123456789012:function:my-function:BLUE","Description":"Production environment BLUE.","FunctionVersion":"2","Name":"BLUE","RevisionId":"594f41fb-xmpl-4c20-95c7-6ca5f2a92c93","RoutingConfig":{"AdditionalVersionWeights":{"1":0.7}}}"#
            )
            Self.record("Amazon.Lambda.Path.Function.Aliases.Item.updateAlias(functionVersion:description:routingConfig:revisionId:)", expected: 20) {
                do { Benchmark.consume(try await path.function("a").aliases.callAsFunction("a").updateAlias()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Function.Aliases.Item.deleteAlias of the chain`() async {
            let path = Self.path(answering: #"{}"#)
            Self.record("Amazon.Lambda.Path.Function.Aliases.Item.deleteAlias()", expected: 8) {
                do { Benchmark.consume(try await path.function("a").aliases.callAsFunction("a").deleteAlias()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Function.Url.getFunctionUrlConfig of the chain`() async {
            let path = Self.path(answering: #"{}"#)
            Self.record("Amazon.Lambda.Path.Function.Url.getFunctionUrlConfig(qualifier:)", expected: 9) {
                do { Benchmark.consume(try await path.function("a").url.getFunctionUrlConfig()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Function.Url.createFunctionUrlConfig of the chain`() async {
            let path = Self.path(answering: #"{}"#)
            Self.record("Amazon.Lambda.Path.Function.Url.createFunctionUrlConfig(_:_:)", expected: 16) {
                do { Benchmark.consume(try await path.function("a").url.createFunctionUrlConfig(.init(), .init(authType: .none))) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Function.Url.updateFunctionUrlConfig of the chain`() async {
            let path = Self.path(answering: #"{}"#)
            Self.record("Amazon.Lambda.Path.Function.Url.updateFunctionUrlConfig(_:_:)", expected: 15) {
                do { Benchmark.consume(try await path.function("a").url.updateFunctionUrlConfig(.init(), .init())) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Function.Url.deleteFunctionUrlConfig of the chain`() async {
            let path = Self.path(answering: #"{}"#)
            Self.record("Amazon.Lambda.Path.Function.Url.deleteFunctionUrlConfig(qualifier:)", expected: 7) {
                do { Benchmark.consume(try await path.function("a").url.deleteFunctionUrlConfig()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Function.CodeSigningConfig.getFunctionCodeSigningConfig of the chain`() async {
            let path = Self.path(answering: #"{}"#)
            Self.record("Amazon.Lambda.Path.Function.CodeSigningConfig.getFunctionCodeSigningConfig()", expected: 8) {
                do { Benchmark.consume(try await path.function("a").codeSigningConfig.getFunctionCodeSigningConfig()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Function.CodeSigningConfig.putFunctionCodeSigningConfig of the chain`() async {
            let path = Self.path(answering: #"{}"#)
            Self.record("Amazon.Lambda.Path.Function.CodeSigningConfig.putFunctionCodeSigningConfig(codeSigningConfigArn:)", expected: 15) {
                do { Benchmark.consume(try await path.function("a").codeSigningConfig.putFunctionCodeSigningConfig(codeSigningConfigArn: "a")) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Function.CodeSigningConfig.deleteFunctionCodeSigningConfig of the chain`() async {
            let path = Self.path(answering: #"{}"#)
            Self.record("Amazon.Lambda.Path.Function.CodeSigningConfig.deleteFunctionCodeSigningConfig()", expected: 7) {
                do { Benchmark.consume(try await path.function("a").codeSigningConfig.deleteFunctionCodeSigningConfig()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Function.Concurrency.putFunctionConcurrency of the chain`() async {
            let path = Self.path(answering: #"{"ReservedConcurrentExecutions":100}"#)
            Self.record("Amazon.Lambda.Path.Function.Concurrency.putFunctionConcurrency(reservedConcurrentExecutions:)", expected: 14) {
                do { Benchmark.consume(try await path.function("a").concurrency.putFunctionConcurrency(reservedConcurrentExecutions: 1)) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Function.Concurrency.deleteFunctionConcurrency of the chain`() async {
            let path = Self.path(answering: #"{}"#)
            Self.record("Amazon.Lambda.Path.Function.Concurrency.deleteFunctionConcurrency()", expected: 7) {
                do { Benchmark.consume(try await path.function("a").concurrency.deleteFunctionConcurrency()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Function.Concurrency.getFunctionConcurrency of the chain`() async {
            let path = Self.path(answering: #"{"ReservedConcurrentExecutions":250}"#)
            Self.record("Amazon.Lambda.Path.Function.Concurrency.getFunctionConcurrency()", expected: 8) {
                do { Benchmark.consume(try await path.function("a").concurrency.getFunctionConcurrency()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Function.EventInvokeConfig.getFunctionEventInvokeConfig of the chain`() async {
            let path = Self.path(
                answering:
                    #"{"DestinationConfig":{"OnFailure":{"Destination":"arn:aws:sqs:us-east-2:123456789012:failed-invocations"},"OnSuccess":{}},"FunctionArn":"arn:aws:lambda:us-east-2:123456789012:function:my-function:BLUE","LastModified":1479757760.006,"MaximumEventAgeInSeconds":3600,"MaximumRetryAttempts":0}"#
            )
            Self.record("Amazon.Lambda.Path.Function.EventInvokeConfig.getFunctionEventInvokeConfig(qualifier:)", expected: 12) {
                do { Benchmark.consume(try await path.function("a").eventInvokeConfig.getFunctionEventInvokeConfig()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Function.EventInvokeConfig.updateFunctionEventInvokeConfig of the chain`() async {
            let path = Self.path(
                answering:
                    #"{"DestinationConfig":{"OnFailure":{"Destination":"arn:aws:sqs:us-east-2:123456789012:destination"},"OnSuccess":{}},"FunctionArn":"arn:aws:lambda:us-east-2:123456789012:function:my-function:$LATEST","LastModified":1573687896.493,"MaximumEventAgeInSeconds":3600,"MaximumRetryAttempts":0}"#
            )
            Self.record("Amazon.Lambda.Path.Function.EventInvokeConfig.updateFunctionEventInvokeConfig(_:_:)", expected: 18) {
                do { Benchmark.consume(try await path.function("a").eventInvokeConfig.updateFunctionEventInvokeConfig(.init(), .init())) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Function.EventInvokeConfig.putFunctionEventInvokeConfig of the chain`() async {
            let path = Self.path(
                answering:
                    #"{"DestinationConfig":{"OnFailure":{},"OnSuccess":{}},"FunctionArn":"arn:aws:lambda:us-east-2:123456789012:function:my-function:$LATEST","LastModified":1479757760.006,"MaximumEventAgeInSeconds":3600,"MaximumRetryAttempts":0}"#
            )
            Self.record("Amazon.Lambda.Path.Function.EventInvokeConfig.putFunctionEventInvokeConfig(_:_:)", expected: 17) {
                do { Benchmark.consume(try await path.function("a").eventInvokeConfig.putFunctionEventInvokeConfig(.init(), .init())) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Function.EventInvokeConfig.deleteFunctionEventInvokeConfig of the chain`() async {
            let path = Self.path(answering: #"{}"#)
            Self.record("Amazon.Lambda.Path.Function.EventInvokeConfig.deleteFunctionEventInvokeConfig(qualifier:)", expected: 7) {
                do { Benchmark.consume(try await path.function("a").eventInvokeConfig.deleteFunctionEventInvokeConfig()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Function.EventInvokeConfig.List.listFunctionEventInvokeConfigs of the chain`() async {
            let path = Self.path(
                answering:
                    #"{"FunctionEventInvokeConfigs":[{"FunctionArn":"arn:aws:lambda:us-east-2:123456789012:function:my-function:GREEN","LastModified":1577824406.719,"MaximumEventAgeInSeconds":1800,"MaximumRetryAttempts":2},{"FunctionArn":"arn:aws:lambda:us-east-2:123456789012:function:my-function:BLUE","LastModified":1577824396.653,"MaximumEventAgeInSeconds":3600,"MaximumRetryAttempts":0}]}"#
            )
            Self.record("Amazon.Lambda.Path.Function.EventInvokeConfig.List.listFunctionEventInvokeConfigs(marker:maxItems:)", expected: 16) {
                do { Benchmark.consume(try await path.function("a").eventInvokeConfig.list.listFunctionEventInvokeConfigs()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Function.Configuration.getFunctionConfiguration of the chain`() async {
            let path = Self.path(
                answering:
                    #"{"CodeSha256":"YFgDgEKG3ugvF1+pX64gV6tu9qNuIYNUdgJm8nCxsm4=","CodeSize":5797206,"Description":"Process image objects from Amazon S3.","DurableConfig":{"ExecutionTimeout":31622400,"RetentionPeriodInDays":30},"Environment":{"Variables":{"BUCKET":"my-bucket-1xpuxmplzrlbh","PREFIX":"inbound"}},"FunctionArn":"arn:aws:lambda:us-west-2:123456789012:function:my-function","FunctionName":"my-function","Handler":"index.handler","KMSKeyArn":"arn:aws:kms:us-west-2:123456789012:key/b0844d6c-xmpl-4463-97a4-d49f50839966","LastModified":"2020-04-10T19:06:32.563+0000","LastUpdateStatus":"Successful","MemorySize":256,"RevisionId":"b75dcd81-xmpl-48a8-a75a-93ba8b5b9727","Role":"arn:aws:iam::123456789012:role/lambda-role","Runtime":"nodejs12.x","State":"Active","Timeout":15,"TracingConfig":{"Mode":"Active"},"Version":"$LATEST"}"#
            )
            Self.record("Amazon.Lambda.Path.Function.Configuration.getFunctionConfiguration(qualifier:)", expected: 26) {
                do { Benchmark.consume(try await path.function("a").configuration.getFunctionConfiguration()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Function.Configuration.updateFunctionConfiguration of the chain`() async {
            let path = Self.path(
                answering:
                    #"{"CodeSha256":"PFn4S+er27qk+UuZSTKEQfNKG/XNn7QJs90mJgq6oH8=","CodeSize":308,"Description":"","DurableConfig":{"ExecutionTimeout":3600,"RetentionPeriodInDays":45},"FunctionArn":"arn:aws:lambda:us-east-2:123456789012:function:my-function","FunctionName":"my-function","Handler":"index.handler","LastModified":"2019-08-14T22:26:11.234+0000","MemorySize":256,"RevisionId":"873282ed-xmpl-4dc8-a069-d0c647e470c6","Role":"arn:aws:iam::123456789012:role/lambda-role","Runtime":"nodejs12.x","Timeout":3,"TracingConfig":{"Mode":"PassThrough"},"Version":"$LATEST"}"#
            )
            Self.record(
                "Amazon.Lambda.Path.Function.Configuration.updateFunctionConfiguration(role:handler:description:timeout:memorySize:vpcConfig:environment:runtime:deadLetterConfig:kmsKeyArn:tracingConfig:revisionId:layers:fileSystemConfigs:imageConfig:ephemeralStorage:snapStart:loggingConfig:capacityProviderConfig:durableConfig:runtimeConfig:acceleratorConfig:)",
                expected: 26
            ) {
                do { Benchmark.consume(try await path.function("a").configuration.updateFunctionConfiguration()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Function.RecursionConfig.getFunctionRecursionConfig of the chain`() async {
            let path = Self.path(answering: #"{}"#)
            Self.record("Amazon.Lambda.Path.Function.RecursionConfig.getFunctionRecursionConfig()", expected: 7) {
                do { Benchmark.consume(try await path.function("a").recursionConfig.getFunctionRecursionConfig()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Function.RecursionConfig.putFunctionRecursionConfig of the chain`() async {
            let path = Self.path(answering: #"{}"#)
            Self.record("Amazon.Lambda.Path.Function.RecursionConfig.putFunctionRecursionConfig(recursiveLoop:)", expected: 14) {
                do { Benchmark.consume(try await path.function("a").recursionConfig.putFunctionRecursionConfig(recursiveLoop: .allow)) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Function.FunctionScalingConfig.getFunctionScalingConfig of the chain`() async {
            let path = Self.path(answering: #"{}"#)
            Self.record("Amazon.Lambda.Path.Function.FunctionScalingConfig.getFunctionScalingConfig(qualifier:)", expected: 11) {
                do { Benchmark.consume(try await path.function("a").functionScalingConfig.getFunctionScalingConfig(qualifier: "a")) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Function.FunctionScalingConfig.putFunctionScalingConfig of the chain`() async {
            let path = Self.path(answering: #"{}"#)
            Self.record("Amazon.Lambda.Path.Function.FunctionScalingConfig.putFunctionScalingConfig(_:_:)", expected: 16) {
                do { Benchmark.consume(try await path.function("a").functionScalingConfig.putFunctionScalingConfig(.init(qualifier: "a"), .init())) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Function.RuntimeManagementConfig.getRuntimeManagementConfig of the chain`() async {
            let path = Self.path(answering: #"{}"#)
            Self.record("Amazon.Lambda.Path.Function.RuntimeManagementConfig.getRuntimeManagementConfig(qualifier:)", expected: 7) {
                do { Benchmark.consume(try await path.function("a").runtimeManagementConfig.getRuntimeManagementConfig()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Function.RuntimeManagementConfig.putRuntimeManagementConfig of the chain`() async {
            let path = Self.path(answering: #"{}"#)
            Self.record("Amazon.Lambda.Path.Function.RuntimeManagementConfig.putRuntimeManagementConfig(_:_:)", expected: 15) {
                do { Benchmark.consume(try await path.function("a").runtimeManagementConfig.putRuntimeManagementConfig(.init(), .init(updateRuntimeOn: .auto))) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Function.DurableExecutions.listDurableExecutionsByFunction of the chain`() async {
            let path = Self.path(answering: #"{}"#)
            Self.record(
                "Amazon.Lambda.Path.Function.DurableExecutions.listDurableExecutionsByFunction(qualifier:durableExecutionName:statuses:startedAfter:startedBefore:reverseOrder:marker:maxItems:)",
                expected: 13
            ) {
                do { Benchmark.consume(try await path.function("a").durableExecutions.listDurableExecutionsByFunction()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Function.DurableExecutions.Stop.stopDurableExecutionsByFunction of the chain`() async {
            let path = Self.path(answering: #"{}"#)
            Self.record("Amazon.Lambda.Path.Function.DurableExecutions.Stop.stopDurableExecutionsByFunction(_:_:)", expected: 15) {
                do { Benchmark.consume(try await path.function("a").durableExecutions.stop.stopDurableExecutionsByFunction(.init(), .init(executionStatuses: []))) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Function.Urls.listFunctionUrlConfigs of the chain`() async {
            let path = Self.path(answering: #"{}"#)
            Self.record("Amazon.Lambda.Path.Function.Urls.listFunctionUrlConfigs(marker:maxItems:)", expected: 8) {
                do { Benchmark.consume(try await path.function("a").urls.listFunctionUrlConfigs()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Function.Versions.listVersionsByFunction of the chain`() async {
            let path = Self.path(
                answering:
                    #"{"Versions":[{"CodeSha256":"YFgDgEKG3ugvF1+pX64gV6tu9qNuIYNUdgJm8nCxsm4=","CodeSize":5797206,"Description":"Process image objects from Amazon S3.","DurableConfig":{"ExecutionTimeout":31622400,"RetentionPeriodInDays":30},"Environment":{"Variables":{"BUCKET":"my-bucket-1xpuxmplzrlbh","PREFIX":"inbound"}},"FunctionArn":"arn:aws:lambda:us-west-2:123456789012:function:my-function","FunctionName":"my-function","Handler":"index.handler","KMSKeyArn":"arn:aws:kms:us-west-2:123456789012:key/b0844d6c-xmpl-4463-97a4-d49f50839966","LastModified":"2020-04-10T19:06:32.563+0000","MemorySize":256,"RevisionId":"850ca006-2d98-4ff4-86db-8766e9d32fe9","Role":"arn:aws:iam::123456789012:role/lambda-role","Runtime":"nodejs12.x","Timeout":15,"TracingConfig":{"Mode":"Active"},"Version":"$LATEST"},{"CodeSha256":"YFgDgEKG3ugvF1+pX64gV6tu9qNuIYNUdgJm8nCxsm4=","CodeSize":5797206,"Description":"Process image objects from Amazon S3.","DurableConfig":{"ExecutionTimeout":31622400,"RetentionPeriodInDays":30},"Environment":{"Variables":{"BUCKET":"my-bucket-1xpuxmplzrlbh","PREFIX":"inbound"}},"FunctionArn":"arn:aws:lambda:us-west-2:123456789012:function:my-function","FunctionName":"my-function","Handler":"index.handler","KMSKeyArn":"arn:aws:kms:us-west-2:123456789012:key/b0844d6c-xmpl-4463-97a4-d49f50839966","LastModified":"2020-04-10T19:06:32.563+0000","MemorySize":256,"RevisionId":"b75dcd81-xmpl-48a8-a75a-93ba8b5b9727","Role":"arn:aws:iam::123456789012:role/lambda-role","Runtime":"nodejs12.x","Timeout":5,"TracingConfig":{"Mode":"Active"},"Version":"1"}]}"#
            )
            Self.record("Amazon.Lambda.Path.Function.Versions.listVersionsByFunction(marker:maxItems:)", expected: 32) {
                do { Benchmark.consume(try await path.function("a").versions.listVersionsByFunction()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Function.Versions.publishVersion of the chain`() async {
            let path = Self.path(
                answering:
                    #"{"CodeSha256":"YFgDgEKG3ugvF1+pX64gV6tu9qNuIYNUdgJm8nCxsm4=","CodeSize":5797206,"Description":"Process image objects from Amazon S3.","Environment":{"Variables":{"BUCKET":"my-bucket-1xpuxmplzrlbh","PREFIX":"inbound"}},"FunctionArn":"arn:aws:lambda:us-west-2:123456789012:function:my-function","FunctionName":"my-function","Handler":"index.handler","KMSKeyArn":"arn:aws:kms:us-west-2:123456789012:key/b0844d6c-xmpl-4463-97a4-d49f50839966","LastModified":"2020-04-10T19:06:32.563+0000","LastUpdateStatus":"Successful","MemorySize":256,"RevisionId":"b75dcd81-xmpl-48a8-a75a-93ba8b5b9727","Role":"arn:aws:iam::123456789012:role/lambda-role","Runtime":"nodejs12.x","State":"Active","Timeout":5,"TracingConfig":{"Mode":"Active"},"Version":"1"}"#
            )
            Self.record("Amazon.Lambda.Path.Function.Versions.publishVersion(codeSha256:description:revisionId:publishTo:)", expected: 30) {
                do { Benchmark.consume(try await path.function("a").versions.publishVersion()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Function.Code.updateFunctionCode of the chain`() async {
            let path = Self.path(
                answering:
                    #"{"CodeSha256":"PFn4S+er27qk+UuZSTKEQfNKG/XNn7QJs90mJgq6oH8=","CodeSize":308,"Description":"","FunctionArn":"arn:aws:lambda:us-east-2:123456789012:function:my-function","FunctionName":"my-function","Handler":"index.handler","LastModified":"2019-08-14T22:26:11.234+0000","MemorySize":128,"RevisionId":"873282ed-xmpl-4dc8-a069-d0c647e470c6","Role":"arn:aws:iam::123456789012:role/lambda-role","Runtime":"nodejs12.x","Timeout":3,"TracingConfig":{"Mode":"PassThrough"},"Version":"$LATEST"}"#
            )
            Self.record(
                "Amazon.Lambda.Path.Function.Code.updateFunctionCode(zipFile:s3Bucket:s3Key:s3ObjectVersion:s3ObjectStorageMode:imageUri:architectures:publish:publishTo:dryRun:revisionId:sourceKmsKeyArn:)",
                expected: 24
            ) {
                do { Benchmark.consume(try await path.function("a").code.updateFunctionCode()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Function.Statement.removePermission of the chain`() async {
            let path = Self.path(answering: #"{}"#)
            Self.record("Amazon.Lambda.Path.Function.Statement.removePermission(qualifier:revisionId:)", expected: 8) {
                do { Benchmark.consume(try await path.function("a").statement("a").removePermission()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call DurableExecutionArn.checkpointDurableExecution of the chain`() async {
            let path = Self.path(answering: #"{}"#)
            Self.record("Amazon.Lambda.Path.DurableExecutionArn.checkpointDurableExecution(checkpointToken:updates:clientToken:)", expected: 15) {
                do { Benchmark.consume(try await path.durableExecutionArn("a").checkpointDurableExecution(checkpointToken: "a")) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call DurableExecutionArn.getDurableExecution of the chain`() async {
            let path = Self.path(answering: #"{}"#)
            Self.record("Amazon.Lambda.Path.DurableExecutionArn.getDurableExecution(includeExecutionData:)", expected: 8) {
                do { Benchmark.consume(try await path.durableExecutionArn("a").getDurableExecution()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call DurableExecutionArn.deleteDurableExecution of the chain`() async {
            let path = Self.path(answering: #"{}"#)
            Self.record("Amazon.Lambda.Path.DurableExecutionArn.deleteDurableExecution()", expected: 7) {
                do { Benchmark.consume(try await path.durableExecutionArn("a").deleteDurableExecution()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call DurableExecutionArn.pauseDurableExecution of the chain`() async {
            let path = Self.path(answering: #"{}"#)
            Self.record("Amazon.Lambda.Path.DurableExecutionArn.pauseDurableExecution(clientToken:reason:executionTimeoutPaused:)", expected: 13) {
                do { Benchmark.consume(try await path.durableExecutionArn("a").pauseDurableExecution()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call DurableExecutionArn.resumeDurableExecution of the chain`() async {
            let path = Self.path(answering: #"{}"#)
            Self.record("Amazon.Lambda.Path.DurableExecutionArn.resumeDurableExecution(clientToken:reason:)", expected: 13) {
                do { Benchmark.consume(try await path.durableExecutionArn("a").resumeDurableExecution()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call DurableExecutionArn.stopDurableExecution of the chain`() async {
            let path = Self.path(answering: #"{}"#)
            Self.record("Amazon.Lambda.Path.DurableExecutionArn.stopDurableExecution(errorMessage:errorType:errorData:stackTrace:)", expected: 16) {
                do { Benchmark.consume(try await path.durableExecutionArn("a").stopDurableExecution()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call DurableExecutionArn.History.getDurableExecutionHistory of the chain`() async {
            let path = Self.path(answering: #"{}"#)
            Self.record("Amazon.Lambda.Path.DurableExecutionArn.History.getDurableExecutionHistory(includeExecutionData:maxItems:marker:reverseOrder:)", expected: 9) {
                do { Benchmark.consume(try await path.durableExecutionArn("a").history.getDurableExecutionHistory()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call DurableExecutionArn.State.getDurableExecutionState of the chain`() async {
            let path = Self.path(answering: #"{}"#)
            Self.record("Amazon.Lambda.Path.DurableExecutionArn.State.getDurableExecutionState(checkpointToken:marker:maxItems:)", expected: 14) {
                do { Benchmark.consume(try await path.durableExecutionArn("a").state.getDurableExecutionState(checkpointToken: "a")) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call CapacityProvider.getCapacityProvider of the chain`() async {
            let path = Self.path(answering: #"{}"#)
            Self.record("Amazon.Lambda.Path.CapacityProvider.getCapacityProvider()", expected: 8) {
                do { Benchmark.consume(try await path.capacityProvider("a").getCapacityProvider()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call CapacityProvider.updateCapacityProvider of the chain`() async {
            let path = Self.path(answering: #"{}"#)
            Self.record("Amazon.Lambda.Path.CapacityProvider.updateCapacityProvider(capacityProviderScalingConfig:propagateTags:telemetryConfig:)", expected: 15) {
                do { Benchmark.consume(try await path.capacityProvider("a").updateCapacityProvider()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call CapacityProvider.deleteCapacityProvider of the chain`() async {
            let path = Self.path(answering: #"{}"#)
            Self.record("Amazon.Lambda.Path.CapacityProvider.deleteCapacityProvider()", expected: 8) {
                do { Benchmark.consume(try await path.capacityProvider("a").deleteCapacityProvider()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call CapacityProvider.FunctionVersions.listFunctionVersionsByCapacityProvider of the chain`() async {
            let path = Self.path(answering: #"{}"#)
            Self.record("Amazon.Lambda.Path.CapacityProvider.FunctionVersions.listFunctionVersionsByCapacityProvider(marker:maxItems:)", expected: 9) {
                do { Benchmark.consume(try await path.capacityProvider("a").functionVersions.listFunctionVersionsByCapacityProvider()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call CodeSigningConfigArn.getCodeSigningConfig of the chain`() async {
            let path = Self.path(answering: #"{}"#)
            Self.record("Amazon.Lambda.Path.CodeSigningConfigArn.getCodeSigningConfig()", expected: 7) {
                do { Benchmark.consume(try await path.codeSigningConfigArn("a").getCodeSigningConfig()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call CodeSigningConfigArn.updateCodeSigningConfig of the chain`() async {
            let path = Self.path(answering: #"{}"#)
            Self.record("Amazon.Lambda.Path.CodeSigningConfigArn.updateCodeSigningConfig(description:allowedPublishers:codeSigningPolicies:)", expected: 12) {
                do { Benchmark.consume(try await path.codeSigningConfigArn("a").updateCodeSigningConfig()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call CodeSigningConfigArn.deleteCodeSigningConfig of the chain`() async {
            let path = Self.path(answering: #"{}"#)
            Self.record("Amazon.Lambda.Path.CodeSigningConfigArn.deleteCodeSigningConfig()", expected: 6) {
                do { Benchmark.consume(try await path.codeSigningConfigArn("a").deleteCodeSigningConfig()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call CodeSigningConfigArn.Functions.listFunctionsByCodeSigningConfig of the chain`() async {
            let path = Self.path(answering: #"{}"#)
            Self.record("Amazon.Lambda.Path.CodeSigningConfigArn.Functions.listFunctionsByCodeSigningConfig(marker:maxItems:)", expected: 8) {
                do { Benchmark.consume(try await path.codeSigningConfigArn("a").functions.listFunctionsByCodeSigningConfig()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Uuid.getEventSourceMapping of the chain`() async {
            let path = Self.path(
                answering:
                    #"{"BatchSize":500,"BisectBatchOnFunctionError":false,"DestinationConfig":{},"EventSourceArn":"arn:aws:sqs:us-east-2:123456789012:mySQSqueue","FunctionArn":"arn:aws:lambda:us-east-2:123456789012:function:myFunction","LastModified":1479757760.006,"LastProcessingResult":"No records processed","MaximumRecordAgeInSeconds":604800,"MaximumRetryAttempts":10000,"State":"Creating","StateTransitionReason":"User action","UUID":"14e0db71-xmpl-4eb5-b481-8945cf9d10c2"}"#
            )
            Self.record("Amazon.Lambda.Path.Uuid.getEventSourceMapping()", expected: 20) {
                do { Benchmark.consume(try await path.uuid("a").getEventSourceMapping()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Uuid.updateEventSourceMapping of the chain`() async {
            let path = Self.path(
                answering:
                    #"{"BatchSize":123,"EventSourceArn":"arn:aws:s3:::examplebucket/*","FunctionArn":"arn:aws:lambda:us-west-2:123456789012:function:myFunction","LastModified":1479757760.006,"LastProcessingResult":"","State":"","StateTransitionReason":"","UUID":"a1b2c3d4-5678-90ab-cdef-11111EXAMPLE"}"#
            )
            Self.record(
                "Amazon.Lambda.Path.Uuid.updateEventSourceMapping(functionName:enabled:batchSize:filterCriteria:kmsKeyArn:metricsConfig:loggingConfig:scalingConfig:maximumBatchingWindowInSeconds:parallelizationFactor:destinationConfig:maximumRecordAgeInSeconds:bisectBatchOnFunctionError:maximumRetryAttempts:tumblingWindowInSeconds:sourceAccessConfigurations:functionResponseTypes:amazonManagedKafkaEventSourceConfig:selfManagedKafkaEventSourceConfig:documentDbEventSourceConfig:provisionedPollerConfig:)",
                expected: 23
            ) {
                do { Benchmark.consume(try await path.uuid("a").updateEventSourceMapping()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Uuid.deleteEventSourceMapping of the chain`() async {
            let path = Self.path(
                answering:
                    #"{"BatchSize":5,"EventSourceArn":"arn:aws:sqs:us-west-2:123456789012:my-queue","FunctionArn":"arn:aws:lambda:us-east-2:123456789012:function:my-function","LastModified":1479757760.006,"State":"Enabled","StateTransitionReason":"USER_INITIATED","UUID":"14e0db71-xmpl-4eb5-b481-8945cf9d10c2"}"#
            )
            Self.record("Amazon.Lambda.Path.Uuid.deleteEventSourceMapping()", expected: 14) {
                do { Benchmark.consume(try await path.uuid("a").deleteEventSourceMapping()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call ResourceArn.getResourcePolicy of the chain`() async {
            let path = Self.path(answering: #"{}"#)
            Self.record("Amazon.Lambda.Path.ResourceArn.getResourcePolicy()", expected: 5) {
                do { Benchmark.consume(try await path.resourceArn("a").getResourcePolicy()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call ResourceArn.putResourcePolicy of the chain`() async {
            let path = Self.path(answering: #"{}"#)
            Self.record("Amazon.Lambda.Path.ResourceArn.putResourcePolicy(policy:revisionId:)", expected: 11) {
                do { Benchmark.consume(try await path.resourceArn("a").putResourcePolicy(policy: "a")) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call ResourceArn.deleteResourcePolicy of the chain`() async {
            let path = Self.path(answering: #"{}"#)
            Self.record("Amazon.Lambda.Path.ResourceArn.deleteResourcePolicy(revisionId:)", expected: 5) {
                do { Benchmark.consume(try await path.resourceArn("a").deleteResourcePolicy()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Resource.listTags of the chain`() async {
            let path = Self.path(answering: #"{"Tags":{"Category":"Web Tools","Department":"Sales"}}"#)
            Self.record("Amazon.Lambda.Path.Resource.listTags()", expected: 7) {
                do { Benchmark.consume(try await path.resource("a").listTags()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Resource.tagResource of the chain`() async {
            let path = Self.path(answering: #"{}"#)
            Self.record("Amazon.Lambda.Path.Resource.tagResource(tags:)", expected: 11) {
                do { Benchmark.consume(try await path.resource("a").tagResource(tags: [:])) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Resource.untagResource of the chain`() async {
            let path = Self.path(answering: #"{}"#)
            Self.record("Amazon.Lambda.Path.Resource.untagResource(tagKeys:)", expected: 10) {
                do { Benchmark.consume(try await path.resource("a").untagResource(tagKeys: [])) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Callback.sendDurableExecutionCallbackFailure of the chain`() async {
            let path = Self.path(answering: #"{}"#)
            Self.record("Amazon.Lambda.Path.Callback.sendDurableExecutionCallbackFailure(errorMessage:errorType:errorData:stackTrace:)", expected: 15) {
                do { Benchmark.consume(try await path.callback("a").sendDurableExecutionCallbackFailure()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Callback.sendDurableExecutionCallbackHeartbeat of the chain`() async {
            let path = Self.path(answering: #"{}"#)
            Self.record("Amazon.Lambda.Path.Callback.sendDurableExecutionCallbackHeartbeat()", expected: 8) {
                do { Benchmark.consume(try await path.callback("a").sendDurableExecutionCallbackHeartbeat()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Callback.sendDurableExecutionCallbackSuccess of the chain`() async {
            let path = Self.path(answering: #"{}"#)
            Self.record("Amazon.Lambda.Path.Callback.sendDurableExecutionCallbackSuccess(_:)", expected: 10) {
                do { Benchmark.consume(try await path.callback("a").sendDurableExecutionCallbackSuccess([])) } catch {}
            }
        }
    }
#endif
