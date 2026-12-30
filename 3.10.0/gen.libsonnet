{
  admissionController: {
    antiAffinity: {
      // Pod antiAffinities toggle. Enabled by default but can be disabled if you want to schedule pods to the same node.
      //
      // Default: `true`
      withEnabled(enabled): { admissionController+: { antiAffinity+: { enabled: enabled } } },
    },
    autoscaling: {
      // Configurable scaling behavior
      withBehavior(behavior): { admissionController+: { autoscaling+: { behavior: behavior } } },
      // Configurable scaling behavior
      //
      // **Note:** This function merges passed data with existing values
      withBehaviorMixin(behavior): { admissionController+: { autoscaling+: { behavior+: behavior } } },
      // Enable horizontal pod autoscaling
      //
      // Default: `false`
      withEnabled(enabled): { admissionController+: { autoscaling+: { enabled: enabled } } },
      // Maximum number of pods
      //
      // Default: `10`
      withMaxReplicas(maxReplicas): { admissionController+: { autoscaling+: { maxReplicas: maxReplicas } } },
      // Minimum number of pods
      //
      // Default: `1`
      withMinReplicas(minReplicas): { admissionController+: { autoscaling+: { minReplicas: minReplicas } } },
      // Target CPU utilization percentage
      //
      // Default: `80`
      withTargetCPUUtilizationPercentage(targetCPUUtilizationPercentage): { admissionController+: { autoscaling+: { targetCPUUtilizationPercentage: targetCPUUtilizationPercentage } } },
      // (int) Target memory utilization percentage
      withTargetMemoryUtilizationPercentage(targetMemoryUtilizationPercentage): { admissionController+: { autoscaling+: { targetMemoryUtilizationPercentage: targetMemoryUtilizationPercentage } } },
    },
    caCertificates: {
      // CA certificates to use with Kyverno deployments This value is expected to be one large string of CA certificates
      withData(data): { admissionController+: { caCertificates+: { data: data } } },
      // Volume to be mounted for CA certificates Not used when `.Values.admissionController.caCertificates.data` is defined
      withVolume(volume): { admissionController+: { caCertificates+: { volume: volume } } },
      // Volume to be mounted for CA certificates Not used when `.Values.admissionController.caCertificates.data` is defined
      //
      // **Note:** This function merges passed data with existing values
      withVolumeMixin(volume): { admissionController+: { caCertificates+: { volume+: volume } } },
    },
    // Configure cert-manager to manage TLS certificates. When enabled, cert-manager Certificate resources will be created to provision the TLS certificates for the admission controller. Requires cert-manager to be installed in the cluster. Takes precedence over createSelfSignedCert when enabled.
    certManager: {
      // CA certificate configuration
      ca: {
        // Duration of the CA certificate (default 10 years)
        //
        // Default: `"87600h"`
        withDuration(duration): { admissionController+: { certManager+: { ca+: { duration: duration } } } },
        // Time before expiry to renew the CA certificate (default 30 days)
        //
        // Default: `"720h"`
        withRenewBefore(renewBefore): { admissionController+: { certManager+: { ca+: { renewBefore: renewBefore } } } },
      },
      // Reference to an existing issuer for signing CA certificates. Only used when createSelfSignedIssuer is false.
      issuerRef: {
        // Group of the issuer
        //
        // Default: `"cert-manager.io"`
        withGroup(group): { admissionController+: { certManager+: { issuerRef+: { group: group } } } },
        // Kind of the issuer (ClusterIssuer or Issuer)
        //
        // Default: `"ClusterIssuer"`
        withKind(kind): { admissionController+: { certManager+: { issuerRef+: { kind: kind } } } },
        // Name of the issuer
        //
        // Default: `""`
        withName(name): { admissionController+: { certManager+: { issuerRef+: { name: name } } } },
      },
      // TLS certificate configuration
      tls: {
        // Duration of the TLS certificate (default 1 year)
        //
        // Default: `"8760h"`
        withDuration(duration): { admissionController+: { certManager+: { tls+: { duration: duration } } } },
        // Time before expiry to renew the TLS certificate (default 30 days)
        //
        // Default: `"720h"`
        withRenewBefore(renewBefore): { admissionController+: { certManager+: { tls+: { renewBefore: renewBefore } } } },
      },
      // Key algorithm for certificates (RSA, ECDSA, Ed25519)
      //
      // Default: `"RSA"`
      withAlgorithm(algorithm): { admissionController+: { certManager+: { algorithm: algorithm } } },
      // CA certificate configuration
      withCa(ca): { admissionController+: { certManager+: { ca: ca } } },
      // CA certificate configuration
      //
      // **Note:** This function merges passed data with existing values
      withCaMixin(ca): { admissionController+: { certManager+: { ca+: ca } } },
      // Create a self-signed ClusterIssuer for CA generation. Set to false if you want to use an existing issuer specified in issuerRef.
      //
      // Default: `true`
      withCreateSelfSignedIssuer(createSelfSignedIssuer): { admissionController+: { certManager+: { createSelfSignedIssuer: createSelfSignedIssuer } } },
      // Enable cert-manager integration for certificate management
      //
      // Default: `false`
      withEnabled(enabled): { admissionController+: { certManager+: { enabled: enabled } } },
      // Reference to an existing issuer for signing CA certificates. Only used when createSelfSignedIssuer is false.
      withIssuerRef(issuerRef): { admissionController+: { certManager+: { issuerRef: issuerRef } } },
      // Reference to an existing issuer for signing CA certificates. Only used when createSelfSignedIssuer is false.
      //
      // **Note:** This function merges passed data with existing values
      withIssuerRefMixin(issuerRef): { admissionController+: { certManager+: { issuerRef+: issuerRef } } },
      // Key size for RSA (2048, 4096) or ECDSA (256, 384). Ignored for Ed25519.
      //
      // Default: `2048`
      withSize(size): { admissionController+: { certManager+: { size: size } } },
      // TLS certificate configuration
      withTls(tls): { admissionController+: { certManager+: { tls: tls } } },
      // TLS certificate configuration
      //
      // **Note:** This function merges passed data with existing values
      withTlsMixin(tls): { admissionController+: { certManager+: { tls+: tls } } },
    },
    container: {
      image: {
        // Default: `"reg.kyverno.io"`
        withDefaultRegistry(defaultRegistry): { admissionController+: { container+: { image+: { defaultRegistry: defaultRegistry } } } },
        // Image pull policy
        //
        // Default: `"IfNotPresent"`
        withPullPolicy(pullPolicy): { admissionController+: { container+: { image+: { pullPolicy: pullPolicy } } } },
        // Image registry
        withRegistry(registry): { admissionController+: { container+: { image+: { registry: registry } } } },
        // Image repository
        //
        // Default: `"kyverno/kyverno"`
        withRepository(repository): { admissionController+: { container+: { image+: { repository: repository } } } },
        // (string) Image tag Defaults to appVersion in Chart.yaml if omitted
        //
        // Default: `"v1.20.0"`
        withTag(tag): { admissionController+: { container+: { image+: { tag: tag } } } },
      },
      // Transforms each element using the function f.
      mapExtraEnvVars(f): { admissionController+: { container+: { extraEnvVars: std.map(f, super.extraEnvVars) } } },
      resources: {
        // Pod resource limits
        limits: {
          // Default: `"384Mi"`
          withMemory(memory): { admissionController+: { container+: { resources+: { limits+: { memory: memory } } } } },
        },
        // Pod resource requests
        requests: {
          // Default: `"100m"`
          withCpu(cpu): { admissionController+: { container+: { resources+: { requests+: { cpu: cpu } } } } },
          // Default: `"128Mi"`
          withMemory(memory): { admissionController+: { container+: { resources+: { requests+: { memory: memory } } } } },
        },
        // Pod resource limits
        withLimits(limits): { admissionController+: { container+: { resources+: { limits: limits } } } },
        // Pod resource limits
        //
        // **Note:** This function merges passed data with existing values
        withLimitsMixin(limits): { admissionController+: { container+: { resources+: { limits+: limits } } } },
        // Pod resource requests
        withRequests(requests): { admissionController+: { container+: { resources+: { requests: requests } } } },
        // Pod resource requests
        //
        // **Note:** This function merges passed data with existing values
        withRequestsMixin(requests): { admissionController+: { container+: { resources+: { requests+: requests } } } },
      },
      // Container security context
      securityContext: {
        capabilities: {
          // Transforms each element using the function f.
          mapDrop(f): { admissionController+: { container+: { securityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } } },
          withDrop(drop): { admissionController+: { container+: { securityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } } },
          // **Note:** This function appends passed data to existing values
          withDropMixin(drop): { admissionController+: { container+: { securityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } } },
        },
        seccompProfile: {
          // Default: `"RuntimeDefault"`
          withType(type): { admissionController+: { container+: { securityContext+: { seccompProfile+: { type: type } } } } },
        },
        // Default: `false`
        withAllowPrivilegeEscalation(allowPrivilegeEscalation): { admissionController+: { container+: { securityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } } },
        withCapabilities(capabilities): { admissionController+: { container+: { securityContext+: { capabilities: capabilities } } } },
        // **Note:** This function merges passed data with existing values
        withCapabilitiesMixin(capabilities): { admissionController+: { container+: { securityContext+: { capabilities+: capabilities } } } },
        // Default: `false`
        withPrivileged(privileged): { admissionController+: { container+: { securityContext+: { privileged: privileged } } } },
        // Default: `true`
        withReadOnlyRootFilesystem(readOnlyRootFilesystem): { admissionController+: { container+: { securityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } } },
        // Default: `65534`
        withRunAsGroup(runAsGroup): { admissionController+: { container+: { securityContext+: { runAsGroup: runAsGroup } } } },
        // Default: `true`
        withRunAsNonRoot(runAsNonRoot): { admissionController+: { container+: { securityContext+: { runAsNonRoot: runAsNonRoot } } } },
        // Default: `65534`
        withRunAsUser(runAsUser): { admissionController+: { container+: { securityContext+: { runAsUser: runAsUser } } } },
        withSeccompProfile(seccompProfile): { admissionController+: { container+: { securityContext+: { seccompProfile: seccompProfile } } } },
        // **Note:** This function merges passed data with existing values
        withSeccompProfileMixin(seccompProfile): { admissionController+: { container+: { securityContext+: { seccompProfile+: seccompProfile } } } },
      },
      // Additional container args.
      withExtraArgs(extraArgs): { admissionController+: { container+: { extraArgs: extraArgs } } },
      // Additional container args.
      //
      // **Note:** This function merges passed data with existing values
      withExtraArgsMixin(extraArgs): { admissionController+: { container+: { extraArgs+: extraArgs } } },
      // Additional container environment variables.
      withExtraEnvVars(extraEnvVars): { admissionController+: { container+: { extraEnvVars: if std.isArray(v=extraEnvVars) then extraEnvVars else [extraEnvVars] } } },
      // Additional container environment variables.
      //
      // **Note:** This function appends passed data to existing values
      withExtraEnvVarsMixin(extraEnvVars): { admissionController+: { container+: { extraEnvVars+: if std.isArray(v=extraEnvVars) then extraEnvVars else [extraEnvVars] } } },
      withImage(image): { admissionController+: { container+: { image: image } } },
      // **Note:** This function merges passed data with existing values
      withImageMixin(image): { admissionController+: { container+: { image+: image } } },
      // Container lifecycle hooks (e.g. a preStop sleep for graceful shutdown). The sleep action requires Kubernetes 1.30+.
      withLifecycle(lifecycle): { admissionController+: { container+: { lifecycle: lifecycle } } },
      // Container lifecycle hooks (e.g. a preStop sleep for graceful shutdown). The sleep action requires Kubernetes 1.30+.
      //
      // **Note:** This function merges passed data with existing values
      withLifecycleMixin(lifecycle): { admissionController+: { container+: { lifecycle+: lifecycle } } },
      withResources(resources): { admissionController+: { container+: { resources: resources } } },
      // **Note:** This function merges passed data with existing values
      withResourcesMixin(resources): { admissionController+: { container+: { resources+: resources } } },
      // Container security context
      withSecurityContext(securityContext): { admissionController+: { container+: { securityContext: securityContext } } },
      // Container security context
      //
      // **Note:** This function merges passed data with existing values
      withSecurityContextMixin(securityContext): { admissionController+: { container+: { securityContext+: securityContext } } },
    },
    // Overrides features defined at the root level
    featuresOverride: {
      admissionReports: {
        // Max number of admission reports allowed in flight until the admission controller stops creating new ones
        //
        // Default: `1000`
        withBackPressureThreshold(backPressureThreshold): { admissionController+: { featuresOverride+: { admissionReports+: { backPressureThreshold: backPressureThreshold } } } },
      },
      withAdmissionReports(admissionReports): { admissionController+: { featuresOverride+: { admissionReports: admissionReports } } },
      // **Note:** This function merges passed data with existing values
      withAdmissionReportsMixin(admissionReports): { admissionController+: { featuresOverride+: { admissionReports+: admissionReports } } },
    },
    initContainer: {
      image: {
        // Default: `"reg.kyverno.io"`
        withDefaultRegistry(defaultRegistry): { admissionController+: { initContainer+: { image+: { defaultRegistry: defaultRegistry } } } },
        // (string) Image pull policy If missing, defaults to image.pullPolicy
        withPullPolicy(pullPolicy): { admissionController+: { initContainer+: { image+: { pullPolicy: pullPolicy } } } },
        // Image registry
        withRegistry(registry): { admissionController+: { initContainer+: { image+: { registry: registry } } } },
        // Image repository
        //
        // Default: `"kyverno/kyvernopre"`
        withRepository(repository): { admissionController+: { initContainer+: { image+: { repository: repository } } } },
        // (string) Image tag If missing, defaults to image.tag
        //
        // Default: `"v1.20.0"`
        withTag(tag): { admissionController+: { initContainer+: { image+: { tag: tag } } } },
      },
      // Transforms each element using the function f.
      mapExtraEnvVars(f): { admissionController+: { initContainer+: { extraEnvVars: std.map(f, super.extraEnvVars) } } },
      resources: {
        // Pod resource limits
        limits: {
          // Default: `"100m"`
          withCpu(cpu): { admissionController+: { initContainer+: { resources+: { limits+: { cpu: cpu } } } } },
          // Default: `"256Mi"`
          withMemory(memory): { admissionController+: { initContainer+: { resources+: { limits+: { memory: memory } } } } },
        },
        // Pod resource requests
        requests: {
          // Default: `"10m"`
          withCpu(cpu): { admissionController+: { initContainer+: { resources+: { requests+: { cpu: cpu } } } } },
          // Default: `"64Mi"`
          withMemory(memory): { admissionController+: { initContainer+: { resources+: { requests+: { memory: memory } } } } },
        },
        // Pod resource limits
        withLimits(limits): { admissionController+: { initContainer+: { resources+: { limits: limits } } } },
        // Pod resource limits
        //
        // **Note:** This function merges passed data with existing values
        withLimitsMixin(limits): { admissionController+: { initContainer+: { resources+: { limits+: limits } } } },
        // Pod resource requests
        withRequests(requests): { admissionController+: { initContainer+: { resources+: { requests: requests } } } },
        // Pod resource requests
        //
        // **Note:** This function merges passed data with existing values
        withRequestsMixin(requests): { admissionController+: { initContainer+: { resources+: { requests+: requests } } } },
      },
      // Container security context
      securityContext: {
        capabilities: {
          // Transforms each element using the function f.
          mapDrop(f): { admissionController+: { initContainer+: { securityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } } },
          withDrop(drop): { admissionController+: { initContainer+: { securityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } } },
          // **Note:** This function appends passed data to existing values
          withDropMixin(drop): { admissionController+: { initContainer+: { securityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } } },
        },
        seccompProfile: {
          // Default: `"RuntimeDefault"`
          withType(type): { admissionController+: { initContainer+: { securityContext+: { seccompProfile+: { type: type } } } } },
        },
        // Default: `false`
        withAllowPrivilegeEscalation(allowPrivilegeEscalation): { admissionController+: { initContainer+: { securityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } } },
        withCapabilities(capabilities): { admissionController+: { initContainer+: { securityContext+: { capabilities: capabilities } } } },
        // **Note:** This function merges passed data with existing values
        withCapabilitiesMixin(capabilities): { admissionController+: { initContainer+: { securityContext+: { capabilities+: capabilities } } } },
        // Default: `false`
        withPrivileged(privileged): { admissionController+: { initContainer+: { securityContext+: { privileged: privileged } } } },
        // Default: `true`
        withReadOnlyRootFilesystem(readOnlyRootFilesystem): { admissionController+: { initContainer+: { securityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } } },
        // Default: `65534`
        withRunAsGroup(runAsGroup): { admissionController+: { initContainer+: { securityContext+: { runAsGroup: runAsGroup } } } },
        // Default: `true`
        withRunAsNonRoot(runAsNonRoot): { admissionController+: { initContainer+: { securityContext+: { runAsNonRoot: runAsNonRoot } } } },
        // Default: `65534`
        withRunAsUser(runAsUser): { admissionController+: { initContainer+: { securityContext+: { runAsUser: runAsUser } } } },
        withSeccompProfile(seccompProfile): { admissionController+: { initContainer+: { securityContext+: { seccompProfile: seccompProfile } } } },
        // **Note:** This function merges passed data with existing values
        withSeccompProfileMixin(seccompProfile): { admissionController+: { initContainer+: { securityContext+: { seccompProfile+: seccompProfile } } } },
      },
      // Additional container args.
      withExtraArgs(extraArgs): { admissionController+: { initContainer+: { extraArgs: extraArgs } } },
      // Additional container args.
      //
      // **Note:** This function merges passed data with existing values
      withExtraArgsMixin(extraArgs): { admissionController+: { initContainer+: { extraArgs+: extraArgs } } },
      // Additional container environment variables.
      withExtraEnvVars(extraEnvVars): { admissionController+: { initContainer+: { extraEnvVars: if std.isArray(v=extraEnvVars) then extraEnvVars else [extraEnvVars] } } },
      // Additional container environment variables.
      //
      // **Note:** This function appends passed data to existing values
      withExtraEnvVarsMixin(extraEnvVars): { admissionController+: { initContainer+: { extraEnvVars+: if std.isArray(v=extraEnvVars) then extraEnvVars else [extraEnvVars] } } },
      withImage(image): { admissionController+: { initContainer+: { image: image } } },
      // **Note:** This function merges passed data with existing values
      withImageMixin(image): { admissionController+: { initContainer+: { image+: image } } },
      withResources(resources): { admissionController+: { initContainer+: { resources: resources } } },
      // **Note:** This function merges passed data with existing values
      withResourcesMixin(resources): { admissionController+: { initContainer+: { resources+: resources } } },
      // Container security context
      withSecurityContext(securityContext): { admissionController+: { initContainer+: { securityContext: securityContext } } },
      // Container security context
      //
      // **Note:** This function merges passed data with existing values
      withSecurityContextMixin(securityContext): { admissionController+: { initContainer+: { securityContext+: securityContext } } },
    },
    // Liveness probe. The block is directly forwarded into the deployment, so you can use whatever livenessProbe configuration you want. ref: https://kubernetes.io/docs/tasks/configure-pod-container/configure-liveness-readiness-probes/ (default: See [values.yaml](values.yaml))
    livenessProbe: {
      httpGet: {
        // Default: `"/health/liveness"`
        withPath(path): { admissionController+: { livenessProbe+: { httpGet+: { path: path } } } },
        // Default: `9443`
        withPort(port): { admissionController+: { livenessProbe+: { httpGet+: { port: port } } } },
        // Default: `"HTTPS"`
        withScheme(scheme): { admissionController+: { livenessProbe+: { httpGet+: { scheme: scheme } } } },
      },
      // Default: `2`
      withFailureThreshold(failureThreshold): { admissionController+: { livenessProbe+: { failureThreshold: failureThreshold } } },
      withHttpGet(httpGet): { admissionController+: { livenessProbe+: { httpGet: httpGet } } },
      // **Note:** This function merges passed data with existing values
      withHttpGetMixin(httpGet): { admissionController+: { livenessProbe+: { httpGet+: httpGet } } },
      // Default: `15`
      withInitialDelaySeconds(initialDelaySeconds): { admissionController+: { livenessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Default: `30`
      withPeriodSeconds(periodSeconds): { admissionController+: { livenessProbe+: { periodSeconds: periodSeconds } } },
      // Default: `1`
      withSuccessThreshold(successThreshold): { admissionController+: { livenessProbe+: { successThreshold: successThreshold } } },
      // Default: `5`
      withTimeoutSeconds(timeoutSeconds): { admissionController+: { livenessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    // Transforms each element using the function f.
    mapExtraContainers(f): { admissionController+: { extraContainers: std.map(f, super.extraContainers) } },
    // Transforms each element using the function f.
    mapExtraInitContainers(f): { admissionController+: { extraInitContainers: std.map(f, super.extraInitContainers) } },
    // Transforms each element using the function f.
    mapExtraVolumeMounts(f): { admissionController+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } },
    // Transforms each element using the function f.
    mapExtraVolumes(f): { admissionController+: { extraVolumes: std.map(f, super.extraVolumes) } },
    // Transforms each element using the function f.
    mapImagePullSecrets(f): { admissionController+: { imagePullSecrets: std.map(f, super.imagePullSecrets) } },
    // Transforms each element using the function f.
    mapTolerations(f): { admissionController+: { tolerations: std.map(f, super.tolerations) } },
    // Transforms each element using the function f.
    mapTopologySpreadConstraints(f): { admissionController+: { topologySpreadConstraints: std.map(f, super.topologySpreadConstraints) } },
    metering: {
      // Otel collector endpoint
      //
      // Default: `""`
      withCollector(collector): { admissionController+: { metering+: { collector: collector } } },
      // Otel configuration, can be `prometheus` or `grpc`
      //
      // Default: `"prometheus"`
      withConfig(config): { admissionController+: { metering+: { config: config } } },
      // Otel collector credentials
      //
      // Default: `""`
      withCreds(creds): { admissionController+: { metering+: { creds: creds } } },
      // Disable metrics export
      //
      // Default: `false`
      withDisabled(disabled): { admissionController+: { metering+: { disabled: disabled } } },
      // Prometheus endpoint port
      //
      // Default: `8000`
      withPort(port): { admissionController+: { metering+: { port: port } } },
      // Is TLS required for endpoint
      //
      // Default: `false`
      withSecure(secure): { admissionController+: { metering+: { secure: secure } } },
      // Key algorithm for self-signed TLS certificates. Supported values: RSA, ECDSA, Ed25519
      //
      // Default: `"RSA"`
      withTlsKeyAlgorithm(tlsKeyAlgorithm): { admissionController+: { metering+: { tlsKeyAlgorithm: tlsKeyAlgorithm } } },
    },
    metricsService: {
      // Service annotations.
      withAnnotations(annotations): { admissionController+: { metricsService+: { annotations: annotations } } },
      // Service annotations.
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { admissionController+: { metricsService+: { annotations+: annotations } } },
      // Create service.
      //
      // Default: `true`
      withCreate(create): { admissionController+: { metricsService+: { create: create } } },
      // Service node port. Only used if `type` is `NodePort`.
      withNodePort(nodePort): { admissionController+: { metricsService+: { nodePort: nodePort } } },
      // Service port. Kyverno's metrics server will be exposed at this port.
      //
      // Default: `8000`
      withPort(port): { admissionController+: { metricsService+: { port: port } } },
      // (string) Service traffic distribution policy. Set to `PreferClose` to route traffic to nearby endpoints, reducing latency and cross-zone costs.
      withTrafficDistribution(trafficDistribution): { admissionController+: { metricsService+: { trafficDistribution: trafficDistribution } } },
      // Service type.
      //
      // Default: `"ClusterIP"`
      withType(type): { admissionController+: { metricsService+: { type: type } } },
    },
    networkPolicy: {
      // Transforms each element using the function f.
      mapIngressFrom(f): { admissionController+: { networkPolicy+: { ingressFrom: std.map(f, super.ingressFrom) } } },
      // When true, use a NetworkPolicy to allow ingress to the webhook This is useful on clusters using Calico and/or native k8s network policies in a default-deny setup.
      //
      // Default: `false`
      withEnabled(enabled): { admissionController+: { networkPolicy+: { enabled: enabled } } },
      // A list of valid from selectors according to https://kubernetes.io/docs/concepts/services-networking/network-policies.
      withIngressFrom(ingressFrom): { admissionController+: { networkPolicy+: { ingressFrom: if std.isArray(v=ingressFrom) then ingressFrom else [ingressFrom] } } },
      // A list of valid from selectors according to https://kubernetes.io/docs/concepts/services-networking/network-policies.
      //
      // **Note:** This function appends passed data to existing values
      withIngressFromMixin(ingressFrom): { admissionController+: { networkPolicy+: { ingressFrom+: if std.isArray(v=ingressFrom) then ingressFrom else [ingressFrom] } } },
    },
    // Pod anti affinity constraints. (default: See [values.yaml](values.yaml))
    podAntiAffinity: {
      // Transforms each element using the function f.
      mapPreferredDuringSchedulingIgnoredDuringExecution(f): { admissionController+: { podAntiAffinity+: { preferredDuringSchedulingIgnoredDuringExecution: std.map(f, super.preferredDuringSchedulingIgnoredDuringExecution) } } },
      // Helpers to construct a single item of `preferredDuringSchedulingIgnoredDuringExecution`.
      preferredDuringSchedulingIgnoredDuringExecution: {
        podAffinityTerm: {
          labelSelector: {
            // Transforms each element using the function f.
            mapMatchExpressions(f): { podAffinityTerm+: { labelSelector+: { matchExpressions: std.map(f, super.matchExpressions) } } },
            // Helpers to construct a single item of `matchExpressions`.
            matchExpressions: {
              // Transforms each element using the function f.
              mapValues(f): { values: std.map(f, super.values) },
              // Default: `"app.kubernetes.io/component"`
              withKey(key): { key: key },
              // Default: `"In"`
              withOperator(operator): { operator: operator },
              withValues(values): { values: if std.isArray(v=values) then values else [values] },
              // **Note:** This function appends passed data to existing values
              withValuesMixin(values): { values+: if std.isArray(v=values) then values else [values] },
            },
            withMatchExpressions(matchExpressions): { podAffinityTerm+: { labelSelector+: { matchExpressions: if std.isArray(v=matchExpressions) then matchExpressions else [matchExpressions] } } },
            // **Note:** This function appends passed data to existing values
            withMatchExpressionsMixin(matchExpressions): { podAffinityTerm+: { labelSelector+: { matchExpressions+: if std.isArray(v=matchExpressions) then matchExpressions else [matchExpressions] } } },
          },
          withLabelSelector(labelSelector): { podAffinityTerm+: { labelSelector: labelSelector } },
          // **Note:** This function merges passed data with existing values
          withLabelSelectorMixin(labelSelector): { podAffinityTerm+: { labelSelector+: labelSelector } },
          // Default: `"kubernetes.io/hostname"`
          withTopologyKey(topologyKey): { podAffinityTerm+: { topologyKey: topologyKey } },
        },
        withPodAffinityTerm(podAffinityTerm): { podAffinityTerm: podAffinityTerm },
        // **Note:** This function merges passed data with existing values
        withPodAffinityTermMixin(podAffinityTerm): { podAffinityTerm+: podAffinityTerm },
        // Default: `1`
        withWeight(weight): { weight: weight },
      },
      withPreferredDuringSchedulingIgnoredDuringExecution(preferredDuringSchedulingIgnoredDuringExecution): { admissionController+: { podAntiAffinity+: { preferredDuringSchedulingIgnoredDuringExecution: if std.isArray(v=preferredDuringSchedulingIgnoredDuringExecution) then preferredDuringSchedulingIgnoredDuringExecution else [preferredDuringSchedulingIgnoredDuringExecution] } } },
      // **Note:** This function appends passed data to existing values
      withPreferredDuringSchedulingIgnoredDuringExecutionMixin(preferredDuringSchedulingIgnoredDuringExecution): { admissionController+: { podAntiAffinity+: { preferredDuringSchedulingIgnoredDuringExecution+: if std.isArray(v=preferredDuringSchedulingIgnoredDuringExecution) then preferredDuringSchedulingIgnoredDuringExecution else [preferredDuringSchedulingIgnoredDuringExecution] } } },
    },
    podDisruptionBudget: {
      // Enable PodDisruptionBudget. Will always be enabled if replicas > 1. This non-declarative behavior should ideally be avoided, but changing it now would be breaking.
      //
      // Default: `false`
      withEnabled(enabled): { admissionController+: { podDisruptionBudget+: { enabled: enabled } } },
      // Configures the maximum unavailable pods for disruptions. Cannot be used if `minAvailable` is set.
      withMaxUnavailable(maxUnavailable): { admissionController+: { podDisruptionBudget+: { maxUnavailable: maxUnavailable } } },
      // Configures the minimum available pods for disruptions. Cannot be used if `maxUnavailable` is set.
      //
      // Default: `1`
      withMinAvailable(minAvailable): { admissionController+: { podDisruptionBudget+: { minAvailable: minAvailable } } },
      // Unhealthy pod eviction policy to be used. Possible values are `IfHealthyBudget` or `AlwaysAllow`.
      withUnhealthyPodEvictionPolicy(unhealthyPodEvictionPolicy): { admissionController+: { podDisruptionBudget+: { unhealthyPodEvictionPolicy: unhealthyPodEvictionPolicy } } },
    },
    // Priority level configuration. The block is directly forwarded into the priorityLevelConfiguration, so you can use whatever specification you want. ref: https://kubernetes.io/docs/concepts/cluster-administration/flow-control/#prioritylevelconfiguration (default: See [values.yaml](values.yaml))
    priorityLevelConfigurationSpec: {
      limited: {
        limitResponse: {
          queuing: {
            // Default: `50`
            withQueueLengthLimit(queueLengthLimit): { admissionController+: { priorityLevelConfigurationSpec+: { limited+: { limitResponse+: { queuing+: { queueLengthLimit: queueLengthLimit } } } } } },
          },
          withQueuing(queuing): { admissionController+: { priorityLevelConfigurationSpec+: { limited+: { limitResponse+: { queuing: queuing } } } } },
          // **Note:** This function merges passed data with existing values
          withQueuingMixin(queuing): { admissionController+: { priorityLevelConfigurationSpec+: { limited+: { limitResponse+: { queuing+: queuing } } } } },
          // Default: `"Queue"`
          withType(type): { admissionController+: { priorityLevelConfigurationSpec+: { limited+: { limitResponse+: { type: type } } } } },
        },
        withLimitResponse(limitResponse): { admissionController+: { priorityLevelConfigurationSpec+: { limited+: { limitResponse: limitResponse } } } },
        // **Note:** This function merges passed data with existing values
        withLimitResponseMixin(limitResponse): { admissionController+: { priorityLevelConfigurationSpec+: { limited+: { limitResponse+: limitResponse } } } },
        // Default: `10`
        withNominalConcurrencyShares(nominalConcurrencyShares): { admissionController+: { priorityLevelConfigurationSpec+: { limited+: { nominalConcurrencyShares: nominalConcurrencyShares } } } },
      },
      withLimited(limited): { admissionController+: { priorityLevelConfigurationSpec+: { limited: limited } } },
      // **Note:** This function merges passed data with existing values
      withLimitedMixin(limited): { admissionController+: { priorityLevelConfigurationSpec+: { limited+: limited } } },
      // Default: `"Limited"`
      withType(type): { admissionController+: { priorityLevelConfigurationSpec+: { type: type } } },
    },
    profiling: {
      // Enable profiling
      //
      // Default: `false`
      withEnabled(enabled): { admissionController+: { profiling+: { enabled: enabled } } },
      // Service node port. Only used if `type` is `NodePort`.
      withNodePort(nodePort): { admissionController+: { profiling+: { nodePort: nodePort } } },
      // Profiling endpoint port
      //
      // Default: `6060`
      withPort(port): { admissionController+: { profiling+: { port: port } } },
      // Service type.
      //
      // Default: `"ClusterIP"`
      withServiceType(serviceType): { admissionController+: { profiling+: { serviceType: serviceType } } },
    },
    rbac: {
      clusterRole: {
        // Transforms each element using the function f.
        mapExtraResources(f): { admissionController+: { rbac+: { clusterRole+: { extraResources: std.map(f, super.extraResources) } } } },
        // Extra resource permissions to add in the cluster role
        withExtraResources(extraResources): { admissionController+: { rbac+: { clusterRole+: { extraResources: if std.isArray(v=extraResources) then extraResources else [extraResources] } } } },
        // Extra resource permissions to add in the cluster role
        //
        // **Note:** This function appends passed data to existing values
        withExtraResourcesMixin(extraResources): { admissionController+: { rbac+: { clusterRole+: { extraResources+: if std.isArray(v=extraResources) then extraResources else [extraResources] } } } },
      },
      coreClusterRole: {
        // Transforms each element using the function f.
        mapExtraResources(f): { admissionController+: { rbac+: { coreClusterRole+: { extraResources: std.map(f, super.extraResources) } } } },
        // Extra resource permissions to add in the core cluster role. This was introduced to avoid breaking change in the chart but should ideally be moved in `clusterRole.extraResources`. (default: See [values.yaml](values.yaml))
        withExtraResources(extraResources): { admissionController+: { rbac+: { coreClusterRole+: { extraResources: if std.isArray(v=extraResources) then extraResources else [extraResources] } } } },
        // Extra resource permissions to add in the core cluster role. This was introduced to avoid breaking change in the chart but should ideally be moved in `clusterRole.extraResources`. (default: See [values.yaml](values.yaml))
        //
        // **Note:** This function appends passed data to existing values
        withExtraResourcesMixin(extraResources): { admissionController+: { rbac+: { coreClusterRole+: { extraResources+: if std.isArray(v=extraResources) then extraResources else [extraResources] } } } },
      },
      serviceAccount: {
        // Projected service account token configuration (only used when automountServiceAccountToken is false)
        projectedServiceAccountToken: {
          // Audience for the projected service account token. If not set, the token will have no audience restriction.
          //
          // Default: `""`
          withAudience(audience): { admissionController+: { rbac+: { serviceAccount+: { projectedServiceAccountToken+: { audience: audience } } } } },
          // Token expiration time in seconds. The kubelet will request a new token before the token expires.
          //
          // Default: `3600`
          withExpirationSeconds(expirationSeconds): { admissionController+: { rbac+: { serviceAccount+: { projectedServiceAccountToken+: { expirationSeconds: expirationSeconds } } } } },
        },
        // Annotations for the ServiceAccount
        withAnnotations(annotations): { admissionController+: { rbac+: { serviceAccount+: { annotations: annotations } } } },
        // Annotations for the ServiceAccount
        //
        // **Note:** This function merges passed data with existing values
        withAnnotationsMixin(annotations): { admissionController+: { rbac+: { serviceAccount+: { annotations+: annotations } } } },
        // Toggle automounting of the ServiceAccount. When set to false, a projected service account token is used instead which provides time-limited and audience-bound tokens for improved security.
        //
        // Default: `true`
        withAutomountServiceAccountToken(automountServiceAccountToken): { admissionController+: { rbac+: { serviceAccount+: { automountServiceAccountToken: automountServiceAccountToken } } } },
        // The ServiceAccount name
        withName(name): { admissionController+: { rbac+: { serviceAccount+: { name: name } } } },
        // Projected service account token configuration (only used when automountServiceAccountToken is false)
        withProjectedServiceAccountToken(projectedServiceAccountToken): { admissionController+: { rbac+: { serviceAccount+: { projectedServiceAccountToken: projectedServiceAccountToken } } } },
        // Projected service account token configuration (only used when automountServiceAccountToken is false)
        //
        // **Note:** This function merges passed data with existing values
        withProjectedServiceAccountTokenMixin(projectedServiceAccountToken): { admissionController+: { rbac+: { serviceAccount+: { projectedServiceAccountToken+: projectedServiceAccountToken } } } },
      },
      withClusterRole(clusterRole): { admissionController+: { rbac+: { clusterRole: clusterRole } } },
      // **Note:** This function merges passed data with existing values
      withClusterRoleMixin(clusterRole): { admissionController+: { rbac+: { clusterRole+: clusterRole } } },
      withCoreClusterRole(coreClusterRole): { admissionController+: { rbac+: { coreClusterRole: coreClusterRole } } },
      // **Note:** This function merges passed data with existing values
      withCoreClusterRoleMixin(coreClusterRole): { admissionController+: { rbac+: { coreClusterRole+: coreClusterRole } } },
      // Create RBAC resources
      //
      // Default: `true`
      withCreate(create): { admissionController+: { rbac+: { create: create } } },
      // Create rolebinding to view role
      //
      // Default: `true`
      withCreateViewRoleBinding(createViewRoleBinding): { admissionController+: { rbac+: { createViewRoleBinding: createViewRoleBinding } } },
      withServiceAccount(serviceAccount): { admissionController+: { rbac+: { serviceAccount: serviceAccount } } },
      // **Note:** This function merges passed data with existing values
      withServiceAccountMixin(serviceAccount): { admissionController+: { rbac+: { serviceAccount+: serviceAccount } } },
      // The view role to use in the rolebinding
      //
      // Default: `"view"`
      withViewRoleName(viewRoleName): { admissionController+: { rbac+: { viewRoleName: viewRoleName } } },
    },
    // Readiness Probe. The block is directly forwarded into the deployment, so you can use whatever readinessProbe configuration you want. ref: https://kubernetes.io/docs/tasks/configure-pod-container/configure-liveness-readiness-probes/ (default: See [values.yaml](values.yaml))
    readinessProbe: {
      httpGet: {
        // Default: `"/health/readiness"`
        withPath(path): { admissionController+: { readinessProbe+: { httpGet+: { path: path } } } },
        // Default: `9443`
        withPort(port): { admissionController+: { readinessProbe+: { httpGet+: { port: port } } } },
        // Default: `"HTTPS"`
        withScheme(scheme): { admissionController+: { readinessProbe+: { httpGet+: { scheme: scheme } } } },
      },
      // Default: `6`
      withFailureThreshold(failureThreshold): { admissionController+: { readinessProbe+: { failureThreshold: failureThreshold } } },
      withHttpGet(httpGet): { admissionController+: { readinessProbe+: { httpGet: httpGet } } },
      // **Note:** This function merges passed data with existing values
      withHttpGetMixin(httpGet): { admissionController+: { readinessProbe+: { httpGet+: httpGet } } },
      // Default: `5`
      withInitialDelaySeconds(initialDelaySeconds): { admissionController+: { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Default: `10`
      withPeriodSeconds(periodSeconds): { admissionController+: { readinessProbe+: { periodSeconds: periodSeconds } } },
      // Default: `1`
      withSuccessThreshold(successThreshold): { admissionController+: { readinessProbe+: { successThreshold: successThreshold } } },
      // Default: `5`
      withTimeoutSeconds(timeoutSeconds): { admissionController+: { readinessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    service: {
      // Service annotations.
      withAnnotations(annotations): { admissionController+: { service+: { annotations: annotations } } },
      // Service annotations.
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { admissionController+: { service+: { annotations+: annotations } } },
      // Service node port. Only used if `type` is `NodePort`.
      withNodePort(nodePort): { admissionController+: { service+: { nodePort: nodePort } } },
      // Service port.
      //
      // Default: `443`
      withPort(port): { admissionController+: { service+: { port: port } } },
      // (string) Service traffic distribution policy. Set to `PreferClose` to route traffic to nearby endpoints, reducing latency and cross-zone costs.
      withTrafficDistribution(trafficDistribution): { admissionController+: { service+: { trafficDistribution: trafficDistribution } } },
      // Service type.
      //
      // Default: `"ClusterIP"`
      withType(type): { admissionController+: { service+: { type: type } } },
    },
    serviceMonitor: {
      // Transforms each element using the function f.
      mapMetricRelabelings(f): { admissionController+: { serviceMonitor+: { metricRelabelings: std.map(f, super.metricRelabelings) } } },
      // Transforms each element using the function f.
      mapRelabelings(f): { admissionController+: { serviceMonitor+: { relabelings: std.map(f, super.relabelings) } } },
      // Additional annotations
      withAdditionalAnnotations(additionalAnnotations): { admissionController+: { serviceMonitor+: { additionalAnnotations: additionalAnnotations } } },
      // Additional annotations
      //
      // **Note:** This function merges passed data with existing values
      withAdditionalAnnotationsMixin(additionalAnnotations): { admissionController+: { serviceMonitor+: { additionalAnnotations+: additionalAnnotations } } },
      // Additional labels
      withAdditionalLabels(additionalLabels): { admissionController+: { serviceMonitor+: { additionalLabels: additionalLabels } } },
      // Additional labels
      //
      // **Note:** This function merges passed data with existing values
      withAdditionalLabelsMixin(additionalLabels): { admissionController+: { serviceMonitor+: { additionalLabels+: additionalLabels } } },
      // Create a `ServiceMonitor` to collect Prometheus metrics.
      //
      // Default: `false`
      withEnabled(enabled): { admissionController+: { serviceMonitor+: { enabled: enabled } } },
      // Interval to scrape metrics
      //
      // Default: `"30s"`
      withInterval(interval): { admissionController+: { serviceMonitor+: { interval: interval } } },
      // MetricRelabelConfigs to apply to samples before ingestion.
      withMetricRelabelings(metricRelabelings): { admissionController+: { serviceMonitor+: { metricRelabelings: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } },
      // MetricRelabelConfigs to apply to samples before ingestion.
      //
      // **Note:** This function appends passed data to existing values
      withMetricRelabelingsMixin(metricRelabelings): { admissionController+: { serviceMonitor+: { metricRelabelings+: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } },
      // (string) Override namespace
      withNamespace(namespace): { admissionController+: { serviceMonitor+: { namespace: namespace } } },
      // RelabelConfigs to apply to samples before scraping
      withRelabelings(relabelings): { admissionController+: { serviceMonitor+: { relabelings: if std.isArray(v=relabelings) then relabelings else [relabelings] } } },
      // RelabelConfigs to apply to samples before scraping
      //
      // **Note:** This function appends passed data to existing values
      withRelabelingsMixin(relabelings): { admissionController+: { serviceMonitor+: { relabelings+: if std.isArray(v=relabelings) then relabelings else [relabelings] } } },
      // Timeout if metrics can't be retrieved in given time interval
      //
      // Default: `"25s"`
      withScrapeTimeout(scrapeTimeout): { admissionController+: { serviceMonitor+: { scrapeTimeout: scrapeTimeout } } },
      // Is TLS required for endpoint
      //
      // Default: `false`
      withSecure(secure): { admissionController+: { serviceMonitor+: { secure: secure } } },
      // TLS Configuration for endpoint
      withTlsConfig(tlsConfig): { admissionController+: { serviceMonitor+: { tlsConfig: tlsConfig } } },
      // TLS Configuration for endpoint
      //
      // **Note:** This function merges passed data with existing values
      withTlsConfigMixin(tlsConfig): { admissionController+: { serviceMonitor+: { tlsConfig+: tlsConfig } } },
    },
    // Volume to be mounted in pods for TUF/cosign work.
    sigstoreVolume: {
      withEmptyDir(emptyDir): { admissionController+: { sigstoreVolume+: { emptyDir: emptyDir } } },
      // **Note:** This function merges passed data with existing values
      withEmptyDirMixin(emptyDir): { admissionController+: { sigstoreVolume+: { emptyDir+: emptyDir } } },
    },
    // Startup probe. The block is directly forwarded into the deployment, so you can use whatever startupProbes configuration you want. ref: https://kubernetes.io/docs/tasks/configure-pod-container/configure-liveness-readiness-probes/ (default: See [values.yaml](values.yaml))
    startupProbe: {
      httpGet: {
        // Default: `"/health/liveness"`
        withPath(path): { admissionController+: { startupProbe+: { httpGet+: { path: path } } } },
        // Default: `9443`
        withPort(port): { admissionController+: { startupProbe+: { httpGet+: { port: port } } } },
        // Default: `"HTTPS"`
        withScheme(scheme): { admissionController+: { startupProbe+: { httpGet+: { scheme: scheme } } } },
      },
      // Default: `20`
      withFailureThreshold(failureThreshold): { admissionController+: { startupProbe+: { failureThreshold: failureThreshold } } },
      withHttpGet(httpGet): { admissionController+: { startupProbe+: { httpGet: httpGet } } },
      // **Note:** This function merges passed data with existing values
      withHttpGetMixin(httpGet): { admissionController+: { startupProbe+: { httpGet+: httpGet } } },
      // Default: `2`
      withInitialDelaySeconds(initialDelaySeconds): { admissionController+: { startupProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Default: `6`
      withPeriodSeconds(periodSeconds): { admissionController+: { startupProbe+: { periodSeconds: periodSeconds } } },
    },
    tracing: {
      // Traces receiver address
      withAddress(address): { admissionController+: { tracing+: { address: address } } },
      // Traces receiver credentials
      //
      // Default: `""`
      withCreds(creds): { admissionController+: { tracing+: { creds: creds } } },
      // Enable tracing
      //
      // Default: `false`
      withEnabled(enabled): { admissionController+: { tracing+: { enabled: enabled } } },
      // Traces receiver port
      withPort(port): { admissionController+: { tracing+: { port: port } } },
    },
    // Deployment update strategy. Ref: https://kubernetes.io/docs/concepts/workloads/controllers/deployment/#strategy (default: See [values.yaml](values.yaml))
    updateStrategy: {
      rollingUpdate: {
        // Default: `1`
        withMaxSurge(maxSurge): { admissionController+: { updateStrategy+: { rollingUpdate+: { maxSurge: maxSurge } } } },
        // Default: `"40%"`
        withMaxUnavailable(maxUnavailable): { admissionController+: { updateStrategy+: { rollingUpdate+: { maxUnavailable: maxUnavailable } } } },
      },
      withRollingUpdate(rollingUpdate): { admissionController+: { updateStrategy+: { rollingUpdate: rollingUpdate } } },
      // **Note:** This function merges passed data with existing values
      withRollingUpdateMixin(rollingUpdate): { admissionController+: { updateStrategy+: { rollingUpdate+: rollingUpdate } } },
      // Default: `"RollingUpdate"`
      withType(type): { admissionController+: { updateStrategy+: { type: type } } },
    },
    // admissionController webhook server port in case you are using hostNetwork: true, you might want to change the port the webhookServer is listening to
    webhookServer: {
      // Default: `9443`
      withPort(port): { admissionController+: { webhookServer+: { port: port } } },
    },
    // Deployment annotations.
    withAnnotations(annotations): { admissionController+: { annotations: annotations } },
    // Deployment annotations.
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { admissionController+: { annotations+: annotations } },
    withAntiAffinity(antiAffinity): { admissionController+: { antiAffinity: antiAffinity } },
    // **Note:** This function merges passed data with existing values
    withAntiAffinityMixin(antiAffinity): { admissionController+: { antiAffinity+: antiAffinity } },
    // Change `apiPriorityAndFairness` to `true` if you want to insulate the API calls made by Kyverno admission controller activities. This will help ensure Kyverno stability in busy clusters. Ref: https://kubernetes.io/docs/concepts/cluster-administration/flow-control/
    //
    // Default: `false`
    withApiPriorityAndFairness(apiPriorityAndFairness): { admissionController+: { apiPriorityAndFairness: apiPriorityAndFairness } },
    withAutoscaling(autoscaling): { admissionController+: { autoscaling: autoscaling } },
    // **Note:** This function merges passed data with existing values
    withAutoscalingMixin(autoscaling): { admissionController+: { autoscaling+: autoscaling } },
    withCaCertificates(caCertificates): { admissionController+: { caCertificates: caCertificates } },
    // **Note:** This function merges passed data with existing values
    withCaCertificatesMixin(caCertificates): { admissionController+: { caCertificates+: caCertificates } },
    // Configure cert-manager to manage TLS certificates. When enabled, cert-manager Certificate resources will be created to provision the TLS certificates for the admission controller. Requires cert-manager to be installed in the cluster. Takes precedence over createSelfSignedCert when enabled.
    withCertManager(certManager): { admissionController+: { certManager: certManager } },
    // Configure cert-manager to manage TLS certificates. When enabled, cert-manager Certificate resources will be created to provision the TLS certificates for the admission controller. Requires cert-manager to be installed in the cluster. Takes precedence over createSelfSignedCert when enabled.
    //
    // **Note:** This function merges passed data with existing values
    withCertManagerMixin(certManager): { admissionController+: { certManager+: certManager } },
    withContainer(container): { admissionController+: { container: container } },
    // **Note:** This function merges passed data with existing values
    withContainerMixin(container): { admissionController+: { container+: container } },
    // Enable/Disable custom resource watcher to invalidate cache
    //
    // Default: `false`
    withCrdWatcher(crdWatcher): { admissionController+: { crdWatcher: crdWatcher } },
    // Create self-signed certificates at deployment time. The certificates won't be automatically renewed if this is set to `true`.
    //
    // Default: `false`
    withCreateSelfSignedCert(createSelfSignedCert): { admissionController+: { createSelfSignedCert: createSelfSignedCert } },
    // `dnsConfig` allows to specify DNS configuration for the pod. For further reference: https://kubernetes.io/docs/concepts/services-networking/dns-pod-service/#pod-dns-config.
    withDnsConfig(dnsConfig): { admissionController+: { dnsConfig: dnsConfig } },
    // `dnsConfig` allows to specify DNS configuration for the pod. For further reference: https://kubernetes.io/docs/concepts/services-networking/dns-pod-service/#pod-dns-config.
    //
    // **Note:** This function merges passed data with existing values
    withDnsConfigMixin(dnsConfig): { admissionController+: { dnsConfig+: dnsConfig } },
    // `dnsPolicy` determines the manner in which DNS resolution happens in the cluster. In case of `hostNetwork: true`, usually, the `dnsPolicy` is suitable to be `ClusterFirstWithHostNet`. For further reference: https://kubernetes.io/docs/concepts/services-networking/dns-pod-service/#pod-s-dns-policy.
    //
    // Default: `"ClusterFirst"`
    withDnsPolicy(dnsPolicy): { admissionController+: { dnsPolicy: dnsPolicy } },
    // Array of extra containers to run alongside kyverno
    withExtraContainers(extraContainers): { admissionController+: { extraContainers: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] } },
    // Array of extra containers to run alongside kyverno
    //
    // **Note:** This function appends passed data to existing values
    withExtraContainersMixin(extraContainers): { admissionController+: { extraContainers+: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] } },
    // Array of extra init containers
    withExtraInitContainers(extraInitContainers): { admissionController+: { extraInitContainers: if std.isArray(v=extraInitContainers) then extraInitContainers else [extraInitContainers] } },
    // Array of extra init containers
    //
    // **Note:** This function appends passed data to existing values
    withExtraInitContainersMixin(extraInitContainers): { admissionController+: { extraInitContainers+: if std.isArray(v=extraInitContainers) then extraInitContainers else [extraInitContainers] } },
    // Additional volumeMounts to be mounted to the main container
    withExtraVolumeMounts(extraVolumeMounts): { admissionController+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // Additional volumeMounts to be mounted to the main container
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumeMountsMixin(extraVolumeMounts): { admissionController+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // Additional volumes to be mounted in the pod
    withExtraVolumes(extraVolumes): { admissionController+: { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // Additional volumes to be mounted in the pod
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumesMixin(extraVolumes): { admissionController+: { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // Overrides features defined at the root level
    withFeaturesOverride(featuresOverride): { admissionController+: { featuresOverride: featuresOverride } },
    // Overrides features defined at the root level
    //
    // **Note:** This function merges passed data with existing values
    withFeaturesOverrideMixin(featuresOverride): { admissionController+: { featuresOverride+: featuresOverride } },
    // Change `hostNetwork` to `true` when you want the pod to share its host's network namespace. Useful for situations like when you end up dealing with a custom CNI over Amazon EKS. Update the `dnsPolicy` accordingly as well to suit the host network mode.
    //
    // Default: `false`
    withHostNetwork(hostNetwork): { admissionController+: { hostNetwork: hostNetwork } },
    // Image pull secrets
    withImagePullSecrets(imagePullSecrets): { admissionController+: { imagePullSecrets: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // Image pull secrets
    //
    // **Note:** This function appends passed data to existing values
    withImagePullSecretsMixin(imagePullSecrets): { admissionController+: { imagePullSecrets+: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    withInitContainer(initContainer): { admissionController+: { initContainer: initContainer } },
    // **Note:** This function merges passed data with existing values
    withInitContainerMixin(initContainer): { admissionController+: { initContainer+: initContainer } },
    // Deployment labels.
    withLabels(labels): { admissionController+: { labels: labels } },
    // Deployment labels.
    //
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { admissionController+: { labels+: labels } },
    // Liveness probe. The block is directly forwarded into the deployment, so you can use whatever livenessProbe configuration you want. ref: https://kubernetes.io/docs/tasks/configure-pod-container/configure-liveness-readiness-probes/ (default: See [values.yaml](values.yaml))
    withLivenessProbe(livenessProbe): { admissionController+: { livenessProbe: livenessProbe } },
    // Liveness probe. The block is directly forwarded into the deployment, so you can use whatever livenessProbe configuration you want. ref: https://kubernetes.io/docs/tasks/configure-pod-container/configure-liveness-readiness-probes/ (default: See [values.yaml](values.yaml))
    //
    // **Note:** This function merges passed data with existing values
    withLivenessProbeMixin(livenessProbe): { admissionController+: { livenessProbe+: livenessProbe } },
    withMetering(metering): { admissionController+: { metering: metering } },
    // **Note:** This function merges passed data with existing values
    withMeteringMixin(metering): { admissionController+: { metering+: metering } },
    withMetricsService(metricsService): { admissionController+: { metricsService: metricsService } },
    // **Note:** This function merges passed data with existing values
    withMetricsServiceMixin(metricsService): { admissionController+: { metricsService+: metricsService } },
    withNetworkPolicy(networkPolicy): { admissionController+: { networkPolicy: networkPolicy } },
    // **Note:** This function merges passed data with existing values
    withNetworkPolicyMixin(networkPolicy): { admissionController+: { networkPolicy+: networkPolicy } },
    // Node affinity constraints.
    withNodeAffinity(nodeAffinity): { admissionController+: { nodeAffinity: nodeAffinity } },
    // Node affinity constraints.
    //
    // **Note:** This function merges passed data with existing values
    withNodeAffinityMixin(nodeAffinity): { admissionController+: { nodeAffinity+: nodeAffinity } },
    // Node labels for pod assignment. Overrides `global.nodeSelector` when non-empty. When empty, the default is `kubernetes.io/os: linux`.
    withNodeSelector(nodeSelector): { admissionController+: { nodeSelector: nodeSelector } },
    // Node labels for pod assignment. Overrides `global.nodeSelector` when non-empty. When empty, the default is `kubernetes.io/os: linux`.
    //
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { admissionController+: { nodeSelector+: nodeSelector } },
    // Pod affinity constraints.
    withPodAffinity(podAffinity): { admissionController+: { podAffinity: podAffinity } },
    // Pod affinity constraints.
    //
    // **Note:** This function merges passed data with existing values
    withPodAffinityMixin(podAffinity): { admissionController+: { podAffinity+: podAffinity } },
    // Additional annotations to add to each pod
    withPodAnnotations(podAnnotations): { admissionController+: { podAnnotations: podAnnotations } },
    // Additional annotations to add to each pod
    //
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { admissionController+: { podAnnotations+: podAnnotations } },
    // Pod anti affinity constraints. (default: See [values.yaml](values.yaml))
    withPodAntiAffinity(podAntiAffinity): { admissionController+: { podAntiAffinity: podAntiAffinity } },
    // Pod anti affinity constraints. (default: See [values.yaml](values.yaml))
    //
    // **Note:** This function merges passed data with existing values
    withPodAntiAffinityMixin(podAntiAffinity): { admissionController+: { podAntiAffinity+: podAntiAffinity } },
    withPodDisruptionBudget(podDisruptionBudget): { admissionController+: { podDisruptionBudget: podDisruptionBudget } },
    // **Note:** This function merges passed data with existing values
    withPodDisruptionBudgetMixin(podDisruptionBudget): { admissionController+: { podDisruptionBudget+: podDisruptionBudget } },
    // Additional labels to add to each pod
    withPodLabels(podLabels): { admissionController+: { podLabels: podLabels } },
    // Additional labels to add to each pod
    //
    // **Note:** This function merges passed data with existing values
    withPodLabelsMixin(podLabels): { admissionController+: { podLabels+: podLabels } },
    // Security context for the pod
    withPodSecurityContext(podSecurityContext): { admissionController+: { podSecurityContext: podSecurityContext } },
    // Security context for the pod
    //
    // **Note:** This function merges passed data with existing values
    withPodSecurityContextMixin(podSecurityContext): { admissionController+: { podSecurityContext+: podSecurityContext } },
    // Optional priority class
    //
    // Default: `""`
    withPriorityClassName(priorityClassName): { admissionController+: { priorityClassName: priorityClassName } },
    // Priority level configuration. The block is directly forwarded into the priorityLevelConfiguration, so you can use whatever specification you want. ref: https://kubernetes.io/docs/concepts/cluster-administration/flow-control/#prioritylevelconfiguration (default: See [values.yaml](values.yaml))
    withPriorityLevelConfigurationSpec(priorityLevelConfigurationSpec): { admissionController+: { priorityLevelConfigurationSpec: priorityLevelConfigurationSpec } },
    // Priority level configuration. The block is directly forwarded into the priorityLevelConfiguration, so you can use whatever specification you want. ref: https://kubernetes.io/docs/concepts/cluster-administration/flow-control/#prioritylevelconfiguration (default: See [values.yaml](values.yaml))
    //
    // **Note:** This function merges passed data with existing values
    withPriorityLevelConfigurationSpecMixin(priorityLevelConfigurationSpec): { admissionController+: { priorityLevelConfigurationSpec+: priorityLevelConfigurationSpec } },
    withProfiling(profiling): { admissionController+: { profiling: profiling } },
    // **Note:** This function merges passed data with existing values
    withProfilingMixin(profiling): { admissionController+: { profiling+: profiling } },
    withRbac(rbac): { admissionController+: { rbac: rbac } },
    // **Note:** This function merges passed data with existing values
    withRbacMixin(rbac): { admissionController+: { rbac+: rbac } },
    // Readiness Probe. The block is directly forwarded into the deployment, so you can use whatever readinessProbe configuration you want. ref: https://kubernetes.io/docs/tasks/configure-pod-container/configure-liveness-readiness-probes/ (default: See [values.yaml](values.yaml))
    withReadinessProbe(readinessProbe): { admissionController+: { readinessProbe: readinessProbe } },
    // Readiness Probe. The block is directly forwarded into the deployment, so you can use whatever readinessProbe configuration you want. ref: https://kubernetes.io/docs/tasks/configure-pod-container/configure-liveness-readiness-probes/ (default: See [values.yaml](values.yaml))
    //
    // **Note:** This function merges passed data with existing values
    withReadinessProbeMixin(readinessProbe): { admissionController+: { readinessProbe+: readinessProbe } },
    // (int) Desired number of pods
    withReplicas(replicas): { admissionController+: { replicas: replicas } },
    // Resync period for informers
    //
    // Default: `"15m"`
    withResyncPeriod(resyncPeriod): { admissionController+: { resyncPeriod: resyncPeriod } },
    // The number of revisions to keep
    //
    // Default: `10`
    withRevisionHistoryLimit(revisionHistoryLimit): { admissionController+: { revisionHistoryLimit: revisionHistoryLimit } },
    withService(service): { admissionController+: { service: service } },
    // **Note:** This function merges passed data with existing values
    withServiceMixin(service): { admissionController+: { service+: service } },
    withServiceMonitor(serviceMonitor): { admissionController+: { serviceMonitor: serviceMonitor } },
    // **Note:** This function merges passed data with existing values
    withServiceMonitorMixin(serviceMonitor): { admissionController+: { serviceMonitor+: serviceMonitor } },
    // Volume to be mounted in pods for TUF/cosign work.
    withSigstoreVolume(sigstoreVolume): { admissionController+: { sigstoreVolume: sigstoreVolume } },
    // Volume to be mounted in pods for TUF/cosign work.
    //
    // **Note:** This function merges passed data with existing values
    withSigstoreVolumeMixin(sigstoreVolume): { admissionController+: { sigstoreVolume+: sigstoreVolume } },
    // Startup probe. The block is directly forwarded into the deployment, so you can use whatever startupProbes configuration you want. ref: https://kubernetes.io/docs/tasks/configure-pod-container/configure-liveness-readiness-probes/ (default: See [values.yaml](values.yaml))
    withStartupProbe(startupProbe): { admissionController+: { startupProbe: startupProbe } },
    // Startup probe. The block is directly forwarded into the deployment, so you can use whatever startupProbes configuration you want. ref: https://kubernetes.io/docs/tasks/configure-pod-container/configure-liveness-readiness-probes/ (default: See [values.yaml](values.yaml))
    //
    // **Note:** This function merges passed data with existing values
    withStartupProbeMixin(startupProbe): { admissionController+: { startupProbe+: startupProbe } },
    // Key algorithm for self-signed TLS certificates. Supported values: RSA, ECDSA, Ed25519 Only used when createSelfSignedCert is false (Kyverno-managed certificates).
    //
    // Default: `"RSA"`
    withTlsKeyAlgorithm(tlsKeyAlgorithm): { admissionController+: { tlsKeyAlgorithm: tlsKeyAlgorithm } },
    // List of node taints to tolerate
    withTolerations(tolerations): { admissionController+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // List of node taints to tolerate
    //
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { admissionController+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // Topology spread constraints.
    withTopologySpreadConstraints(topologySpreadConstraints): { admissionController+: { topologySpreadConstraints: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    // Topology spread constraints.
    //
    // **Note:** This function appends passed data to existing values
    withTopologySpreadConstraintsMixin(topologySpreadConstraints): { admissionController+: { topologySpreadConstraints+: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    withTracing(tracing): { admissionController+: { tracing: tracing } },
    // **Note:** This function merges passed data with existing values
    withTracingMixin(tracing): { admissionController+: { tracing+: tracing } },
    // A writable volume to use for the TUF root initialization.
    //
    // Default: `"/.sigstore"`
    withTufRootMountPath(tufRootMountPath): { admissionController+: { tufRootMountPath: tufRootMountPath } },
    // Deployment update strategy. Ref: https://kubernetes.io/docs/concepts/workloads/controllers/deployment/#strategy (default: See [values.yaml](values.yaml))
    withUpdateStrategy(updateStrategy): { admissionController+: { updateStrategy: updateStrategy } },
    // Deployment update strategy. Ref: https://kubernetes.io/docs/concepts/workloads/controllers/deployment/#strategy (default: See [values.yaml](values.yaml))
    //
    // **Note:** This function merges passed data with existing values
    withUpdateStrategyMixin(updateStrategy): { admissionController+: { updateStrategy+: updateStrategy } },
    // admissionController webhook server port in case you are using hostNetwork: true, you might want to change the port the webhookServer is listening to
    withWebhookServer(webhookServer): { admissionController+: { webhookServer: webhookServer } },
    // admissionController webhook server port in case you are using hostNetwork: true, you might want to change the port the webhookServer is listening to
    //
    // **Note:** This function merges passed data with existing values
    withWebhookServerMixin(webhookServer): { admissionController+: { webhookServer+: webhookServer } },
  },
  // Scoped token injected into outbound APICall and CEL http requests. This token carries a custom audience so that if leaked to an external service it cannot be replayed against the Kubernetes API server.
  apiCallToken: {
    // Audience for the projected token used in outbound requests. Set this to the audience your receiving service validates in the OIDC token's `aud` claim. The default is `kyverno-svc.kyverno.io`, which is a Kyverno-specific audience and prevents the token from being accepted by the Kubernetes API server.
    //
    // Default: `"kyverno-svc.kyverno.io"`
    withAudience(audience): { apiCallToken+: { audience: audience } },
    // Token lifetime in seconds for the projected outbound API call token. The default is `3600` (1 hour). The kubelet requests a replacement before the token expires, so lowering this reduces token lifetime while increasing rotation frequency.
    //
    // Default: `3600`
    withExpirationSeconds(expirationSeconds): { apiCallToken+: { expirationSeconds: expirationSeconds } },
  },
  apiVersionOverride: {
    // (string) Override api version used to create `PodDisruptionBudget` resources. When not specified the chart will check if `policy/v1/PodDisruptionBudget` is available to determine the api version automatically.
    withPodDisruptionBudget(podDisruptionBudget): { apiVersionOverride+: { podDisruptionBudget: podDisruptionBudget } },
  },
  backgroundController: {
    antiAffinity: {
      // Pod antiAffinities toggle. Enabled by default but can be disabled if you want to schedule pods to the same node.
      //
      // Default: `true`
      withEnabled(enabled): { backgroundController+: { antiAffinity+: { enabled: enabled } } },
    },
    caCertificates: {
      // CA certificates to use with Kyverno deployments This value is expected to be one large string of CA certificates
      withData(data): { backgroundController+: { caCertificates+: { data: data } } },
      // Volume to be mounted for CA certificates Not used when `.Values.backgroundController.caCertificates.data` is defined
      withVolume(volume): { backgroundController+: { caCertificates+: { volume: volume } } },
      // Volume to be mounted for CA certificates Not used when `.Values.backgroundController.caCertificates.data` is defined
      //
      // **Note:** This function merges passed data with existing values
      withVolumeMixin(volume): { backgroundController+: { caCertificates+: { volume+: volume } } },
    },
    image: {
      // Default: `"reg.kyverno.io"`
      withDefaultRegistry(defaultRegistry): { backgroundController+: { image+: { defaultRegistry: defaultRegistry } } },
      // Image pull policy
      //
      // Default: `"IfNotPresent"`
      withPullPolicy(pullPolicy): { backgroundController+: { image+: { pullPolicy: pullPolicy } } },
      // Image registry
      withRegistry(registry): { backgroundController+: { image+: { registry: registry } } },
      // Image repository
      //
      // Default: `"kyverno/background-controller"`
      withRepository(repository): { backgroundController+: { image+: { repository: repository } } },
      // Image tag Defaults to appVersion in Chart.yaml if omitted
      //
      // Default: `"v1.20.0"`
      withTag(tag): { backgroundController+: { image+: { tag: tag } } },
    },
    // Transforms each element using the function f.
    mapExtraEnvVars(f): { backgroundController+: { extraEnvVars: std.map(f, super.extraEnvVars) } },
    // Transforms each element using the function f.
    mapExtraVolumeMounts(f): { backgroundController+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } },
    // Transforms each element using the function f.
    mapExtraVolumes(f): { backgroundController+: { extraVolumes: std.map(f, super.extraVolumes) } },
    // Transforms each element using the function f.
    mapImagePullSecrets(f): { backgroundController+: { imagePullSecrets: std.map(f, super.imagePullSecrets) } },
    // Transforms each element using the function f.
    mapTolerations(f): { backgroundController+: { tolerations: std.map(f, super.tolerations) } },
    // Transforms each element using the function f.
    mapTopologySpreadConstraints(f): { backgroundController+: { topologySpreadConstraints: std.map(f, super.topologySpreadConstraints) } },
    metering: {
      // Otel collector endpoint
      //
      // Default: `""`
      withCollector(collector): { backgroundController+: { metering+: { collector: collector } } },
      // Otel configuration, can be `prometheus` or `grpc`
      //
      // Default: `"prometheus"`
      withConfig(config): { backgroundController+: { metering+: { config: config } } },
      // Otel collector credentials
      //
      // Default: `""`
      withCreds(creds): { backgroundController+: { metering+: { creds: creds } } },
      // Disable metrics export
      //
      // Default: `false`
      withDisabled(disabled): { backgroundController+: { metering+: { disabled: disabled } } },
      // Prometheus endpoint port
      //
      // Default: `8000`
      withPort(port): { backgroundController+: { metering+: { port: port } } },
      // Is TLS required for endpoint
      //
      // Default: `false`
      withSecure(secure): { backgroundController+: { metering+: { secure: secure } } },
      // Key algorithm for self-signed TLS certificates. Supported values: RSA, ECDSA, Ed25519
      //
      // Default: `"RSA"`
      withTlsKeyAlgorithm(tlsKeyAlgorithm): { backgroundController+: { metering+: { tlsKeyAlgorithm: tlsKeyAlgorithm } } },
    },
    metricsService: {
      // Service annotations.
      withAnnotations(annotations): { backgroundController+: { metricsService+: { annotations: annotations } } },
      // Service annotations.
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { backgroundController+: { metricsService+: { annotations+: annotations } } },
      // Create service.
      //
      // Default: `true`
      withCreate(create): { backgroundController+: { metricsService+: { create: create } } },
      // Service node port. Only used if `metricsService.type` is `NodePort`.
      withNodePort(nodePort): { backgroundController+: { metricsService+: { nodePort: nodePort } } },
      // Service port. Metrics server will be exposed at this port.
      //
      // Default: `8000`
      withPort(port): { backgroundController+: { metricsService+: { port: port } } },
      // (string) Service traffic distribution policy. Set to `PreferClose` to route traffic to nearby endpoints, reducing latency and cross-zone costs.
      withTrafficDistribution(trafficDistribution): { backgroundController+: { metricsService+: { trafficDistribution: trafficDistribution } } },
      // Service type.
      //
      // Default: `"ClusterIP"`
      withType(type): { backgroundController+: { metricsService+: { type: type } } },
    },
    networkPolicy: {
      // Transforms each element using the function f.
      mapIngressFrom(f): { backgroundController+: { networkPolicy+: { ingressFrom: std.map(f, super.ingressFrom) } } },
      // When true, use a NetworkPolicy to allow ingress to the webhook This is useful on clusters using Calico and/or native k8s network policies in a default-deny setup.
      //
      // Default: `false`
      withEnabled(enabled): { backgroundController+: { networkPolicy+: { enabled: enabled } } },
      // A list of valid from selectors according to https://kubernetes.io/docs/concepts/services-networking/network-policies.
      withIngressFrom(ingressFrom): { backgroundController+: { networkPolicy+: { ingressFrom: if std.isArray(v=ingressFrom) then ingressFrom else [ingressFrom] } } },
      // A list of valid from selectors according to https://kubernetes.io/docs/concepts/services-networking/network-policies.
      //
      // **Note:** This function appends passed data to existing values
      withIngressFromMixin(ingressFrom): { backgroundController+: { networkPolicy+: { ingressFrom+: if std.isArray(v=ingressFrom) then ingressFrom else [ingressFrom] } } },
    },
    // Pod anti affinity constraints. (default: See [values.yaml](values.yaml))
    podAntiAffinity: {
      // Transforms each element using the function f.
      mapPreferredDuringSchedulingIgnoredDuringExecution(f): { backgroundController+: { podAntiAffinity+: { preferredDuringSchedulingIgnoredDuringExecution: std.map(f, super.preferredDuringSchedulingIgnoredDuringExecution) } } },
      // Helpers to construct a single item of `preferredDuringSchedulingIgnoredDuringExecution`.
      preferredDuringSchedulingIgnoredDuringExecution: {
        podAffinityTerm: {
          labelSelector: {
            // Transforms each element using the function f.
            mapMatchExpressions(f): { podAffinityTerm+: { labelSelector+: { matchExpressions: std.map(f, super.matchExpressions) } } },
            // Helpers to construct a single item of `matchExpressions`.
            matchExpressions: {
              // Transforms each element using the function f.
              mapValues(f): { values: std.map(f, super.values) },
              // Default: `"app.kubernetes.io/component"`
              withKey(key): { key: key },
              // Default: `"In"`
              withOperator(operator): { operator: operator },
              withValues(values): { values: if std.isArray(v=values) then values else [values] },
              // **Note:** This function appends passed data to existing values
              withValuesMixin(values): { values+: if std.isArray(v=values) then values else [values] },
            },
            withMatchExpressions(matchExpressions): { podAffinityTerm+: { labelSelector+: { matchExpressions: if std.isArray(v=matchExpressions) then matchExpressions else [matchExpressions] } } },
            // **Note:** This function appends passed data to existing values
            withMatchExpressionsMixin(matchExpressions): { podAffinityTerm+: { labelSelector+: { matchExpressions+: if std.isArray(v=matchExpressions) then matchExpressions else [matchExpressions] } } },
          },
          withLabelSelector(labelSelector): { podAffinityTerm+: { labelSelector: labelSelector } },
          // **Note:** This function merges passed data with existing values
          withLabelSelectorMixin(labelSelector): { podAffinityTerm+: { labelSelector+: labelSelector } },
          // Default: `"kubernetes.io/hostname"`
          withTopologyKey(topologyKey): { podAffinityTerm+: { topologyKey: topologyKey } },
        },
        withPodAffinityTerm(podAffinityTerm): { podAffinityTerm: podAffinityTerm },
        // **Note:** This function merges passed data with existing values
        withPodAffinityTermMixin(podAffinityTerm): { podAffinityTerm+: podAffinityTerm },
        // Default: `1`
        withWeight(weight): { weight: weight },
      },
      withPreferredDuringSchedulingIgnoredDuringExecution(preferredDuringSchedulingIgnoredDuringExecution): { backgroundController+: { podAntiAffinity+: { preferredDuringSchedulingIgnoredDuringExecution: if std.isArray(v=preferredDuringSchedulingIgnoredDuringExecution) then preferredDuringSchedulingIgnoredDuringExecution else [preferredDuringSchedulingIgnoredDuringExecution] } } },
      // **Note:** This function appends passed data to existing values
      withPreferredDuringSchedulingIgnoredDuringExecutionMixin(preferredDuringSchedulingIgnoredDuringExecution): { backgroundController+: { podAntiAffinity+: { preferredDuringSchedulingIgnoredDuringExecution+: if std.isArray(v=preferredDuringSchedulingIgnoredDuringExecution) then preferredDuringSchedulingIgnoredDuringExecution else [preferredDuringSchedulingIgnoredDuringExecution] } } },
    },
    podDisruptionBudget: {
      // Enable PodDisruptionBudget. Will always be enabled if replicas > 1. This non-declarative behavior should ideally be avoided, but changing it now would be breaking.
      //
      // Default: `false`
      withEnabled(enabled): { backgroundController+: { podDisruptionBudget+: { enabled: enabled } } },
      // Configures the maximum unavailable pods for disruptions. Cannot be used if `minAvailable` is set.
      withMaxUnavailable(maxUnavailable): { backgroundController+: { podDisruptionBudget+: { maxUnavailable: maxUnavailable } } },
      // Configures the minimum available pods for disruptions. Cannot be used if `maxUnavailable` is set.
      //
      // Default: `1`
      withMinAvailable(minAvailable): { backgroundController+: { podDisruptionBudget+: { minAvailable: minAvailable } } },
      // Unhealthy pod eviction policy to be used. Possible values are `IfHealthyBudget` or `AlwaysAllow`.
      withUnhealthyPodEvictionPolicy(unhealthyPodEvictionPolicy): { backgroundController+: { podDisruptionBudget+: { unhealthyPodEvictionPolicy: unhealthyPodEvictionPolicy } } },
    },
    profiling: {
      // Enable profiling
      //
      // Default: `false`
      withEnabled(enabled): { backgroundController+: { profiling+: { enabled: enabled } } },
      // Service node port. Only used if `type` is `NodePort`.
      withNodePort(nodePort): { backgroundController+: { profiling+: { nodePort: nodePort } } },
      // Profiling endpoint port
      //
      // Default: `6060`
      withPort(port): { backgroundController+: { profiling+: { port: port } } },
      // Service type.
      //
      // Default: `"ClusterIP"`
      withServiceType(serviceType): { backgroundController+: { profiling+: { serviceType: serviceType } } },
    },
    rbac: {
      clusterRole: {
        // Transforms each element using the function f.
        mapExtraResources(f): { backgroundController+: { rbac+: { clusterRole+: { extraResources: std.map(f, super.extraResources) } } } },
        // Extra resource permissions to add in the cluster role
        withExtraResources(extraResources): { backgroundController+: { rbac+: { clusterRole+: { extraResources: if std.isArray(v=extraResources) then extraResources else [extraResources] } } } },
        // Extra resource permissions to add in the cluster role
        //
        // **Note:** This function appends passed data to existing values
        withExtraResourcesMixin(extraResources): { backgroundController+: { rbac+: { clusterRole+: { extraResources+: if std.isArray(v=extraResources) then extraResources else [extraResources] } } } },
      },
      coreClusterRole: {
        // Helpers to construct a single item of `extraResources`.
        //
        // Extra resource permissions to add in the core cluster role. This was introduced to avoid breaking change in the chart but should ideally be moved in `clusterRole.extraResources`. (default: See [values.yaml](values.yaml))
        extraResources: {
          // Transforms each element using the function f.
          mapApiGroups(f): { apiGroups: std.map(f, super.apiGroups) },
          // Transforms each element using the function f.
          mapResources(f): { resources: std.map(f, super.resources) },
          // Transforms each element using the function f.
          mapVerbs(f): { verbs: std.map(f, super.verbs) },
          withApiGroups(apiGroups): { apiGroups: if std.isArray(v=apiGroups) then apiGroups else [apiGroups] },
          // **Note:** This function appends passed data to existing values
          withApiGroupsMixin(apiGroups): { apiGroups+: if std.isArray(v=apiGroups) then apiGroups else [apiGroups] },
          withResources(resources): { resources: if std.isArray(v=resources) then resources else [resources] },
          // **Note:** This function appends passed data to existing values
          withResourcesMixin(resources): { resources+: if std.isArray(v=resources) then resources else [resources] },
          withVerbs(verbs): { verbs: if std.isArray(v=verbs) then verbs else [verbs] },
          // **Note:** This function appends passed data to existing values
          withVerbsMixin(verbs): { verbs+: if std.isArray(v=verbs) then verbs else [verbs] },
        },
        // Transforms each element using the function f.
        mapExtraResources(f): { backgroundController+: { rbac+: { coreClusterRole+: { extraResources: std.map(f, super.extraResources) } } } },
        // Extra resource permissions to add in the core cluster role. This was introduced to avoid breaking change in the chart but should ideally be moved in `clusterRole.extraResources`. (default: See [values.yaml](values.yaml))
        withExtraResources(extraResources): { backgroundController+: { rbac+: { coreClusterRole+: { extraResources: if std.isArray(v=extraResources) then extraResources else [extraResources] } } } },
        // Extra resource permissions to add in the core cluster role. This was introduced to avoid breaking change in the chart but should ideally be moved in `clusterRole.extraResources`. (default: See [values.yaml](values.yaml))
        //
        // **Note:** This function appends passed data to existing values
        withExtraResourcesMixin(extraResources): { backgroundController+: { rbac+: { coreClusterRole+: { extraResources+: if std.isArray(v=extraResources) then extraResources else [extraResources] } } } },
      },
      serviceAccount: {
        // Projected service account token configuration (only used when automountServiceAccountToken is false)
        projectedServiceAccountToken: {
          // Audience for the projected service account token. If not set, the token will have no audience restriction.
          //
          // Default: `""`
          withAudience(audience): { backgroundController+: { rbac+: { serviceAccount+: { projectedServiceAccountToken+: { audience: audience } } } } },
          // Token expiration time in seconds. The kubelet will request a new token before the token expires.
          //
          // Default: `3600`
          withExpirationSeconds(expirationSeconds): { backgroundController+: { rbac+: { serviceAccount+: { projectedServiceAccountToken+: { expirationSeconds: expirationSeconds } } } } },
        },
        // Annotations for the ServiceAccount
        withAnnotations(annotations): { backgroundController+: { rbac+: { serviceAccount+: { annotations: annotations } } } },
        // Annotations for the ServiceAccount
        //
        // **Note:** This function merges passed data with existing values
        withAnnotationsMixin(annotations): { backgroundController+: { rbac+: { serviceAccount+: { annotations+: annotations } } } },
        // Toggle automounting of the ServiceAccount. When set to false, a projected service account token is used instead which provides time-limited and audience-bound tokens for improved security.
        //
        // Default: `true`
        withAutomountServiceAccountToken(automountServiceAccountToken): { backgroundController+: { rbac+: { serviceAccount+: { automountServiceAccountToken: automountServiceAccountToken } } } },
        // Service account name
        withName(name): { backgroundController+: { rbac+: { serviceAccount+: { name: name } } } },
        // Projected service account token configuration (only used when automountServiceAccountToken is false)
        withProjectedServiceAccountToken(projectedServiceAccountToken): { backgroundController+: { rbac+: { serviceAccount+: { projectedServiceAccountToken: projectedServiceAccountToken } } } },
        // Projected service account token configuration (only used when automountServiceAccountToken is false)
        //
        // **Note:** This function merges passed data with existing values
        withProjectedServiceAccountTokenMixin(projectedServiceAccountToken): { backgroundController+: { rbac+: { serviceAccount+: { projectedServiceAccountToken+: projectedServiceAccountToken } } } },
      },
      withClusterRole(clusterRole): { backgroundController+: { rbac+: { clusterRole: clusterRole } } },
      // **Note:** This function merges passed data with existing values
      withClusterRoleMixin(clusterRole): { backgroundController+: { rbac+: { clusterRole+: clusterRole } } },
      withCoreClusterRole(coreClusterRole): { backgroundController+: { rbac+: { coreClusterRole: coreClusterRole } } },
      // **Note:** This function merges passed data with existing values
      withCoreClusterRoleMixin(coreClusterRole): { backgroundController+: { rbac+: { coreClusterRole+: coreClusterRole } } },
      // Create RBAC resources
      //
      // Default: `true`
      withCreate(create): { backgroundController+: { rbac+: { create: create } } },
      // Create rolebinding to view role
      //
      // Default: `true`
      withCreateViewRoleBinding(createViewRoleBinding): { backgroundController+: { rbac+: { createViewRoleBinding: createViewRoleBinding } } },
      withServiceAccount(serviceAccount): { backgroundController+: { rbac+: { serviceAccount: serviceAccount } } },
      // **Note:** This function merges passed data with existing values
      withServiceAccountMixin(serviceAccount): { backgroundController+: { rbac+: { serviceAccount+: serviceAccount } } },
      // The view role to use in the rolebinding
      //
      // Default: `"view"`
      withViewRoleName(viewRoleName): { backgroundController+: { rbac+: { viewRoleName: viewRoleName } } },
    },
    resources: {
      // Pod resource limits
      limits: {
        // Default: `"128Mi"`
        withMemory(memory): { backgroundController+: { resources+: { limits+: { memory: memory } } } },
      },
      // Pod resource requests
      requests: {
        // Default: `"100m"`
        withCpu(cpu): { backgroundController+: { resources+: { requests+: { cpu: cpu } } } },
        // Default: `"64Mi"`
        withMemory(memory): { backgroundController+: { resources+: { requests+: { memory: memory } } } },
      },
      // Pod resource limits
      withLimits(limits): { backgroundController+: { resources+: { limits: limits } } },
      // Pod resource limits
      //
      // **Note:** This function merges passed data with existing values
      withLimitsMixin(limits): { backgroundController+: { resources+: { limits+: limits } } },
      // Pod resource requests
      withRequests(requests): { backgroundController+: { resources+: { requests: requests } } },
      // Pod resource requests
      //
      // **Note:** This function merges passed data with existing values
      withRequestsMixin(requests): { backgroundController+: { resources+: { requests+: requests } } },
    },
    // Security context for the containers
    securityContext: {
      capabilities: {
        // Transforms each element using the function f.
        mapDrop(f): { backgroundController+: { securityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } },
        withDrop(drop): { backgroundController+: { securityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } },
        // **Note:** This function appends passed data to existing values
        withDropMixin(drop): { backgroundController+: { securityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } },
      },
      seccompProfile: {
        // Default: `"RuntimeDefault"`
        withType(type): { backgroundController+: { securityContext+: { seccompProfile+: { type: type } } } },
      },
      // Default: `false`
      withAllowPrivilegeEscalation(allowPrivilegeEscalation): { backgroundController+: { securityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } },
      withCapabilities(capabilities): { backgroundController+: { securityContext+: { capabilities: capabilities } } },
      // **Note:** This function merges passed data with existing values
      withCapabilitiesMixin(capabilities): { backgroundController+: { securityContext+: { capabilities+: capabilities } } },
      // Default: `false`
      withPrivileged(privileged): { backgroundController+: { securityContext+: { privileged: privileged } } },
      // Default: `true`
      withReadOnlyRootFilesystem(readOnlyRootFilesystem): { backgroundController+: { securityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } },
      // Default: `65534`
      withRunAsGroup(runAsGroup): { backgroundController+: { securityContext+: { runAsGroup: runAsGroup } } },
      // Default: `true`
      withRunAsNonRoot(runAsNonRoot): { backgroundController+: { securityContext+: { runAsNonRoot: runAsNonRoot } } },
      // Default: `65534`
      withRunAsUser(runAsUser): { backgroundController+: { securityContext+: { runAsUser: runAsUser } } },
      withSeccompProfile(seccompProfile): { backgroundController+: { securityContext+: { seccompProfile: seccompProfile } } },
      // **Note:** This function merges passed data with existing values
      withSeccompProfileMixin(seccompProfile): { backgroundController+: { securityContext+: { seccompProfile+: seccompProfile } } },
    },
    // backgroundController server port in case you are using hostNetwork: true, you might want to change the port the backgroundController is listening to
    server: {
      // Default: `9443`
      withPort(port): { backgroundController+: { server+: { port: port } } },
    },
    serviceMonitor: {
      // Transforms each element using the function f.
      mapMetricRelabelings(f): { backgroundController+: { serviceMonitor+: { metricRelabelings: std.map(f, super.metricRelabelings) } } },
      // Transforms each element using the function f.
      mapRelabelings(f): { backgroundController+: { serviceMonitor+: { relabelings: std.map(f, super.relabelings) } } },
      // Additional annotations
      withAdditionalAnnotations(additionalAnnotations): { backgroundController+: { serviceMonitor+: { additionalAnnotations: additionalAnnotations } } },
      // Additional annotations
      //
      // **Note:** This function merges passed data with existing values
      withAdditionalAnnotationsMixin(additionalAnnotations): { backgroundController+: { serviceMonitor+: { additionalAnnotations+: additionalAnnotations } } },
      // Additional labels
      withAdditionalLabels(additionalLabels): { backgroundController+: { serviceMonitor+: { additionalLabels: additionalLabels } } },
      // Additional labels
      //
      // **Note:** This function merges passed data with existing values
      withAdditionalLabelsMixin(additionalLabels): { backgroundController+: { serviceMonitor+: { additionalLabels+: additionalLabels } } },
      // Create a `ServiceMonitor` to collect Prometheus metrics.
      //
      // Default: `false`
      withEnabled(enabled): { backgroundController+: { serviceMonitor+: { enabled: enabled } } },
      // Interval to scrape metrics
      //
      // Default: `"30s"`
      withInterval(interval): { backgroundController+: { serviceMonitor+: { interval: interval } } },
      // MetricRelabelConfigs to apply to samples before ingestion.
      withMetricRelabelings(metricRelabelings): { backgroundController+: { serviceMonitor+: { metricRelabelings: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } },
      // MetricRelabelConfigs to apply to samples before ingestion.
      //
      // **Note:** This function appends passed data to existing values
      withMetricRelabelingsMixin(metricRelabelings): { backgroundController+: { serviceMonitor+: { metricRelabelings+: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } },
      // (string) Override namespace
      withNamespace(namespace): { backgroundController+: { serviceMonitor+: { namespace: namespace } } },
      // RelabelConfigs to apply to samples before scraping
      withRelabelings(relabelings): { backgroundController+: { serviceMonitor+: { relabelings: if std.isArray(v=relabelings) then relabelings else [relabelings] } } },
      // RelabelConfigs to apply to samples before scraping
      //
      // **Note:** This function appends passed data to existing values
      withRelabelingsMixin(relabelings): { backgroundController+: { serviceMonitor+: { relabelings+: if std.isArray(v=relabelings) then relabelings else [relabelings] } } },
      // Timeout if metrics can't be retrieved in given time interval
      //
      // Default: `"25s"`
      withScrapeTimeout(scrapeTimeout): { backgroundController+: { serviceMonitor+: { scrapeTimeout: scrapeTimeout } } },
      // Is TLS required for endpoint
      //
      // Default: `false`
      withSecure(secure): { backgroundController+: { serviceMonitor+: { secure: secure } } },
      // TLS Configuration for endpoint
      withTlsConfig(tlsConfig): { backgroundController+: { serviceMonitor+: { tlsConfig: tlsConfig } } },
      // TLS Configuration for endpoint
      //
      // **Note:** This function merges passed data with existing values
      withTlsConfigMixin(tlsConfig): { backgroundController+: { serviceMonitor+: { tlsConfig+: tlsConfig } } },
    },
    tracing: {
      // Traces receiver address
      withAddress(address): { backgroundController+: { tracing+: { address: address } } },
      // Traces receiver credentials
      //
      // Default: `""`
      withCreds(creds): { backgroundController+: { tracing+: { creds: creds } } },
      // Enable tracing
      //
      // Default: `false`
      withEnabled(enabled): { backgroundController+: { tracing+: { enabled: enabled } } },
      // Traces receiver port
      withPort(port): { backgroundController+: { tracing+: { port: port } } },
    },
    // Deployment update strategy. Ref: https://kubernetes.io/docs/concepts/workloads/controllers/deployment/#strategy (default: See [values.yaml](values.yaml))
    updateStrategy: {
      rollingUpdate: {
        // Default: `1`
        withMaxSurge(maxSurge): { backgroundController+: { updateStrategy+: { rollingUpdate+: { maxSurge: maxSurge } } } },
        // Default: `"40%"`
        withMaxUnavailable(maxUnavailable): { backgroundController+: { updateStrategy+: { rollingUpdate+: { maxUnavailable: maxUnavailable } } } },
      },
      withRollingUpdate(rollingUpdate): { backgroundController+: { updateStrategy+: { rollingUpdate: rollingUpdate } } },
      // **Note:** This function merges passed data with existing values
      withRollingUpdateMixin(rollingUpdate): { backgroundController+: { updateStrategy+: { rollingUpdate+: rollingUpdate } } },
      // Default: `"RollingUpdate"`
      withType(type): { backgroundController+: { updateStrategy+: { type: type } } },
    },
    // Deployment annotations.
    withAnnotations(annotations): { backgroundController+: { annotations: annotations } },
    // Deployment annotations.
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { backgroundController+: { annotations+: annotations } },
    withAntiAffinity(antiAffinity): { backgroundController+: { antiAffinity: antiAffinity } },
    // **Note:** This function merges passed data with existing values
    withAntiAffinityMixin(antiAffinity): { backgroundController+: { antiAffinity+: antiAffinity } },
    withCaCertificates(caCertificates): { backgroundController+: { caCertificates: caCertificates } },
    // **Note:** This function merges passed data with existing values
    withCaCertificatesMixin(caCertificates): { backgroundController+: { caCertificates+: caCertificates } },
    // Enable/Disable custom resource watcher to invalidate cache
    //
    // Default: `false`
    withCrdWatcher(crdWatcher): { backgroundController+: { crdWatcher: crdWatcher } },
    // `dnsConfig` allows to specify DNS configuration for the pod. For further reference: https://kubernetes.io/docs/concepts/services-networking/dns-pod-service/#pod-dns-config.
    withDnsConfig(dnsConfig): { backgroundController+: { dnsConfig: dnsConfig } },
    // `dnsConfig` allows to specify DNS configuration for the pod. For further reference: https://kubernetes.io/docs/concepts/services-networking/dns-pod-service/#pod-dns-config.
    //
    // **Note:** This function merges passed data with existing values
    withDnsConfigMixin(dnsConfig): { backgroundController+: { dnsConfig+: dnsConfig } },
    // `dnsPolicy` determines the manner in which DNS resolution happens in the cluster. In case of `hostNetwork: true`, usually, the `dnsPolicy` is suitable to be `ClusterFirstWithHostNet`. For further reference: https://kubernetes.io/docs/concepts/services-networking/dns-pod-service/#pod-s-dns-policy.
    //
    // Default: `"ClusterFirst"`
    withDnsPolicy(dnsPolicy): { backgroundController+: { dnsPolicy: dnsPolicy } },
    // Enable background controller.
    //
    // Default: `true`
    withEnabled(enabled): { backgroundController+: { enabled: enabled } },
    // Extra arguments passed to the container on the command line
    withExtraArgs(extraArgs): { backgroundController+: { extraArgs: extraArgs } },
    // Extra arguments passed to the container on the command line
    //
    // **Note:** This function merges passed data with existing values
    withExtraArgsMixin(extraArgs): { backgroundController+: { extraArgs+: extraArgs } },
    // Additional container environment variables.
    withExtraEnvVars(extraEnvVars): { backgroundController+: { extraEnvVars: if std.isArray(v=extraEnvVars) then extraEnvVars else [extraEnvVars] } },
    // Additional container environment variables.
    //
    // **Note:** This function appends passed data to existing values
    withExtraEnvVarsMixin(extraEnvVars): { backgroundController+: { extraEnvVars+: if std.isArray(v=extraEnvVars) then extraEnvVars else [extraEnvVars] } },
    // Additional volumeMounts to be mounted to the main container
    withExtraVolumeMounts(extraVolumeMounts): { backgroundController+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // Additional volumeMounts to be mounted to the main container
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumeMountsMixin(extraVolumeMounts): { backgroundController+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // Additional volumes to be mounted in the pod
    withExtraVolumes(extraVolumes): { backgroundController+: { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // Additional volumes to be mounted in the pod
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumesMixin(extraVolumes): { backgroundController+: { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // Overrides features defined at the root level
    withFeaturesOverride(featuresOverride): { backgroundController+: { featuresOverride: featuresOverride } },
    // Overrides features defined at the root level
    //
    // **Note:** This function merges passed data with existing values
    withFeaturesOverrideMixin(featuresOverride): { backgroundController+: { featuresOverride+: featuresOverride } },
    // Change `hostNetwork` to `true` when you want the pod to share its host's network namespace. Useful for situations like when you end up dealing with a custom CNI over Amazon EKS. Update the `dnsPolicy` accordingly as well to suit the host network mode.
    //
    // Default: `false`
    withHostNetwork(hostNetwork): { backgroundController+: { hostNetwork: hostNetwork } },
    withImage(image): { backgroundController+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { backgroundController+: { image+: image } },
    // Image pull secrets
    withImagePullSecrets(imagePullSecrets): { backgroundController+: { imagePullSecrets: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // Image pull secrets
    //
    // **Note:** This function appends passed data to existing values
    withImagePullSecretsMixin(imagePullSecrets): { backgroundController+: { imagePullSecrets+: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // Deployment labels.
    withLabels(labels): { backgroundController+: { labels: labels } },
    // Deployment labels.
    //
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { backgroundController+: { labels+: labels } },
    // Container lifecycle hooks (e.g. a preStop sleep for graceful shutdown). The sleep action requires Kubernetes 1.30+.
    withLifecycle(lifecycle): { backgroundController+: { lifecycle: lifecycle } },
    // Container lifecycle hooks (e.g. a preStop sleep for graceful shutdown). The sleep action requires Kubernetes 1.30+.
    //
    // **Note:** This function merges passed data with existing values
    withLifecycleMixin(lifecycle): { backgroundController+: { lifecycle+: lifecycle } },
    withMetering(metering): { backgroundController+: { metering: metering } },
    // **Note:** This function merges passed data with existing values
    withMeteringMixin(metering): { backgroundController+: { metering+: metering } },
    withMetricsService(metricsService): { backgroundController+: { metricsService: metricsService } },
    // **Note:** This function merges passed data with existing values
    withMetricsServiceMixin(metricsService): { backgroundController+: { metricsService+: metricsService } },
    withNetworkPolicy(networkPolicy): { backgroundController+: { networkPolicy: networkPolicy } },
    // **Note:** This function merges passed data with existing values
    withNetworkPolicyMixin(networkPolicy): { backgroundController+: { networkPolicy+: networkPolicy } },
    // Node affinity constraints.
    withNodeAffinity(nodeAffinity): { backgroundController+: { nodeAffinity: nodeAffinity } },
    // Node affinity constraints.
    //
    // **Note:** This function merges passed data with existing values
    withNodeAffinityMixin(nodeAffinity): { backgroundController+: { nodeAffinity+: nodeAffinity } },
    // Node labels for pod assignment. Overrides `global.nodeSelector` when non-empty. When empty, the default is `kubernetes.io/os: linux`.
    withNodeSelector(nodeSelector): { backgroundController+: { nodeSelector: nodeSelector } },
    // Node labels for pod assignment. Overrides `global.nodeSelector` when non-empty. When empty, the default is `kubernetes.io/os: linux`.
    //
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { backgroundController+: { nodeSelector+: nodeSelector } },
    // Pod affinity constraints.
    withPodAffinity(podAffinity): { backgroundController+: { podAffinity: podAffinity } },
    // Pod affinity constraints.
    //
    // **Note:** This function merges passed data with existing values
    withPodAffinityMixin(podAffinity): { backgroundController+: { podAffinity+: podAffinity } },
    // Additional annotations to add to each pod
    withPodAnnotations(podAnnotations): { backgroundController+: { podAnnotations: podAnnotations } },
    // Additional annotations to add to each pod
    //
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { backgroundController+: { podAnnotations+: podAnnotations } },
    // Pod anti affinity constraints. (default: See [values.yaml](values.yaml))
    withPodAntiAffinity(podAntiAffinity): { backgroundController+: { podAntiAffinity: podAntiAffinity } },
    // Pod anti affinity constraints. (default: See [values.yaml](values.yaml))
    //
    // **Note:** This function merges passed data with existing values
    withPodAntiAffinityMixin(podAntiAffinity): { backgroundController+: { podAntiAffinity+: podAntiAffinity } },
    withPodDisruptionBudget(podDisruptionBudget): { backgroundController+: { podDisruptionBudget: podDisruptionBudget } },
    // **Note:** This function merges passed data with existing values
    withPodDisruptionBudgetMixin(podDisruptionBudget): { backgroundController+: { podDisruptionBudget+: podDisruptionBudget } },
    // Additional labels to add to each pod
    withPodLabels(podLabels): { backgroundController+: { podLabels: podLabels } },
    // Additional labels to add to each pod
    //
    // **Note:** This function merges passed data with existing values
    withPodLabelsMixin(podLabels): { backgroundController+: { podLabels+: podLabels } },
    // Security context for the pod
    withPodSecurityContext(podSecurityContext): { backgroundController+: { podSecurityContext: podSecurityContext } },
    // Security context for the pod
    //
    // **Note:** This function merges passed data with existing values
    withPodSecurityContextMixin(podSecurityContext): { backgroundController+: { podSecurityContext+: podSecurityContext } },
    // Optional priority class
    //
    // Default: `""`
    withPriorityClassName(priorityClassName): { backgroundController+: { priorityClassName: priorityClassName } },
    withProfiling(profiling): { backgroundController+: { profiling: profiling } },
    // **Note:** This function merges passed data with existing values
    withProfilingMixin(profiling): { backgroundController+: { profiling+: profiling } },
    withRbac(rbac): { backgroundController+: { rbac: rbac } },
    // **Note:** This function merges passed data with existing values
    withRbacMixin(rbac): { backgroundController+: { rbac+: rbac } },
    // (int) Desired number of pods
    withReplicas(replicas): { backgroundController+: { replicas: replicas } },
    withResources(resources): { backgroundController+: { resources: resources } },
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { backgroundController+: { resources+: resources } },
    // Resync period for informers
    //
    // Default: `"15m"`
    withResyncPeriod(resyncPeriod): { backgroundController+: { resyncPeriod: resyncPeriod } },
    // The number of revisions to keep
    //
    // Default: `10`
    withRevisionHistoryLimit(revisionHistoryLimit): { backgroundController+: { revisionHistoryLimit: revisionHistoryLimit } },
    // Security context for the containers
    withSecurityContext(securityContext): { backgroundController+: { securityContext: securityContext } },
    // Security context for the containers
    //
    // **Note:** This function merges passed data with existing values
    withSecurityContextMixin(securityContext): { backgroundController+: { securityContext+: securityContext } },
    // backgroundController server port in case you are using hostNetwork: true, you might want to change the port the backgroundController is listening to
    withServer(server): { backgroundController+: { server: server } },
    // backgroundController server port in case you are using hostNetwork: true, you might want to change the port the backgroundController is listening to
    //
    // **Note:** This function merges passed data with existing values
    withServerMixin(server): { backgroundController+: { server+: server } },
    withServiceMonitor(serviceMonitor): { backgroundController+: { serviceMonitor: serviceMonitor } },
    // **Note:** This function merges passed data with existing values
    withServiceMonitorMixin(serviceMonitor): { backgroundController+: { serviceMonitor+: serviceMonitor } },
    // List of node taints to tolerate
    withTolerations(tolerations): { backgroundController+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // List of node taints to tolerate
    //
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { backgroundController+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // Topology spread constraints.
    withTopologySpreadConstraints(topologySpreadConstraints): { backgroundController+: { topologySpreadConstraints: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    // Topology spread constraints.
    //
    // **Note:** This function appends passed data to existing values
    withTopologySpreadConstraintsMixin(topologySpreadConstraints): { backgroundController+: { topologySpreadConstraints+: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    withTracing(tracing): { backgroundController+: { tracing: tracing } },
    // **Note:** This function merges passed data with existing values
    withTracingMixin(tracing): { backgroundController+: { tracing+: tracing } },
    // Deployment update strategy. Ref: https://kubernetes.io/docs/concepts/workloads/controllers/deployment/#strategy (default: See [values.yaml](values.yaml))
    withUpdateStrategy(updateStrategy): { backgroundController+: { updateStrategy: updateStrategy } },
    // Deployment update strategy. Ref: https://kubernetes.io/docs/concepts/workloads/controllers/deployment/#strategy (default: See [values.yaml](values.yaml))
    //
    // **Note:** This function merges passed data with existing values
    withUpdateStrategyMixin(updateStrategy): { backgroundController+: { updateStrategy+: updateStrategy } },
  },
  cleanupController: {
    antiAffinity: {
      // Pod antiAffinities toggle. Enabled by default but can be disabled if you want to schedule pods to the same node.
      //
      // Default: `true`
      withEnabled(enabled): { cleanupController+: { antiAffinity+: { enabled: enabled } } },
    },
    // Configure cert-manager to manage TLS certificates. When enabled, cert-manager Certificate resources will be created to provision the TLS certificates for the cleanup controller. Requires cert-manager to be installed in the cluster. Takes precedence over createSelfSignedCert when enabled.
    certManager: {
      // CA certificate configuration
      ca: {
        // Duration of the CA certificate (default 10 years)
        //
        // Default: `"87600h"`
        withDuration(duration): { cleanupController+: { certManager+: { ca+: { duration: duration } } } },
        // Time before expiry to renew the CA certificate (default 30 days)
        //
        // Default: `"720h"`
        withRenewBefore(renewBefore): { cleanupController+: { certManager+: { ca+: { renewBefore: renewBefore } } } },
      },
      // Reference to an existing issuer for signing CA certificates. Only used when createSelfSignedIssuer is false.
      issuerRef: {
        // Group of the issuer
        //
        // Default: `"cert-manager.io"`
        withGroup(group): { cleanupController+: { certManager+: { issuerRef+: { group: group } } } },
        // Kind of the issuer (ClusterIssuer or Issuer)
        //
        // Default: `"ClusterIssuer"`
        withKind(kind): { cleanupController+: { certManager+: { issuerRef+: { kind: kind } } } },
        // Name of the issuer
        //
        // Default: `""`
        withName(name): { cleanupController+: { certManager+: { issuerRef+: { name: name } } } },
      },
      // TLS certificate configuration
      tls: {
        // Duration of the TLS certificate (default 1 year)
        //
        // Default: `"8760h"`
        withDuration(duration): { cleanupController+: { certManager+: { tls+: { duration: duration } } } },
        // Time before expiry to renew the TLS certificate (default 30 days)
        //
        // Default: `"720h"`
        withRenewBefore(renewBefore): { cleanupController+: { certManager+: { tls+: { renewBefore: renewBefore } } } },
      },
      // Key algorithm for certificates (RSA, ECDSA, Ed25519)
      //
      // Default: `"RSA"`
      withAlgorithm(algorithm): { cleanupController+: { certManager+: { algorithm: algorithm } } },
      // CA certificate configuration
      withCa(ca): { cleanupController+: { certManager+: { ca: ca } } },
      // CA certificate configuration
      //
      // **Note:** This function merges passed data with existing values
      withCaMixin(ca): { cleanupController+: { certManager+: { ca+: ca } } },
      // Create a self-signed ClusterIssuer for CA generation. Set to false if you want to use an existing issuer specified in issuerRef.
      //
      // Default: `true`
      withCreateSelfSignedIssuer(createSelfSignedIssuer): { cleanupController+: { certManager+: { createSelfSignedIssuer: createSelfSignedIssuer } } },
      // Enable cert-manager integration for certificate management
      //
      // Default: `false`
      withEnabled(enabled): { cleanupController+: { certManager+: { enabled: enabled } } },
      // Reference to an existing issuer for signing CA certificates. Only used when createSelfSignedIssuer is false.
      withIssuerRef(issuerRef): { cleanupController+: { certManager+: { issuerRef: issuerRef } } },
      // Reference to an existing issuer for signing CA certificates. Only used when createSelfSignedIssuer is false.
      //
      // **Note:** This function merges passed data with existing values
      withIssuerRefMixin(issuerRef): { cleanupController+: { certManager+: { issuerRef+: issuerRef } } },
      // Key size for RSA (2048, 4096) or ECDSA (256, 384). Ignored for Ed25519.
      //
      // Default: `2048`
      withSize(size): { cleanupController+: { certManager+: { size: size } } },
      // TLS certificate configuration
      withTls(tls): { cleanupController+: { certManager+: { tls: tls } } },
      // TLS certificate configuration
      //
      // **Note:** This function merges passed data with existing values
      withTlsMixin(tls): { cleanupController+: { certManager+: { tls+: tls } } },
    },
    image: {
      // Default: `"reg.kyverno.io"`
      withDefaultRegistry(defaultRegistry): { cleanupController+: { image+: { defaultRegistry: defaultRegistry } } },
      // Image pull policy
      //
      // Default: `"IfNotPresent"`
      withPullPolicy(pullPolicy): { cleanupController+: { image+: { pullPolicy: pullPolicy } } },
      // Image registry
      withRegistry(registry): { cleanupController+: { image+: { registry: registry } } },
      // Image repository
      //
      // Default: `"kyverno/cleanup-controller"`
      withRepository(repository): { cleanupController+: { image+: { repository: repository } } },
      // (string) Image tag Defaults to appVersion in Chart.yaml if omitted
      //
      // Default: `"v1.20.0"`
      withTag(tag): { cleanupController+: { image+: { tag: tag } } },
    },
    // Liveness probe. The block is directly forwarded into the deployment, so you can use whatever livenessProbe configuration you want. ref: https://kubernetes.io/docs/tasks/configure-pod-container/configure-liveness-readiness-probes/ (default: See [values.yaml](values.yaml))
    livenessProbe: {
      httpGet: {
        // Default: `"/health/liveness"`
        withPath(path): { cleanupController+: { livenessProbe+: { httpGet+: { path: path } } } },
        // Default: `9443`
        withPort(port): { cleanupController+: { livenessProbe+: { httpGet+: { port: port } } } },
        // Default: `"HTTPS"`
        withScheme(scheme): { cleanupController+: { livenessProbe+: { httpGet+: { scheme: scheme } } } },
      },
      // Default: `2`
      withFailureThreshold(failureThreshold): { cleanupController+: { livenessProbe+: { failureThreshold: failureThreshold } } },
      withHttpGet(httpGet): { cleanupController+: { livenessProbe+: { httpGet: httpGet } } },
      // **Note:** This function merges passed data with existing values
      withHttpGetMixin(httpGet): { cleanupController+: { livenessProbe+: { httpGet+: httpGet } } },
      // Default: `15`
      withInitialDelaySeconds(initialDelaySeconds): { cleanupController+: { livenessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Default: `30`
      withPeriodSeconds(periodSeconds): { cleanupController+: { livenessProbe+: { periodSeconds: periodSeconds } } },
      // Default: `1`
      withSuccessThreshold(successThreshold): { cleanupController+: { livenessProbe+: { successThreshold: successThreshold } } },
      // Default: `5`
      withTimeoutSeconds(timeoutSeconds): { cleanupController+: { livenessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    // Transforms each element using the function f.
    mapExtraEnvVars(f): { cleanupController+: { extraEnvVars: std.map(f, super.extraEnvVars) } },
    // Transforms each element using the function f.
    mapExtraVolumeMounts(f): { cleanupController+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } },
    // Transforms each element using the function f.
    mapExtraVolumes(f): { cleanupController+: { extraVolumes: std.map(f, super.extraVolumes) } },
    // Transforms each element using the function f.
    mapImagePullSecrets(f): { cleanupController+: { imagePullSecrets: std.map(f, super.imagePullSecrets) } },
    // Transforms each element using the function f.
    mapTolerations(f): { cleanupController+: { tolerations: std.map(f, super.tolerations) } },
    // Transforms each element using the function f.
    mapTopologySpreadConstraints(f): { cleanupController+: { topologySpreadConstraints: std.map(f, super.topologySpreadConstraints) } },
    metering: {
      // Otel collector endpoint
      //
      // Default: `""`
      withCollector(collector): { cleanupController+: { metering+: { collector: collector } } },
      // Otel configuration, can be `prometheus` or `grpc`
      //
      // Default: `"prometheus"`
      withConfig(config): { cleanupController+: { metering+: { config: config } } },
      // Otel collector credentials
      //
      // Default: `""`
      withCreds(creds): { cleanupController+: { metering+: { creds: creds } } },
      // Disable metrics export
      //
      // Default: `false`
      withDisabled(disabled): { cleanupController+: { metering+: { disabled: disabled } } },
      // Prometheus endpoint port
      //
      // Default: `8000`
      withPort(port): { cleanupController+: { metering+: { port: port } } },
      // Is TLS required for endpoint
      //
      // Default: `false`
      withSecure(secure): { cleanupController+: { metering+: { secure: secure } } },
      // Key algorithm for self-signed TLS certificates. Supported values: RSA, ECDSA, Ed25519
      //
      // Default: `"RSA"`
      withTlsKeyAlgorithm(tlsKeyAlgorithm): { cleanupController+: { metering+: { tlsKeyAlgorithm: tlsKeyAlgorithm } } },
    },
    metricsService: {
      // Service annotations.
      withAnnotations(annotations): { cleanupController+: { metricsService+: { annotations: annotations } } },
      // Service annotations.
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { cleanupController+: { metricsService+: { annotations+: annotations } } },
      // Create service.
      //
      // Default: `true`
      withCreate(create): { cleanupController+: { metricsService+: { create: create } } },
      // Service node port. Only used if `metricsService.type` is `NodePort`.
      withNodePort(nodePort): { cleanupController+: { metricsService+: { nodePort: nodePort } } },
      // Service port. Metrics server will be exposed at this port.
      //
      // Default: `8000`
      withPort(port): { cleanupController+: { metricsService+: { port: port } } },
      // (string) Service traffic distribution policy. Set to `PreferClose` to route traffic to nearby endpoints, reducing latency and cross-zone costs.
      withTrafficDistribution(trafficDistribution): { cleanupController+: { metricsService+: { trafficDistribution: trafficDistribution } } },
      // Service type.
      //
      // Default: `"ClusterIP"`
      withType(type): { cleanupController+: { metricsService+: { type: type } } },
    },
    networkPolicy: {
      // Transforms each element using the function f.
      mapIngressFrom(f): { cleanupController+: { networkPolicy+: { ingressFrom: std.map(f, super.ingressFrom) } } },
      // When true, use a NetworkPolicy to allow ingress to the webhook This is useful on clusters using Calico and/or native k8s network policies in a default-deny setup.
      //
      // Default: `false`
      withEnabled(enabled): { cleanupController+: { networkPolicy+: { enabled: enabled } } },
      // A list of valid from selectors according to https://kubernetes.io/docs/concepts/services-networking/network-policies.
      withIngressFrom(ingressFrom): { cleanupController+: { networkPolicy+: { ingressFrom: if std.isArray(v=ingressFrom) then ingressFrom else [ingressFrom] } } },
      // A list of valid from selectors according to https://kubernetes.io/docs/concepts/services-networking/network-policies.
      //
      // **Note:** This function appends passed data to existing values
      withIngressFromMixin(ingressFrom): { cleanupController+: { networkPolicy+: { ingressFrom+: if std.isArray(v=ingressFrom) then ingressFrom else [ingressFrom] } } },
    },
    // Pod anti affinity constraints. (default: See [values.yaml](values.yaml))
    podAntiAffinity: {
      // Transforms each element using the function f.
      mapPreferredDuringSchedulingIgnoredDuringExecution(f): { cleanupController+: { podAntiAffinity+: { preferredDuringSchedulingIgnoredDuringExecution: std.map(f, super.preferredDuringSchedulingIgnoredDuringExecution) } } },
      // Helpers to construct a single item of `preferredDuringSchedulingIgnoredDuringExecution`.
      preferredDuringSchedulingIgnoredDuringExecution: {
        podAffinityTerm: {
          labelSelector: {
            // Transforms each element using the function f.
            mapMatchExpressions(f): { podAffinityTerm+: { labelSelector+: { matchExpressions: std.map(f, super.matchExpressions) } } },
            // Helpers to construct a single item of `matchExpressions`.
            matchExpressions: {
              // Transforms each element using the function f.
              mapValues(f): { values: std.map(f, super.values) },
              // Default: `"app.kubernetes.io/component"`
              withKey(key): { key: key },
              // Default: `"In"`
              withOperator(operator): { operator: operator },
              withValues(values): { values: if std.isArray(v=values) then values else [values] },
              // **Note:** This function appends passed data to existing values
              withValuesMixin(values): { values+: if std.isArray(v=values) then values else [values] },
            },
            withMatchExpressions(matchExpressions): { podAffinityTerm+: { labelSelector+: { matchExpressions: if std.isArray(v=matchExpressions) then matchExpressions else [matchExpressions] } } },
            // **Note:** This function appends passed data to existing values
            withMatchExpressionsMixin(matchExpressions): { podAffinityTerm+: { labelSelector+: { matchExpressions+: if std.isArray(v=matchExpressions) then matchExpressions else [matchExpressions] } } },
          },
          withLabelSelector(labelSelector): { podAffinityTerm+: { labelSelector: labelSelector } },
          // **Note:** This function merges passed data with existing values
          withLabelSelectorMixin(labelSelector): { podAffinityTerm+: { labelSelector+: labelSelector } },
          // Default: `"kubernetes.io/hostname"`
          withTopologyKey(topologyKey): { podAffinityTerm+: { topologyKey: topologyKey } },
        },
        withPodAffinityTerm(podAffinityTerm): { podAffinityTerm: podAffinityTerm },
        // **Note:** This function merges passed data with existing values
        withPodAffinityTermMixin(podAffinityTerm): { podAffinityTerm+: podAffinityTerm },
        // Default: `1`
        withWeight(weight): { weight: weight },
      },
      withPreferredDuringSchedulingIgnoredDuringExecution(preferredDuringSchedulingIgnoredDuringExecution): { cleanupController+: { podAntiAffinity+: { preferredDuringSchedulingIgnoredDuringExecution: if std.isArray(v=preferredDuringSchedulingIgnoredDuringExecution) then preferredDuringSchedulingIgnoredDuringExecution else [preferredDuringSchedulingIgnoredDuringExecution] } } },
      // **Note:** This function appends passed data to existing values
      withPreferredDuringSchedulingIgnoredDuringExecutionMixin(preferredDuringSchedulingIgnoredDuringExecution): { cleanupController+: { podAntiAffinity+: { preferredDuringSchedulingIgnoredDuringExecution+: if std.isArray(v=preferredDuringSchedulingIgnoredDuringExecution) then preferredDuringSchedulingIgnoredDuringExecution else [preferredDuringSchedulingIgnoredDuringExecution] } } },
    },
    podDisruptionBudget: {
      // Enable PodDisruptionBudget. Will always be enabled if replicas > 1. This non-declarative behavior should ideally be avoided, but changing it now would be breaking.
      //
      // Default: `false`
      withEnabled(enabled): { cleanupController+: { podDisruptionBudget+: { enabled: enabled } } },
      // Configures the maximum unavailable pods for disruptions. Cannot be used if `minAvailable` is set.
      withMaxUnavailable(maxUnavailable): { cleanupController+: { podDisruptionBudget+: { maxUnavailable: maxUnavailable } } },
      // Configures the minimum available pods for disruptions. Cannot be used if `maxUnavailable` is set.
      //
      // Default: `1`
      withMinAvailable(minAvailable): { cleanupController+: { podDisruptionBudget+: { minAvailable: minAvailable } } },
      // Unhealthy pod eviction policy to be used. Possible values are `IfHealthyBudget` or `AlwaysAllow`.
      withUnhealthyPodEvictionPolicy(unhealthyPodEvictionPolicy): { cleanupController+: { podDisruptionBudget+: { unhealthyPodEvictionPolicy: unhealthyPodEvictionPolicy } } },
    },
    profiling: {
      // Enable profiling
      //
      // Default: `false`
      withEnabled(enabled): { cleanupController+: { profiling+: { enabled: enabled } } },
      // Service node port. Only used if `type` is `NodePort`.
      withNodePort(nodePort): { cleanupController+: { profiling+: { nodePort: nodePort } } },
      // Profiling endpoint port
      //
      // Default: `6060`
      withPort(port): { cleanupController+: { profiling+: { port: port } } },
      // Service type.
      //
      // Default: `"ClusterIP"`
      withServiceType(serviceType): { cleanupController+: { profiling+: { serviceType: serviceType } } },
    },
    rbac: {
      clusterRole: {
        // Transforms each element using the function f.
        mapExtraResources(f): { cleanupController+: { rbac+: { clusterRole+: { extraResources: std.map(f, super.extraResources) } } } },
        // Extra resource permissions to add in the cluster role
        withExtraResources(extraResources): { cleanupController+: { rbac+: { clusterRole+: { extraResources: if std.isArray(v=extraResources) then extraResources else [extraResources] } } } },
        // Extra resource permissions to add in the cluster role
        //
        // **Note:** This function appends passed data to existing values
        withExtraResourcesMixin(extraResources): { cleanupController+: { rbac+: { clusterRole+: { extraResources+: if std.isArray(v=extraResources) then extraResources else [extraResources] } } } },
      },
      coreClusterRole: {
        // Transforms each element using the function f.
        mapExtraResources(f): { cleanupController+: { rbac+: { coreClusterRole+: { extraResources: std.map(f, super.extraResources) } } } },
        // Extra resource permissions to add in the core cluster role. This was introduced to avoid breaking change in the chart but should ideally be moved in `clusterRole.extraResources`. (default: See [values.yaml](values.yaml))
        withExtraResources(extraResources): { cleanupController+: { rbac+: { coreClusterRole+: { extraResources: if std.isArray(v=extraResources) then extraResources else [extraResources] } } } },
        // Extra resource permissions to add in the core cluster role. This was introduced to avoid breaking change in the chart but should ideally be moved in `clusterRole.extraResources`. (default: See [values.yaml](values.yaml))
        //
        // **Note:** This function appends passed data to existing values
        withExtraResourcesMixin(extraResources): { cleanupController+: { rbac+: { coreClusterRole+: { extraResources+: if std.isArray(v=extraResources) then extraResources else [extraResources] } } } },
      },
      serviceAccount: {
        // Projected service account token configuration (only used when automountServiceAccountToken is false)
        projectedServiceAccountToken: {
          // Audience for the projected service account token. If not set, the token will have no audience restriction.
          //
          // Default: `""`
          withAudience(audience): { cleanupController+: { rbac+: { serviceAccount+: { projectedServiceAccountToken+: { audience: audience } } } } },
          // Token expiration time in seconds. The kubelet will request a new token before the token expires.
          //
          // Default: `3600`
          withExpirationSeconds(expirationSeconds): { cleanupController+: { rbac+: { serviceAccount+: { projectedServiceAccountToken+: { expirationSeconds: expirationSeconds } } } } },
        },
        // Annotations for the ServiceAccount
        withAnnotations(annotations): { cleanupController+: { rbac+: { serviceAccount+: { annotations: annotations } } } },
        // Annotations for the ServiceAccount
        //
        // **Note:** This function merges passed data with existing values
        withAnnotationsMixin(annotations): { cleanupController+: { rbac+: { serviceAccount+: { annotations+: annotations } } } },
        // Toggle automounting of the ServiceAccount. When set to false, a projected service account token is used instead which provides time-limited and audience-bound tokens for improved security.
        //
        // Default: `true`
        withAutomountServiceAccountToken(automountServiceAccountToken): { cleanupController+: { rbac+: { serviceAccount+: { automountServiceAccountToken: automountServiceAccountToken } } } },
        // Service account name
        withName(name): { cleanupController+: { rbac+: { serviceAccount+: { name: name } } } },
        // Projected service account token configuration (only used when automountServiceAccountToken is false)
        withProjectedServiceAccountToken(projectedServiceAccountToken): { cleanupController+: { rbac+: { serviceAccount+: { projectedServiceAccountToken: projectedServiceAccountToken } } } },
        // Projected service account token configuration (only used when automountServiceAccountToken is false)
        //
        // **Note:** This function merges passed data with existing values
        withProjectedServiceAccountTokenMixin(projectedServiceAccountToken): { cleanupController+: { rbac+: { serviceAccount+: { projectedServiceAccountToken+: projectedServiceAccountToken } } } },
      },
      withClusterRole(clusterRole): { cleanupController+: { rbac+: { clusterRole: clusterRole } } },
      // **Note:** This function merges passed data with existing values
      withClusterRoleMixin(clusterRole): { cleanupController+: { rbac+: { clusterRole+: clusterRole } } },
      withCoreClusterRole(coreClusterRole): { cleanupController+: { rbac+: { coreClusterRole: coreClusterRole } } },
      // **Note:** This function merges passed data with existing values
      withCoreClusterRoleMixin(coreClusterRole): { cleanupController+: { rbac+: { coreClusterRole+: coreClusterRole } } },
      // Create RBAC resources
      //
      // Default: `true`
      withCreate(create): { cleanupController+: { rbac+: { create: create } } },
      withServiceAccount(serviceAccount): { cleanupController+: { rbac+: { serviceAccount: serviceAccount } } },
      // **Note:** This function merges passed data with existing values
      withServiceAccountMixin(serviceAccount): { cleanupController+: { rbac+: { serviceAccount+: serviceAccount } } },
    },
    // Readiness Probe. The block is directly forwarded into the deployment, so you can use whatever readinessProbe configuration you want. ref: https://kubernetes.io/docs/tasks/configure-pod-container/configure-liveness-readiness-probes/ (default: See [values.yaml](values.yaml))
    readinessProbe: {
      httpGet: {
        // Default: `"/health/readiness"`
        withPath(path): { cleanupController+: { readinessProbe+: { httpGet+: { path: path } } } },
        // Default: `9443`
        withPort(port): { cleanupController+: { readinessProbe+: { httpGet+: { port: port } } } },
        // Default: `"HTTPS"`
        withScheme(scheme): { cleanupController+: { readinessProbe+: { httpGet+: { scheme: scheme } } } },
      },
      // Default: `6`
      withFailureThreshold(failureThreshold): { cleanupController+: { readinessProbe+: { failureThreshold: failureThreshold } } },
      withHttpGet(httpGet): { cleanupController+: { readinessProbe+: { httpGet: httpGet } } },
      // **Note:** This function merges passed data with existing values
      withHttpGetMixin(httpGet): { cleanupController+: { readinessProbe+: { httpGet+: httpGet } } },
      // Default: `5`
      withInitialDelaySeconds(initialDelaySeconds): { cleanupController+: { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Default: `10`
      withPeriodSeconds(periodSeconds): { cleanupController+: { readinessProbe+: { periodSeconds: periodSeconds } } },
      // Default: `1`
      withSuccessThreshold(successThreshold): { cleanupController+: { readinessProbe+: { successThreshold: successThreshold } } },
      // Default: `5`
      withTimeoutSeconds(timeoutSeconds): { cleanupController+: { readinessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    resources: {
      // Pod resource limits
      limits: {
        // Default: `"128Mi"`
        withMemory(memory): { cleanupController+: { resources+: { limits+: { memory: memory } } } },
      },
      // Pod resource requests
      requests: {
        // Default: `"100m"`
        withCpu(cpu): { cleanupController+: { resources+: { requests+: { cpu: cpu } } } },
        // Default: `"64Mi"`
        withMemory(memory): { cleanupController+: { resources+: { requests+: { memory: memory } } } },
      },
      // Pod resource limits
      withLimits(limits): { cleanupController+: { resources+: { limits: limits } } },
      // Pod resource limits
      //
      // **Note:** This function merges passed data with existing values
      withLimitsMixin(limits): { cleanupController+: { resources+: { limits+: limits } } },
      // Pod resource requests
      withRequests(requests): { cleanupController+: { resources+: { requests: requests } } },
      // Pod resource requests
      //
      // **Note:** This function merges passed data with existing values
      withRequestsMixin(requests): { cleanupController+: { resources+: { requests+: requests } } },
    },
    // Security context for the containers
    securityContext: {
      capabilities: {
        // Transforms each element using the function f.
        mapDrop(f): { cleanupController+: { securityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } },
        withDrop(drop): { cleanupController+: { securityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } },
        // **Note:** This function appends passed data to existing values
        withDropMixin(drop): { cleanupController+: { securityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } },
      },
      seccompProfile: {
        // Default: `"RuntimeDefault"`
        withType(type): { cleanupController+: { securityContext+: { seccompProfile+: { type: type } } } },
      },
      // Default: `false`
      withAllowPrivilegeEscalation(allowPrivilegeEscalation): { cleanupController+: { securityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } },
      withCapabilities(capabilities): { cleanupController+: { securityContext+: { capabilities: capabilities } } },
      // **Note:** This function merges passed data with existing values
      withCapabilitiesMixin(capabilities): { cleanupController+: { securityContext+: { capabilities+: capabilities } } },
      // Default: `false`
      withPrivileged(privileged): { cleanupController+: { securityContext+: { privileged: privileged } } },
      // Default: `true`
      withReadOnlyRootFilesystem(readOnlyRootFilesystem): { cleanupController+: { securityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } },
      // Default: `65534`
      withRunAsGroup(runAsGroup): { cleanupController+: { securityContext+: { runAsGroup: runAsGroup } } },
      // Default: `true`
      withRunAsNonRoot(runAsNonRoot): { cleanupController+: { securityContext+: { runAsNonRoot: runAsNonRoot } } },
      // Default: `65534`
      withRunAsUser(runAsUser): { cleanupController+: { securityContext+: { runAsUser: runAsUser } } },
      withSeccompProfile(seccompProfile): { cleanupController+: { securityContext+: { seccompProfile: seccompProfile } } },
      // **Note:** This function merges passed data with existing values
      withSeccompProfileMixin(seccompProfile): { cleanupController+: { securityContext+: { seccompProfile+: seccompProfile } } },
    },
    // cleanupController server port in case you are using hostNetwork: true, you might want to change the port the cleanupController is listening to
    server: {
      // Default: `9443`
      withPort(port): { cleanupController+: { server+: { port: port } } },
    },
    service: {
      // Service annotations.
      withAnnotations(annotations): { cleanupController+: { service+: { annotations: annotations } } },
      // Service annotations.
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { cleanupController+: { service+: { annotations+: annotations } } },
      // Service node port. Only used if `service.type` is `NodePort`.
      withNodePort(nodePort): { cleanupController+: { service+: { nodePort: nodePort } } },
      // Service port.
      //
      // Default: `443`
      withPort(port): { cleanupController+: { service+: { port: port } } },
      // (string) Service traffic distribution policy. Set to `PreferClose` to route traffic to nearby endpoints, reducing latency and cross-zone costs.
      withTrafficDistribution(trafficDistribution): { cleanupController+: { service+: { trafficDistribution: trafficDistribution } } },
      // Service type.
      //
      // Default: `"ClusterIP"`
      withType(type): { cleanupController+: { service+: { type: type } } },
    },
    serviceMonitor: {
      // Transforms each element using the function f.
      mapMetricRelabelings(f): { cleanupController+: { serviceMonitor+: { metricRelabelings: std.map(f, super.metricRelabelings) } } },
      // Transforms each element using the function f.
      mapRelabelings(f): { cleanupController+: { serviceMonitor+: { relabelings: std.map(f, super.relabelings) } } },
      // Additional annotations
      withAdditionalAnnotations(additionalAnnotations): { cleanupController+: { serviceMonitor+: { additionalAnnotations: additionalAnnotations } } },
      // Additional annotations
      //
      // **Note:** This function merges passed data with existing values
      withAdditionalAnnotationsMixin(additionalAnnotations): { cleanupController+: { serviceMonitor+: { additionalAnnotations+: additionalAnnotations } } },
      // Additional labels
      withAdditionalLabels(additionalLabels): { cleanupController+: { serviceMonitor+: { additionalLabels: additionalLabels } } },
      // Additional labels
      //
      // **Note:** This function merges passed data with existing values
      withAdditionalLabelsMixin(additionalLabels): { cleanupController+: { serviceMonitor+: { additionalLabels+: additionalLabels } } },
      // Create a `ServiceMonitor` to collect Prometheus metrics.
      //
      // Default: `false`
      withEnabled(enabled): { cleanupController+: { serviceMonitor+: { enabled: enabled } } },
      // Interval to scrape metrics
      //
      // Default: `"30s"`
      withInterval(interval): { cleanupController+: { serviceMonitor+: { interval: interval } } },
      // MetricRelabelConfigs to apply to samples before ingestion.
      withMetricRelabelings(metricRelabelings): { cleanupController+: { serviceMonitor+: { metricRelabelings: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } },
      // MetricRelabelConfigs to apply to samples before ingestion.
      //
      // **Note:** This function appends passed data to existing values
      withMetricRelabelingsMixin(metricRelabelings): { cleanupController+: { serviceMonitor+: { metricRelabelings+: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } },
      // (string) Override namespace
      withNamespace(namespace): { cleanupController+: { serviceMonitor+: { namespace: namespace } } },
      // RelabelConfigs to apply to samples before scraping
      withRelabelings(relabelings): { cleanupController+: { serviceMonitor+: { relabelings: if std.isArray(v=relabelings) then relabelings else [relabelings] } } },
      // RelabelConfigs to apply to samples before scraping
      //
      // **Note:** This function appends passed data to existing values
      withRelabelingsMixin(relabelings): { cleanupController+: { serviceMonitor+: { relabelings+: if std.isArray(v=relabelings) then relabelings else [relabelings] } } },
      // Timeout if metrics can't be retrieved in given time interval
      //
      // Default: `"25s"`
      withScrapeTimeout(scrapeTimeout): { cleanupController+: { serviceMonitor+: { scrapeTimeout: scrapeTimeout } } },
      // Is TLS required for endpoint
      //
      // Default: `false`
      withSecure(secure): { cleanupController+: { serviceMonitor+: { secure: secure } } },
      // TLS Configuration for endpoint
      withTlsConfig(tlsConfig): { cleanupController+: { serviceMonitor+: { tlsConfig: tlsConfig } } },
      // TLS Configuration for endpoint
      //
      // **Note:** This function merges passed data with existing values
      withTlsConfigMixin(tlsConfig): { cleanupController+: { serviceMonitor+: { tlsConfig+: tlsConfig } } },
    },
    // Startup probe. The block is directly forwarded into the deployment, so you can use whatever startupProbes configuration you want. ref: https://kubernetes.io/docs/tasks/configure-pod-container/configure-liveness-readiness-probes/ (default: See [values.yaml](values.yaml))
    startupProbe: {
      httpGet: {
        // Default: `"/health/liveness"`
        withPath(path): { cleanupController+: { startupProbe+: { httpGet+: { path: path } } } },
        // Default: `9443`
        withPort(port): { cleanupController+: { startupProbe+: { httpGet+: { port: port } } } },
        // Default: `"HTTPS"`
        withScheme(scheme): { cleanupController+: { startupProbe+: { httpGet+: { scheme: scheme } } } },
      },
      // Default: `20`
      withFailureThreshold(failureThreshold): { cleanupController+: { startupProbe+: { failureThreshold: failureThreshold } } },
      withHttpGet(httpGet): { cleanupController+: { startupProbe+: { httpGet: httpGet } } },
      // **Note:** This function merges passed data with existing values
      withHttpGetMixin(httpGet): { cleanupController+: { startupProbe+: { httpGet+: httpGet } } },
      // Default: `2`
      withInitialDelaySeconds(initialDelaySeconds): { cleanupController+: { startupProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Default: `6`
      withPeriodSeconds(periodSeconds): { cleanupController+: { startupProbe+: { periodSeconds: periodSeconds } } },
    },
    tracing: {
      // Traces receiver address
      withAddress(address): { cleanupController+: { tracing+: { address: address } } },
      // Traces receiver credentials
      //
      // Default: `""`
      withCreds(creds): { cleanupController+: { tracing+: { creds: creds } } },
      // Enable tracing
      //
      // Default: `false`
      withEnabled(enabled): { cleanupController+: { tracing+: { enabled: enabled } } },
      // Traces receiver port
      withPort(port): { cleanupController+: { tracing+: { port: port } } },
    },
    // Deployment update strategy. Ref: https://kubernetes.io/docs/concepts/workloads/controllers/deployment/#strategy (default: See [values.yaml](values.yaml))
    updateStrategy: {
      rollingUpdate: {
        // Default: `1`
        withMaxSurge(maxSurge): { cleanupController+: { updateStrategy+: { rollingUpdate+: { maxSurge: maxSurge } } } },
        // Default: `"40%"`
        withMaxUnavailable(maxUnavailable): { cleanupController+: { updateStrategy+: { rollingUpdate+: { maxUnavailable: maxUnavailable } } } },
      },
      withRollingUpdate(rollingUpdate): { cleanupController+: { updateStrategy+: { rollingUpdate: rollingUpdate } } },
      // **Note:** This function merges passed data with existing values
      withRollingUpdateMixin(rollingUpdate): { cleanupController+: { updateStrategy+: { rollingUpdate+: rollingUpdate } } },
      // Default: `"RollingUpdate"`
      withType(type): { cleanupController+: { updateStrategy+: { type: type } } },
    },
    // Deployment annotations.
    withAnnotations(annotations): { cleanupController+: { annotations: annotations } },
    // Deployment annotations.
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { cleanupController+: { annotations+: annotations } },
    withAntiAffinity(antiAffinity): { cleanupController+: { antiAffinity: antiAffinity } },
    // **Note:** This function merges passed data with existing values
    withAntiAffinityMixin(antiAffinity): { cleanupController+: { antiAffinity+: antiAffinity } },
    // Configure cert-manager to manage TLS certificates. When enabled, cert-manager Certificate resources will be created to provision the TLS certificates for the cleanup controller. Requires cert-manager to be installed in the cluster. Takes precedence over createSelfSignedCert when enabled.
    withCertManager(certManager): { cleanupController+: { certManager: certManager } },
    // Configure cert-manager to manage TLS certificates. When enabled, cert-manager Certificate resources will be created to provision the TLS certificates for the cleanup controller. Requires cert-manager to be installed in the cluster. Takes precedence over createSelfSignedCert when enabled.
    //
    // **Note:** This function merges passed data with existing values
    withCertManagerMixin(certManager): { cleanupController+: { certManager+: certManager } },
    // Create self-signed certificates at deployment time. The certificates won't be automatically renewed if this is set to `true`.
    //
    // Default: `false`
    withCreateSelfSignedCert(createSelfSignedCert): { cleanupController+: { createSelfSignedCert: createSelfSignedCert } },
    // `dnsConfig` allows to specify DNS configuration for the pod. For further reference: https://kubernetes.io/docs/concepts/services-networking/dns-pod-service/#pod-dns-config.
    withDnsConfig(dnsConfig): { cleanupController+: { dnsConfig: dnsConfig } },
    // `dnsConfig` allows to specify DNS configuration for the pod. For further reference: https://kubernetes.io/docs/concepts/services-networking/dns-pod-service/#pod-dns-config.
    //
    // **Note:** This function merges passed data with existing values
    withDnsConfigMixin(dnsConfig): { cleanupController+: { dnsConfig+: dnsConfig } },
    // `dnsPolicy` determines the manner in which DNS resolution happens in the cluster. In case of `hostNetwork: true`, usually, the `dnsPolicy` is suitable to be `ClusterFirstWithHostNet`. For further reference: https://kubernetes.io/docs/concepts/services-networking/dns-pod-service/#pod-s-dns-policy.
    //
    // Default: `"ClusterFirst"`
    withDnsPolicy(dnsPolicy): { cleanupController+: { dnsPolicy: dnsPolicy } },
    // Enable cleanup controller.
    //
    // Default: `true`
    withEnabled(enabled): { cleanupController+: { enabled: enabled } },
    // Extra arguments passed to the container on the command line
    withExtraArgs(extraArgs): { cleanupController+: { extraArgs: extraArgs } },
    // Extra arguments passed to the container on the command line
    //
    // **Note:** This function merges passed data with existing values
    withExtraArgsMixin(extraArgs): { cleanupController+: { extraArgs+: extraArgs } },
    // Additional container environment variables.
    withExtraEnvVars(extraEnvVars): { cleanupController+: { extraEnvVars: if std.isArray(v=extraEnvVars) then extraEnvVars else [extraEnvVars] } },
    // Additional container environment variables.
    //
    // **Note:** This function appends passed data to existing values
    withExtraEnvVarsMixin(extraEnvVars): { cleanupController+: { extraEnvVars+: if std.isArray(v=extraEnvVars) then extraEnvVars else [extraEnvVars] } },
    // Additional volumeMounts to be mounted to the main container
    withExtraVolumeMounts(extraVolumeMounts): { cleanupController+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // Additional volumeMounts to be mounted to the main container
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumeMountsMixin(extraVolumeMounts): { cleanupController+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // Additional volumes to be mounted in the pod
    withExtraVolumes(extraVolumes): { cleanupController+: { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // Additional volumes to be mounted in the pod
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumesMixin(extraVolumes): { cleanupController+: { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // Overrides features defined at the root level
    withFeaturesOverride(featuresOverride): { cleanupController+: { featuresOverride: featuresOverride } },
    // Overrides features defined at the root level
    //
    // **Note:** This function merges passed data with existing values
    withFeaturesOverrideMixin(featuresOverride): { cleanupController+: { featuresOverride+: featuresOverride } },
    // Change `hostNetwork` to `true` when you want the pod to share its host's network namespace. Useful for situations like when you end up dealing with a custom CNI over Amazon EKS. Update the `dnsPolicy` accordingly as well to suit the host network mode.
    //
    // Default: `false`
    withHostNetwork(hostNetwork): { cleanupController+: { hostNetwork: hostNetwork } },
    withImage(image): { cleanupController+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { cleanupController+: { image+: image } },
    // Image pull secrets
    withImagePullSecrets(imagePullSecrets): { cleanupController+: { imagePullSecrets: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // Image pull secrets
    //
    // **Note:** This function appends passed data to existing values
    withImagePullSecretsMixin(imagePullSecrets): { cleanupController+: { imagePullSecrets+: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // Deployment labels.
    withLabels(labels): { cleanupController+: { labels: labels } },
    // Deployment labels.
    //
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { cleanupController+: { labels+: labels } },
    // Container lifecycle hooks (e.g. a preStop sleep for graceful shutdown). The sleep action requires Kubernetes 1.30+.
    withLifecycle(lifecycle): { cleanupController+: { lifecycle: lifecycle } },
    // Container lifecycle hooks (e.g. a preStop sleep for graceful shutdown). The sleep action requires Kubernetes 1.30+.
    //
    // **Note:** This function merges passed data with existing values
    withLifecycleMixin(lifecycle): { cleanupController+: { lifecycle+: lifecycle } },
    // Liveness probe. The block is directly forwarded into the deployment, so you can use whatever livenessProbe configuration you want. ref: https://kubernetes.io/docs/tasks/configure-pod-container/configure-liveness-readiness-probes/ (default: See [values.yaml](values.yaml))
    withLivenessProbe(livenessProbe): { cleanupController+: { livenessProbe: livenessProbe } },
    // Liveness probe. The block is directly forwarded into the deployment, so you can use whatever livenessProbe configuration you want. ref: https://kubernetes.io/docs/tasks/configure-pod-container/configure-liveness-readiness-probes/ (default: See [values.yaml](values.yaml))
    //
    // **Note:** This function merges passed data with existing values
    withLivenessProbeMixin(livenessProbe): { cleanupController+: { livenessProbe+: livenessProbe } },
    withMetering(metering): { cleanupController+: { metering: metering } },
    // **Note:** This function merges passed data with existing values
    withMeteringMixin(metering): { cleanupController+: { metering+: metering } },
    withMetricsService(metricsService): { cleanupController+: { metricsService: metricsService } },
    // **Note:** This function merges passed data with existing values
    withMetricsServiceMixin(metricsService): { cleanupController+: { metricsService+: metricsService } },
    withNetworkPolicy(networkPolicy): { cleanupController+: { networkPolicy: networkPolicy } },
    // **Note:** This function merges passed data with existing values
    withNetworkPolicyMixin(networkPolicy): { cleanupController+: { networkPolicy+: networkPolicy } },
    // Node affinity constraints.
    withNodeAffinity(nodeAffinity): { cleanupController+: { nodeAffinity: nodeAffinity } },
    // Node affinity constraints.
    //
    // **Note:** This function merges passed data with existing values
    withNodeAffinityMixin(nodeAffinity): { cleanupController+: { nodeAffinity+: nodeAffinity } },
    // Node labels for pod assignment. Overrides `global.nodeSelector` when non-empty. When empty, the default is `kubernetes.io/os: linux`.
    withNodeSelector(nodeSelector): { cleanupController+: { nodeSelector: nodeSelector } },
    // Node labels for pod assignment. Overrides `global.nodeSelector` when non-empty. When empty, the default is `kubernetes.io/os: linux`.
    //
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { cleanupController+: { nodeSelector+: nodeSelector } },
    // Pod affinity constraints.
    withPodAffinity(podAffinity): { cleanupController+: { podAffinity: podAffinity } },
    // Pod affinity constraints.
    //
    // **Note:** This function merges passed data with existing values
    withPodAffinityMixin(podAffinity): { cleanupController+: { podAffinity+: podAffinity } },
    // Additional annotations to add to each pod
    withPodAnnotations(podAnnotations): { cleanupController+: { podAnnotations: podAnnotations } },
    // Additional annotations to add to each pod
    //
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { cleanupController+: { podAnnotations+: podAnnotations } },
    // Pod anti affinity constraints. (default: See [values.yaml](values.yaml))
    withPodAntiAffinity(podAntiAffinity): { cleanupController+: { podAntiAffinity: podAntiAffinity } },
    // Pod anti affinity constraints. (default: See [values.yaml](values.yaml))
    //
    // **Note:** This function merges passed data with existing values
    withPodAntiAffinityMixin(podAntiAffinity): { cleanupController+: { podAntiAffinity+: podAntiAffinity } },
    withPodDisruptionBudget(podDisruptionBudget): { cleanupController+: { podDisruptionBudget: podDisruptionBudget } },
    // **Note:** This function merges passed data with existing values
    withPodDisruptionBudgetMixin(podDisruptionBudget): { cleanupController+: { podDisruptionBudget+: podDisruptionBudget } },
    // Additional labels to add to each pod
    withPodLabels(podLabels): { cleanupController+: { podLabels: podLabels } },
    // Additional labels to add to each pod
    //
    // **Note:** This function merges passed data with existing values
    withPodLabelsMixin(podLabels): { cleanupController+: { podLabels+: podLabels } },
    // Security context for the pod
    withPodSecurityContext(podSecurityContext): { cleanupController+: { podSecurityContext: podSecurityContext } },
    // Security context for the pod
    //
    // **Note:** This function merges passed data with existing values
    withPodSecurityContextMixin(podSecurityContext): { cleanupController+: { podSecurityContext+: podSecurityContext } },
    // Optional priority class
    //
    // Default: `""`
    withPriorityClassName(priorityClassName): { cleanupController+: { priorityClassName: priorityClassName } },
    withProfiling(profiling): { cleanupController+: { profiling: profiling } },
    // **Note:** This function merges passed data with existing values
    withProfilingMixin(profiling): { cleanupController+: { profiling+: profiling } },
    withRbac(rbac): { cleanupController+: { rbac: rbac } },
    // **Note:** This function merges passed data with existing values
    withRbacMixin(rbac): { cleanupController+: { rbac+: rbac } },
    // Readiness Probe. The block is directly forwarded into the deployment, so you can use whatever readinessProbe configuration you want. ref: https://kubernetes.io/docs/tasks/configure-pod-container/configure-liveness-readiness-probes/ (default: See [values.yaml](values.yaml))
    withReadinessProbe(readinessProbe): { cleanupController+: { readinessProbe: readinessProbe } },
    // Readiness Probe. The block is directly forwarded into the deployment, so you can use whatever readinessProbe configuration you want. ref: https://kubernetes.io/docs/tasks/configure-pod-container/configure-liveness-readiness-probes/ (default: See [values.yaml](values.yaml))
    //
    // **Note:** This function merges passed data with existing values
    withReadinessProbeMixin(readinessProbe): { cleanupController+: { readinessProbe+: readinessProbe } },
    // (int) Desired number of pods
    withReplicas(replicas): { cleanupController+: { replicas: replicas } },
    withResources(resources): { cleanupController+: { resources: resources } },
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { cleanupController+: { resources+: resources } },
    // Resync period for informers
    //
    // Default: `"15m"`
    withResyncPeriod(resyncPeriod): { cleanupController+: { resyncPeriod: resyncPeriod } },
    // The number of revisions to keep
    //
    // Default: `10`
    withRevisionHistoryLimit(revisionHistoryLimit): { cleanupController+: { revisionHistoryLimit: revisionHistoryLimit } },
    // Security context for the containers
    withSecurityContext(securityContext): { cleanupController+: { securityContext: securityContext } },
    // Security context for the containers
    //
    // **Note:** This function merges passed data with existing values
    withSecurityContextMixin(securityContext): { cleanupController+: { securityContext+: securityContext } },
    // cleanupController server port in case you are using hostNetwork: true, you might want to change the port the cleanupController is listening to
    withServer(server): { cleanupController+: { server: server } },
    // cleanupController server port in case you are using hostNetwork: true, you might want to change the port the cleanupController is listening to
    //
    // **Note:** This function merges passed data with existing values
    withServerMixin(server): { cleanupController+: { server+: server } },
    withService(service): { cleanupController+: { service: service } },
    // **Note:** This function merges passed data with existing values
    withServiceMixin(service): { cleanupController+: { service+: service } },
    withServiceMonitor(serviceMonitor): { cleanupController+: { serviceMonitor: serviceMonitor } },
    // **Note:** This function merges passed data with existing values
    withServiceMonitorMixin(serviceMonitor): { cleanupController+: { serviceMonitor+: serviceMonitor } },
    // Startup probe. The block is directly forwarded into the deployment, so you can use whatever startupProbes configuration you want. ref: https://kubernetes.io/docs/tasks/configure-pod-container/configure-liveness-readiness-probes/ (default: See [values.yaml](values.yaml))
    withStartupProbe(startupProbe): { cleanupController+: { startupProbe: startupProbe } },
    // Startup probe. The block is directly forwarded into the deployment, so you can use whatever startupProbes configuration you want. ref: https://kubernetes.io/docs/tasks/configure-pod-container/configure-liveness-readiness-probes/ (default: See [values.yaml](values.yaml))
    //
    // **Note:** This function merges passed data with existing values
    withStartupProbeMixin(startupProbe): { cleanupController+: { startupProbe+: startupProbe } },
    // Key algorithm for self-signed TLS certificates. Supported values: RSA, ECDSA, Ed25519 Only used when createSelfSignedCert is false (Kyverno-managed certificates).
    //
    // Default: `"RSA"`
    withTlsKeyAlgorithm(tlsKeyAlgorithm): { cleanupController+: { tlsKeyAlgorithm: tlsKeyAlgorithm } },
    // List of node taints to tolerate
    withTolerations(tolerations): { cleanupController+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // List of node taints to tolerate
    //
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { cleanupController+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // Topology spread constraints.
    withTopologySpreadConstraints(topologySpreadConstraints): { cleanupController+: { topologySpreadConstraints: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    // Topology spread constraints.
    //
    // **Note:** This function appends passed data to existing values
    withTopologySpreadConstraintsMixin(topologySpreadConstraints): { cleanupController+: { topologySpreadConstraints+: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    withTracing(tracing): { cleanupController+: { tracing: tracing } },
    // **Note:** This function merges passed data with existing values
    withTracingMixin(tracing): { cleanupController+: { tracing+: tracing } },
    // Deployment update strategy. Ref: https://kubernetes.io/docs/concepts/workloads/controllers/deployment/#strategy (default: See [values.yaml](values.yaml))
    withUpdateStrategy(updateStrategy): { cleanupController+: { updateStrategy: updateStrategy } },
    // Deployment update strategy. Ref: https://kubernetes.io/docs/concepts/workloads/controllers/deployment/#strategy (default: See [values.yaml](values.yaml))
    //
    // **Note:** This function merges passed data with existing values
    withUpdateStrategyMixin(updateStrategy): { cleanupController+: { updateStrategy+: updateStrategy } },
  },
  config: {
    // Transforms each element using the function f.
    mapExcludeClusterRoles(f): { config+: { excludeClusterRoles: std.map(f, super.excludeClusterRoles) } },
    // Transforms each element using the function f.
    mapExcludeGroups(f): { config+: { excludeGroups: std.map(f, super.excludeGroups) } },
    // Transforms each element using the function f.
    mapExcludeRoles(f): { config+: { excludeRoles: std.map(f, super.excludeRoles) } },
    // Transforms each element using the function f.
    mapExcludeUsernames(f): { config+: { excludeUsernames: std.map(f, super.excludeUsernames) } },
    // Transforms each element using the function f.
    mapMatchConditions(f): { config+: { matchConditions: std.map(f, super.matchConditions) } },
    // Transforms each element using the function f.
    mapResourceFilters(f): { config+: { resourceFilters: std.map(f, super.resourceFilters) } },
    // Transforms each element using the function f.
    mapResourceFiltersExclude(f): { config+: { resourceFiltersExclude: std.map(f, super.resourceFiltersExclude) } },
    // Transforms each element using the function f.
    mapResourceFiltersExcludeNamespaces(f): { config+: { resourceFiltersExcludeNamespaces: std.map(f, super.resourceFiltersExcludeNamespaces) } },
    // Transforms each element using the function f.
    mapResourceFiltersInclude(f): { config+: { resourceFiltersInclude: std.map(f, super.resourceFiltersInclude) } },
    // Transforms each element using the function f.
    mapResourceFiltersIncludeNamespaces(f): { config+: { resourceFiltersIncludeNamespaces: std.map(f, super.resourceFiltersIncludeNamespaces) } },
    // Defines annotations to set on webhook configurations.
    webhookAnnotations: {
      // Default: `"true"`
      withAdmissionsEnforcerDisabled(admissionsEnforcerDisabled): { config+: { webhookAnnotations+: { 'admissions.enforcer/disabled': admissionsEnforcerDisabled } } },
    },
    // Defines the `namespaceSelector`/`objectSelector` in the webhook configurations. The Kyverno namespace is excluded if `excludeKyvernoNamespace` is `true` (default)
    webhooks: {
      namespaceSelector: {
        // Transforms each element using the function f.
        mapMatchExpressions(f): { config+: { webhooks+: { namespaceSelector+: { matchExpressions: std.map(f, super.matchExpressions) } } } },
        // Helpers to construct a single item of `matchExpressions`.
        matchExpressions: {
          // Transforms each element using the function f.
          mapValues(f): { values: std.map(f, super.values) },
          // Default: `"kubernetes.io/metadata.name"`
          withKey(key): { key: key },
          // Default: `"NotIn"`
          withOperator(operator): { operator: operator },
          withValues(values): { values: if std.isArray(v=values) then values else [values] },
          // **Note:** This function appends passed data to existing values
          withValuesMixin(values): { values+: if std.isArray(v=values) then values else [values] },
        },
        withMatchExpressions(matchExpressions): { config+: { webhooks+: { namespaceSelector+: { matchExpressions: if std.isArray(v=matchExpressions) then matchExpressions else [matchExpressions] } } } },
        // **Note:** This function appends passed data to existing values
        withMatchExpressionsMixin(matchExpressions): { config+: { webhooks+: { namespaceSelector+: { matchExpressions+: if std.isArray(v=matchExpressions) then matchExpressions else [matchExpressions] } } } },
      },
      withNamespaceSelector(namespaceSelector): { config+: { webhooks+: { namespaceSelector: namespaceSelector } } },
      // **Note:** This function merges passed data with existing values
      withNamespaceSelectorMixin(namespaceSelector): { config+: { webhooks+: { namespaceSelector+: namespaceSelector } } },
    },
    // Additional annotations to add to the configmap.
    withAnnotations(annotations): { config+: { annotations: annotations } },
    // Additional annotations to add to the configmap.
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { config+: { annotations+: annotations } },
    // Create the configmap.
    //
    // Default: `true`
    withCreate(create): { config+: { create: create } },
    // The registry hostname used for the image mutation.
    //
    // Default: `"docker.io"`
    withDefaultRegistry(defaultRegistry): { config+: { defaultRegistry: defaultRegistry } },
    // Enable registry mutation for container images. Enabled by default.
    //
    // Default: `true`
    withEnableDefaultRegistryMutation(enableDefaultRegistryMutation): { config+: { enableDefaultRegistryMutation: enableDefaultRegistryMutation } },
    // Enable cleanup of UpdateRequests.
    //
    // Default: `false`
    withEnableUpdateRequestCleanup(enableUpdateRequestCleanup): { config+: { enableUpdateRequestCleanup: enableUpdateRequestCleanup } },
    // Exclude roles
    withExcludeClusterRoles(excludeClusterRoles): { config+: { excludeClusterRoles: if std.isArray(v=excludeClusterRoles) then excludeClusterRoles else [excludeClusterRoles] } },
    // Exclude roles
    //
    // **Note:** This function appends passed data to existing values
    withExcludeClusterRolesMixin(excludeClusterRoles): { config+: { excludeClusterRoles+: if std.isArray(v=excludeClusterRoles) then excludeClusterRoles else [excludeClusterRoles] } },
    // Exclude groups
    withExcludeGroups(excludeGroups): { config+: { excludeGroups: if std.isArray(v=excludeGroups) then excludeGroups else [excludeGroups] } },
    // Exclude groups
    //
    // **Note:** This function appends passed data to existing values
    withExcludeGroupsMixin(excludeGroups): { config+: { excludeGroups+: if std.isArray(v=excludeGroups) then excludeGroups else [excludeGroups] } },
    // Exclude Kyverno namespace Determines if default Kyverno namespace exclusion is enabled for webhooks and resourceFilters
    //
    // Default: `true`
    withExcludeKyvernoNamespace(excludeKyvernoNamespace): { config+: { excludeKyvernoNamespace: excludeKyvernoNamespace } },
    // Exclude roles
    withExcludeRoles(excludeRoles): { config+: { excludeRoles: if std.isArray(v=excludeRoles) then excludeRoles else [excludeRoles] } },
    // Exclude roles
    //
    // **Note:** This function appends passed data to existing values
    withExcludeRolesMixin(excludeRoles): { config+: { excludeRoles+: if std.isArray(v=excludeRoles) then excludeRoles else [excludeRoles] } },
    // Exclude usernames
    withExcludeUsernames(excludeUsernames): { config+: { excludeUsernames: if std.isArray(v=excludeUsernames) then excludeUsernames else [excludeUsernames] } },
    // Exclude usernames
    //
    // **Note:** This function appends passed data to existing values
    withExcludeUsernamesMixin(excludeUsernames): { config+: { excludeUsernames+: if std.isArray(v=excludeUsernames) then excludeUsernames else [excludeUsernames] } },
    // Generate success events.
    //
    // Default: `false`
    withGenerateSuccessEvents(generateSuccessEvents): { config+: { generateSuccessEvents: generateSuccessEvents } },
    // Defines match conditions to set on webhook configurations (requires Kubernetes 1.27+).
    withMatchConditions(matchConditions): { config+: { matchConditions: if std.isArray(v=matchConditions) then matchConditions else [matchConditions] } },
    // Defines match conditions to set on webhook configurations (requires Kubernetes 1.27+).
    //
    // **Note:** This function appends passed data to existing values
    withMatchConditionsMixin(matchConditions): { config+: { matchConditions+: if std.isArray(v=matchConditions) then matchConditions else [matchConditions] } },
    // Maximum cumulative size of context data during policy evaluation. Supports Kubernetes quantity format (e.g., 100Mi, 2Gi) or plain bytes (e.g., 2097152). Limits memory used by context variables to prevent unbounded growth. Increase if policies legitimately need large context data (e.g., processing large ConfigMaps). Set to 0 to disable the limit (not recommended for production). (default: 2Mi)
    withMaxContextSize(maxContextSize): { config+: { maxContextSize: maxContextSize } },
    // (string) The configmap name (required if `create` is `false`).
    withName(name): { config+: { name: name } },
    // Preserve the configmap settings during upgrade.
    //
    // Default: `true`
    withPreserve(preserve): { config+: { preserve: preserve } },
    // Resource types to be skipped by the Kyverno policy engine. Make sure to surround each entry in quotes so that it doesn't get parsed as a nested YAML list. These are joined together without spaces, run through `tpl`, and the result is set in the config map. (default: See [values.yaml](values.yaml))
    withResourceFilters(resourceFilters): { config+: { resourceFilters: if std.isArray(v=resourceFilters) then resourceFilters else [resourceFilters] } },
    // resourceFilters exclude list Items to exclude from config.resourceFilters
    withResourceFiltersExclude(resourceFiltersExclude): { config+: { resourceFiltersExclude: if std.isArray(v=resourceFiltersExclude) then resourceFiltersExclude else [resourceFiltersExclude] } },
    // resourceFilters exclude list Items to exclude from config.resourceFilters
    //
    // **Note:** This function appends passed data to existing values
    withResourceFiltersExcludeMixin(resourceFiltersExclude): { config+: { resourceFiltersExclude+: if std.isArray(v=resourceFiltersExclude) then resourceFiltersExclude else [resourceFiltersExclude] } },
    // resourceFilter namespace exclude Namespaces to exclude from the default resourceFilters
    withResourceFiltersExcludeNamespaces(resourceFiltersExcludeNamespaces): { config+: { resourceFiltersExcludeNamespaces: if std.isArray(v=resourceFiltersExcludeNamespaces) then resourceFiltersExcludeNamespaces else [resourceFiltersExcludeNamespaces] } },
    // resourceFilter namespace exclude Namespaces to exclude from the default resourceFilters
    //
    // **Note:** This function appends passed data to existing values
    withResourceFiltersExcludeNamespacesMixin(resourceFiltersExcludeNamespaces): { config+: { resourceFiltersExcludeNamespaces+: if std.isArray(v=resourceFiltersExcludeNamespaces) then resourceFiltersExcludeNamespaces else [resourceFiltersExcludeNamespaces] } },
    // resourceFilters include list Items to include to config.resourceFilters
    withResourceFiltersInclude(resourceFiltersInclude): { config+: { resourceFiltersInclude: if std.isArray(v=resourceFiltersInclude) then resourceFiltersInclude else [resourceFiltersInclude] } },
    // resourceFilters include list Items to include to config.resourceFilters
    //
    // **Note:** This function appends passed data to existing values
    withResourceFiltersIncludeMixin(resourceFiltersInclude): { config+: { resourceFiltersInclude+: if std.isArray(v=resourceFiltersInclude) then resourceFiltersInclude else [resourceFiltersInclude] } },
    // resourceFilter namespace include Namespaces to include to the default resourceFilters
    withResourceFiltersIncludeNamespaces(resourceFiltersIncludeNamespaces): { config+: { resourceFiltersIncludeNamespaces: if std.isArray(v=resourceFiltersIncludeNamespaces) then resourceFiltersIncludeNamespaces else [resourceFiltersIncludeNamespaces] } },
    // resourceFilter namespace include Namespaces to include to the default resourceFilters
    //
    // **Note:** This function appends passed data to existing values
    withResourceFiltersIncludeNamespacesMixin(resourceFiltersIncludeNamespaces): { config+: { resourceFiltersIncludeNamespaces+: if std.isArray(v=resourceFiltersIncludeNamespaces) then resourceFiltersIncludeNamespaces else [resourceFiltersIncludeNamespaces] } },
    // Resource types to be skipped by the Kyverno policy engine. Make sure to surround each entry in quotes so that it doesn't get parsed as a nested YAML list. These are joined together without spaces, run through `tpl`, and the result is set in the config map. (default: See [values.yaml](values.yaml))
    //
    // **Note:** This function appends passed data to existing values
    withResourceFiltersMixin(resourceFilters): { config+: { resourceFilters+: if std.isArray(v=resourceFilters) then resourceFilters else [resourceFilters] } },
    // Comma-separated list of event actions for which success events should be generated. When set, only success events matching the specified actions are emitted. Requires `generateSuccessEvents` to be `true`. Valid values: "Resource Mutated", "Resource Passed", "Resource Generated", "Resource Cleaned Up". Example: "Resource Mutated" or "Resource Mutated,Resource Generated". (default: "" (empty, all success events are emitted when generateSuccessEvents is true))
    //
    // Default: `""`
    withSuccessEventActions(successEventActions): { config+: { successEventActions: successEventActions } },
    // Defines the TTL for UpdateRequests if cleanup is enabled. Format is a duration string (e.g. 1h, 24h, 168h).
    //
    // Default: `""`
    withUpdateRequestCleanupTTL(updateRequestCleanupTTL): { config+: { updateRequestCleanupTTL: updateRequestCleanupTTL } },
    // Sets the threshold for the total number of UpdateRequests generated for mutateExisitng and generate policies.
    //
    // Default: `1000`
    withUpdateRequestThreshold(updateRequestThreshold): { config+: { updateRequestThreshold: updateRequestThreshold } },
    // Defines annotations to set on webhook configurations.
    withWebhookAnnotations(webhookAnnotations): { config+: { webhookAnnotations: webhookAnnotations } },
    // Defines annotations to set on webhook configurations.
    //
    // **Note:** This function merges passed data with existing values
    withWebhookAnnotationsMixin(webhookAnnotations): { config+: { webhookAnnotations+: webhookAnnotations } },
    // Defines labels to set on webhook configurations.
    withWebhookLabels(webhookLabels): { config+: { webhookLabels: webhookLabels } },
    // Defines labels to set on webhook configurations.
    //
    // **Note:** This function merges passed data with existing values
    withWebhookLabelsMixin(webhookLabels): { config+: { webhookLabels+: webhookLabels } },
    // Defines the `namespaceSelector`/`objectSelector` in the webhook configurations. The Kyverno namespace is excluded if `excludeKyvernoNamespace` is `true` (default)
    withWebhooks(webhooks): { config+: { webhooks: webhooks } },
    // Defines the `namespaceSelector`/`objectSelector` in the webhook configurations. The Kyverno namespace is excluded if `excludeKyvernoNamespace` is `true` (default)
    //
    // **Note:** This function merges passed data with existing values
    withWebhooksMixin(webhooks): { config+: { webhooks+: webhooks } },
  },
  crds: {
    groups: {
      // Install CRDs in group `kyverno.io`. Note: the legacy policy types in this group (`ClusterPolicy`, `Policy`, `ClusterCleanupPolicy`, `CleanupPolicy`, `PolicyException`) are deprecated and will be removed in a future release, migrate to the `policies.kyverno.io` policy types (see https://kyverno.io/docs/guides/migration-to-cel/).
      kyverno: {
        // Default: `true`
        withCleanuppolicies(cleanuppolicies): { crds+: { groups+: { kyverno+: { cleanuppolicies: cleanuppolicies } } } },
        // Default: `true`
        withClustercleanuppolicies(clustercleanuppolicies): { crds+: { groups+: { kyverno+: { clustercleanuppolicies: clustercleanuppolicies } } } },
        // Default: `true`
        withClusterpolicies(clusterpolicies): { crds+: { groups+: { kyverno+: { clusterpolicies: clusterpolicies } } } },
        // Default: `true`
        withGlobalcontextentries(globalcontextentries): { crds+: { groups+: { kyverno+: { globalcontextentries: globalcontextentries } } } },
        // Default: `true`
        withPolicies(policies): { crds+: { groups+: { kyverno+: { policies: policies } } } },
        // Default: `true`
        withPolicyexceptions(policyexceptions): { crds+: { groups+: { kyverno+: { policyexceptions: policyexceptions } } } },
        // Default: `true`
        withUpdaterequests(updaterequests): { crds+: { groups+: { kyverno+: { updaterequests: updaterequests } } } },
      },
      // Install CRDs in group `policies.kyverno.io`
      policies: {
        // Default: `true`
        withDeletingpolicies(deletingpolicies): { crds+: { groups+: { policies+: { deletingpolicies: deletingpolicies } } } },
        // Default: `true`
        withGeneratingpolicies(generatingpolicies): { crds+: { groups+: { policies+: { generatingpolicies: generatingpolicies } } } },
        // Default: `true`
        withImagevalidatingpolicies(imagevalidatingpolicies): { crds+: { groups+: { policies+: { imagevalidatingpolicies: imagevalidatingpolicies } } } },
        // Default: `true`
        withMutatingpolicies(mutatingpolicies): { crds+: { groups+: { policies+: { mutatingpolicies: mutatingpolicies } } } },
        // Default: `true`
        withNamespaceddeletingpolicies(namespaceddeletingpolicies): { crds+: { groups+: { policies+: { namespaceddeletingpolicies: namespaceddeletingpolicies } } } },
        // Default: `true`
        withNamespacedimagevalidatingpolicies(namespacedimagevalidatingpolicies): { crds+: { groups+: { policies+: { namespacedimagevalidatingpolicies: namespacedimagevalidatingpolicies } } } },
        // Default: `true`
        withNamespacedmutatingpolicies(namespacedmutatingpolicies): { crds+: { groups+: { policies+: { namespacedmutatingpolicies: namespacedmutatingpolicies } } } },
        // Default: `true`
        withNamespacedvalidatingpolicies(namespacedvalidatingpolicies): { crds+: { groups+: { policies+: { namespacedvalidatingpolicies: namespacedvalidatingpolicies } } } },
        // Default: `true`
        withPolicyexceptions(policyexceptions): { crds+: { groups+: { policies+: { policyexceptions: policyexceptions } } } },
        // Default: `true`
        withValidatingpolicies(validatingpolicies): { crds+: { groups+: { policies+: { validatingpolicies: validatingpolicies } } } },
      },
      // Install CRDs in group `reports.kyverno.io`
      reports: {
        // Default: `true`
        withClusterephemeralreports(clusterephemeralreports): { crds+: { groups+: { reports+: { clusterephemeralreports: clusterephemeralreports } } } },
        // Default: `true`
        withEphemeralreports(ephemeralreports): { crds+: { groups+: { reports+: { ephemeralreports: ephemeralreports } } } },
      },
      // Install CRDs in group `wgpolicyk8s.io`
      wgpolicyk8s: {
        // Default: `true`
        withClusterpolicyreports(clusterpolicyreports): { crds+: { groups+: { wgpolicyk8s+: { clusterpolicyreports: clusterpolicyreports } } } },
        // Default: `true`
        withPolicyreports(policyreports): { crds+: { groups+: { wgpolicyk8s+: { policyreports: policyreports } } } },
      },
      // Install CRDs in group `kyverno.io`. Note: the legacy policy types in this group (`ClusterPolicy`, `Policy`, `ClusterCleanupPolicy`, `CleanupPolicy`, `PolicyException`) are deprecated and will be removed in a future release, migrate to the `policies.kyverno.io` policy types (see https://kyverno.io/docs/guides/migration-to-cel/).
      withKyverno(kyverno): { crds+: { groups+: { kyverno: kyverno } } },
      // Install CRDs in group `kyverno.io`. Note: the legacy policy types in this group (`ClusterPolicy`, `Policy`, `ClusterCleanupPolicy`, `CleanupPolicy`, `PolicyException`) are deprecated and will be removed in a future release, migrate to the `policies.kyverno.io` policy types (see https://kyverno.io/docs/guides/migration-to-cel/).
      //
      // **Note:** This function merges passed data with existing values
      withKyvernoMixin(kyverno): { crds+: { groups+: { kyverno+: kyverno } } },
      // Install CRDs in group `policies.kyverno.io`
      withPolicies(policies): { crds+: { groups+: { policies: policies } } },
      // Install CRDs in group `policies.kyverno.io`
      //
      // **Note:** This function merges passed data with existing values
      withPoliciesMixin(policies): { crds+: { groups+: { policies+: policies } } },
      // Install CRDs in group `reports.kyverno.io`
      withReports(reports): { crds+: { groups+: { reports: reports } } },
      // Install CRDs in group `reports.kyverno.io`
      //
      // **Note:** This function merges passed data with existing values
      withReportsMixin(reports): { crds+: { groups+: { reports+: reports } } },
      // Install CRDs in group `wgpolicyk8s.io`
      withWgpolicyk8s(wgpolicyk8s): { crds+: { groups+: { wgpolicyk8s: wgpolicyk8s } } },
      // Install CRDs in group `wgpolicyk8s.io`
      //
      // **Note:** This function merges passed data with existing values
      withWgpolicyk8sMixin(wgpolicyk8s): { crds+: { groups+: { wgpolicyk8s+: wgpolicyk8s } } },
    },
    migration: {
      image: {
        // Default: `"reg.kyverno.io"`
        withDefaultRegistry(defaultRegistry): { crds+: { migration+: { image+: { defaultRegistry: defaultRegistry } } } },
        // (string) Image pull policy
        //
        // Default: `"IfNotPresent"`
        withPullPolicy(pullPolicy): { crds+: { migration+: { image+: { pullPolicy: pullPolicy } } } },
        // (string) Image registry
        withRegistry(registry): { crds+: { migration+: { image+: { registry: registry } } } },
        // (string) Image repository
        //
        // Default: `"kyverno/kyverno-cli"`
        withRepository(repository): { crds+: { migration+: { image+: { repository: repository } } } },
        // (string) Image tag Defaults to appVersion in Chart.yaml if omitted
        //
        // Default: `"v1.20.0"`
        withTag(tag): { crds+: { migration+: { image+: { tag: tag } } } },
      },
      // Transforms each element using the function f.
      mapImagePullSecrets(f): { crds+: { migration+: { imagePullSecrets: std.map(f, super.imagePullSecrets) } } },
      // Transforms each element using the function f.
      mapResources(f): { crds+: { migration+: { resources: std.map(f, super.resources) } } },
      // Transforms each element using the function f.
      mapTolerations(f): { crds+: { migration+: { tolerations: std.map(f, super.tolerations) } } },
      podResources: {
        // Pod resource limits
        limits: {
          // Default: `"100m"`
          withCpu(cpu): { crds+: { migration+: { podResources+: { limits+: { cpu: cpu } } } } },
          // Default: `"256Mi"`
          withMemory(memory): { crds+: { migration+: { podResources+: { limits+: { memory: memory } } } } },
        },
        // Pod resource requests
        requests: {
          // Default: `"10m"`
          withCpu(cpu): { crds+: { migration+: { podResources+: { requests+: { cpu: cpu } } } } },
          // Default: `"64Mi"`
          withMemory(memory): { crds+: { migration+: { podResources+: { requests+: { memory: memory } } } } },
        },
        // Pod resource limits
        withLimits(limits): { crds+: { migration+: { podResources+: { limits: limits } } } },
        // Pod resource limits
        //
        // **Note:** This function merges passed data with existing values
        withLimitsMixin(limits): { crds+: { migration+: { podResources+: { limits+: limits } } } },
        // Pod resource requests
        withRequests(requests): { crds+: { migration+: { podResources+: { requests: requests } } } },
        // Pod resource requests
        //
        // **Note:** This function merges passed data with existing values
        withRequestsMixin(requests): { crds+: { migration+: { podResources+: { requests+: requests } } } },
      },
      // Security context for the hook containers
      securityContext: {
        capabilities: {
          // Transforms each element using the function f.
          mapDrop(f): { crds+: { migration+: { securityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } } },
          withDrop(drop): { crds+: { migration+: { securityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } } },
          // **Note:** This function appends passed data to existing values
          withDropMixin(drop): { crds+: { migration+: { securityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } } },
        },
        seccompProfile: {
          // Default: `"RuntimeDefault"`
          withType(type): { crds+: { migration+: { securityContext+: { seccompProfile+: { type: type } } } } },
        },
        // Default: `false`
        withAllowPrivilegeEscalation(allowPrivilegeEscalation): { crds+: { migration+: { securityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } } },
        withCapabilities(capabilities): { crds+: { migration+: { securityContext+: { capabilities: capabilities } } } },
        // **Note:** This function merges passed data with existing values
        withCapabilitiesMixin(capabilities): { crds+: { migration+: { securityContext+: { capabilities+: capabilities } } } },
        // Default: `false`
        withPrivileged(privileged): { crds+: { migration+: { securityContext+: { privileged: privileged } } } },
        // Default: `true`
        withReadOnlyRootFilesystem(readOnlyRootFilesystem): { crds+: { migration+: { securityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } } },
        // Default: `65534`
        withRunAsGroup(runAsGroup): { crds+: { migration+: { securityContext+: { runAsGroup: runAsGroup } } } },
        // Default: `true`
        withRunAsNonRoot(runAsNonRoot): { crds+: { migration+: { securityContext+: { runAsNonRoot: runAsNonRoot } } } },
        // Default: `65534`
        withRunAsUser(runAsUser): { crds+: { migration+: { securityContext+: { runAsUser: runAsUser } } } },
        withSeccompProfile(seccompProfile): { crds+: { migration+: { securityContext+: { seccompProfile: seccompProfile } } } },
        // **Note:** This function merges passed data with existing values
        withSeccompProfileMixin(seccompProfile): { crds+: { migration+: { securityContext+: { seccompProfile+: seccompProfile } } } },
      },
      serviceAccount: {
        // Projected service account token configuration (only used when automountServiceAccountToken is false)
        projectedServiceAccountToken: {
          // Audience for the projected service account token. If not set, the token will have no audience restriction.
          //
          // Default: `""`
          withAudience(audience): { crds+: { migration+: { serviceAccount+: { projectedServiceAccountToken+: { audience: audience } } } } },
          // Token expiration time in seconds. The kubelet will request a new token before the token expires.
          //
          // Default: `3600`
          withExpirationSeconds(expirationSeconds): { crds+: { migration+: { serviceAccount+: { projectedServiceAccountToken+: { expirationSeconds: expirationSeconds } } } } },
        },
        // Toggle automounting of the ServiceAccount. When set to false, a projected service account token is used instead which provides time-limited and audience-bound tokens for improved security.
        //
        // Default: `true`
        withAutomountServiceAccountToken(automountServiceAccountToken): { crds+: { migration+: { serviceAccount+: { automountServiceAccountToken: automountServiceAccountToken } } } },
        // Projected service account token configuration (only used when automountServiceAccountToken is false)
        withProjectedServiceAccountToken(projectedServiceAccountToken): { crds+: { migration+: { serviceAccount+: { projectedServiceAccountToken: projectedServiceAccountToken } } } },
        // Projected service account token configuration (only used when automountServiceAccountToken is false)
        //
        // **Note:** This function merges passed data with existing values
        withProjectedServiceAccountTokenMixin(projectedServiceAccountToken): { crds+: { migration+: { serviceAccount+: { projectedServiceAccountToken+: projectedServiceAccountToken } } } },
      },
      // Enable CRDs migration using helm post upgrade hook
      //
      // Default: `true`
      withEnabled(enabled): { crds+: { migration+: { enabled: enabled } } },
      // Additional CLI flags passed to the migration job
      withExtraArgs(extraArgs): { crds+: { migration+: { extraArgs: extraArgs } } },
      // Additional CLI flags passed to the migration job
      //
      // **Note:** This function merges passed data with existing values
      withExtraArgsMixin(extraArgs): { crds+: { migration+: { extraArgs+: extraArgs } } },
      withImage(image): { crds+: { migration+: { image: image } } },
      // **Note:** This function merges passed data with existing values
      withImageMixin(image): { crds+: { migration+: { image+: image } } },
      // Image pull secrets
      withImagePullSecrets(imagePullSecrets): { crds+: { migration+: { imagePullSecrets: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } } },
      // Image pull secrets
      //
      // **Note:** This function appends passed data to existing values
      withImagePullSecretsMixin(imagePullSecrets): { crds+: { migration+: { imagePullSecrets+: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } } },
      // Node affinity constraints.
      withNodeAffinity(nodeAffinity): { crds+: { migration+: { nodeAffinity: nodeAffinity } } },
      // Node affinity constraints.
      //
      // **Note:** This function merges passed data with existing values
      withNodeAffinityMixin(nodeAffinity): { crds+: { migration+: { nodeAffinity+: nodeAffinity } } },
      // Node labels for pod assignment. Overrides `global.nodeSelector` when non-empty. When empty, the default is `kubernetes.io/os: linux`.
      withNodeSelector(nodeSelector): { crds+: { migration+: { nodeSelector: nodeSelector } } },
      // Node labels for pod assignment. Overrides `global.nodeSelector` when non-empty. When empty, the default is `kubernetes.io/os: linux`.
      //
      // **Note:** This function merges passed data with existing values
      withNodeSelectorMixin(nodeSelector): { crds+: { migration+: { nodeSelector+: nodeSelector } } },
      // Pod affinity constraints.
      withPodAffinity(podAffinity): { crds+: { migration+: { podAffinity: podAffinity } } },
      // Pod affinity constraints.
      //
      // **Note:** This function merges passed data with existing values
      withPodAffinityMixin(podAffinity): { crds+: { migration+: { podAffinity+: podAffinity } } },
      // Pod annotations.
      withPodAnnotations(podAnnotations): { crds+: { migration+: { podAnnotations: podAnnotations } } },
      // Pod annotations.
      //
      // **Note:** This function merges passed data with existing values
      withPodAnnotationsMixin(podAnnotations): { crds+: { migration+: { podAnnotations+: podAnnotations } } },
      // Pod anti affinity constraints.
      withPodAntiAffinity(podAntiAffinity): { crds+: { migration+: { podAntiAffinity: podAntiAffinity } } },
      // Pod anti affinity constraints.
      //
      // **Note:** This function merges passed data with existing values
      withPodAntiAffinityMixin(podAntiAffinity): { crds+: { migration+: { podAntiAffinity+: podAntiAffinity } } },
      // Pod labels.
      withPodLabels(podLabels): { crds+: { migration+: { podLabels: podLabels } } },
      // Pod labels.
      //
      // **Note:** This function merges passed data with existing values
      withPodLabelsMixin(podLabels): { crds+: { migration+: { podLabels+: podLabels } } },
      withPodResources(podResources): { crds+: { migration+: { podResources: podResources } } },
      // **Note:** This function merges passed data with existing values
      withPodResourcesMixin(podResources): { crds+: { migration+: { podResources+: podResources } } },
      // Security context for the pod
      withPodSecurityContext(podSecurityContext): { crds+: { migration+: { podSecurityContext: podSecurityContext } } },
      // Security context for the pod
      //
      // **Note:** This function merges passed data with existing values
      withPodSecurityContextMixin(podSecurityContext): { crds+: { migration+: { podSecurityContext+: podSecurityContext } } },
      // Resources to migrate
      withResources(resources): { crds+: { migration+: { resources: if std.isArray(v=resources) then resources else [resources] } } },
      // Resources to migrate
      //
      // **Note:** This function appends passed data to existing values
      withResourcesMixin(resources): { crds+: { migration+: { resources+: if std.isArray(v=resources) then resources else [resources] } } },
      // Security context for the hook containers
      withSecurityContext(securityContext): { crds+: { migration+: { securityContext: securityContext } } },
      // Security context for the hook containers
      //
      // **Note:** This function merges passed data with existing values
      withSecurityContextMixin(securityContext): { crds+: { migration+: { securityContext+: securityContext } } },
      withServiceAccount(serviceAccount): { crds+: { migration+: { serviceAccount: serviceAccount } } },
      // **Note:** This function merges passed data with existing values
      withServiceAccountMixin(serviceAccount): { crds+: { migration+: { serviceAccount+: serviceAccount } } },
      // List of node taints to tolerate
      withTolerations(tolerations): { crds+: { migration+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } } },
      // List of node taints to tolerate
      //
      // **Note:** This function appends passed data to existing values
      withTolerationsMixin(tolerations): { crds+: { migration+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } } },
    },
    reportsServer: {
      // Kyverno reports-server is used in your cluster
      //
      // Default: `false`
      withEnabled(enabled): { crds+: { reportsServer+: { enabled: enabled } } },
    },
    // Additional CRDs annotations
    withAnnotations(annotations): { crds+: { annotations: annotations } },
    // Additional CRDs annotations
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { crds+: { annotations+: annotations } },
    // Additional CRDs labels
    withCustomLabels(customLabels): { crds+: { customLabels: customLabels } },
    // Additional CRDs labels
    //
    // **Note:** This function merges passed data with existing values
    withCustomLabelsMixin(customLabels): { crds+: { customLabels+: customLabels } },
    withGroups(groups): { crds+: { groups: groups } },
    // **Note:** This function merges passed data with existing values
    withGroupsMixin(groups): { crds+: { groups+: groups } },
    // Whether to have Helm install the Kyverno CRDs, if the CRDs are not installed by Helm, they must be added before policies can be created
    //
    // Default: `true`
    withInstall(install): { crds+: { install: install } },
    withMigration(migration): { crds+: { migration: migration } },
    // **Note:** This function merges passed data with existing values
    withMigrationMixin(migration): { crds+: { migration+: migration } },
    withReportsServer(reportsServer): { crds+: { reportsServer: reportsServer } },
    // **Note:** This function merges passed data with existing values
    withReportsServerMixin(reportsServer): { crds+: { reportsServer+: reportsServer } },
  },
  features: {
    admissionReports: {
      // Enables the feature
      //
      // Default: `true`
      withEnabled(enabled): { features+: { admissionReports+: { enabled: enabled } } },
    },
    aggregateReports: {
      // Enables the feature
      //
      // Default: `true`
      withEnabled(enabled): { features+: { aggregateReports+: { enabled: enabled } } },
    },
    autoUpdateWebhooks: {
      // Enables the feature
      //
      // Default: `true`
      withEnabled(enabled): { features+: { autoUpdateWebhooks+: { enabled: enabled } } },
    },
    backgroundScan: {
      // Background scan interval
      //
      // Default: `"1h"`
      withBackgroundScanInterval(backgroundScanInterval): { features+: { backgroundScan+: { backgroundScanInterval: backgroundScanInterval } } },
      // Number of background scan workers
      //
      // Default: `2`
      withBackgroundScanWorkers(backgroundScanWorkers): { features+: { backgroundScan+: { backgroundScanWorkers: backgroundScanWorkers } } },
      // Enables the feature
      //
      // Default: `true`
      withEnabled(enabled): { features+: { backgroundScan+: { enabled: enabled } } },
      // Skips resource filters in background scan
      //
      // Default: `true`
      withSkipResourceFilters(skipResourceFilters): { features+: { backgroundScan+: { skipResourceFilters: skipResourceFilters } } },
    },
    configMapCaching: {
      // Enables the feature
      //
      // Default: `true`
      withEnabled(enabled): { features+: { configMapCaching+: { enabled: enabled } } },
    },
    controllerRuntimeMetrics: {
      // Bind address for controller-runtime metrics (use "0" to disable it)
      //
      // Default: `":8080"`
      withBindAddress(bindAddress): { features+: { controllerRuntimeMetrics+: { bindAddress: bindAddress } } },
    },
    deferredLoading: {
      // Enables the feature
      //
      // Default: `true`
      withEnabled(enabled): { features+: { deferredLoading+: { enabled: enabled } } },
    },
    dumpPatches: {
      // Enables the feature
      //
      // Default: `false`
      withEnabled(enabled): { features+: { dumpPatches+: { enabled: enabled } } },
    },
    dumpPayload: {
      // Enables the feature
      //
      // Default: `false`
      withEnabled(enabled): { features+: { dumpPayload+: { enabled: enabled } } },
    },
    excludeBootstrapResources: {
      // Excludes cluster bootstrap resources (Node, CertificateSigningRequest) from Fail resource webhooks to avoid a webhook deadlock when the cluster restarts with no Kyverno pods running. Policies targeting these resources are not enforced while enabled.
      //
      // Default: `false`
      withEnabled(enabled): { features+: { excludeBootstrapResources+: { enabled: enabled } } },
    },
    forceFailurePolicyIgnore: {
      // Enables the feature
      //
      // Default: `false`
      withEnabled(enabled): { features+: { forceFailurePolicyIgnore+: { enabled: enabled } } },
    },
    generateMutatingAdmissionPolicy: {
      // Enables the feature
      //
      // Default: `false`
      withEnabled(enabled): { features+: { generateMutatingAdmissionPolicy+: { enabled: enabled } } },
    },
    generateValidatingAdmissionPolicy: {
      // Enables the feature
      //
      // Default: `true`
      withEnabled(enabled): { features+: { generateValidatingAdmissionPolicy+: { enabled: enabled } } },
    },
    globalContext: {
      // Timeout for HTTP API calls made by policies. A value of 0s means no timeout.
      //
      // Default: `"30s"`
      withApiCallTimeout(apiCallTimeout): { features+: { globalContext+: { apiCallTimeout: apiCallTimeout } } },
      // Maximum allowed response size from API Calls. A value of 0 bypasses checks (not recommended)
      //
      // Default: `2000000`
      withMaxApiCallResponseLength(maxApiCallResponseLength): { features+: { globalContext+: { maxApiCallResponseLength: maxApiCallResponseLength } } },
      // Maximum number of entries in the global context store. A value of 0 means unbounded.
      //
      // Default: `0`
      withMaxGlobalContextEntries(maxGlobalContextEntries): { features+: { globalContext+: { maxGlobalContextEntries: maxGlobalContextEntries } } },
    },
    logging: {
      // Logging format
      //
      // Default: `"text"`
      withFormat(format): { features+: { logging+: { format: format } } },
      // Logging verbosity
      //
      // Default: `2`
      withVerbosity(verbosity): { features+: { logging+: { verbosity: verbosity } } },
    },
    mutatingAdmissionPolicyReports: {
      // Enables the feature
      //
      // Default: `false`
      withEnabled(enabled): { features+: { mutatingAdmissionPolicyReports+: { enabled: enabled } } },
    },
    omitEvents: {
      // Transforms each element using the function f.
      mapEventTypes(f): { features+: { omitEvents+: { eventTypes: std.map(f, super.eventTypes) } } },
      // Events which should not be emitted (possible values `PolicyViolation`, `PolicyApplied`, `PolicyError`, and `PolicySkipped`)
      withEventTypes(eventTypes): { features+: { omitEvents+: { eventTypes: if std.isArray(v=eventTypes) then eventTypes else [eventTypes] } } },
      // Events which should not be emitted (possible values `PolicyViolation`, `PolicyApplied`, `PolicyError`, and `PolicySkipped`)
      //
      // **Note:** This function appends passed data to existing values
      withEventTypesMixin(eventTypes): { features+: { omitEvents+: { eventTypes+: if std.isArray(v=eventTypes) then eventTypes else [eventTypes] } } },
    },
    policyExceptions: {
      // Enables the feature
      //
      // Default: `false`
      withEnabled(enabled): { features+: { policyExceptions+: { enabled: enabled } } },
      // Restrict policy exceptions to a single namespace Set to "*" to allow exceptions in all namespaces
      //
      // Default: `""`
      withNamespace(namespace): { features+: { policyExceptions+: { namespace: namespace } } },
    },
    policyReports: {
      // Enables the feature
      //
      // Default: `true`
      withEnabled(enabled): { features+: { policyReports+: { enabled: enabled } } },
    },
    protectGenerationLabels: {
      // Enables generation label protection webhook
      //
      // Default: `true`
      withEnabled(enabled): { features+: { protectGenerationLabels+: { enabled: enabled } } },
    },
    protectManagedResources: {
      // Enables the feature
      //
      // Default: `false`
      withEnabled(enabled): { features+: { protectManagedResources+: { enabled: enabled } } },
    },
    registryClient: {
      // Transforms each element using the function f.
      mapCredentialHelpers(f): { features+: { registryClient+: { credentialHelpers: std.map(f, super.credentialHelpers) } } },
      // Allow insecure registry
      //
      // Default: `false`
      withAllowInsecure(allowInsecure): { features+: { registryClient+: { allowInsecure: allowInsecure } } },
      // Enable registry client helpers
      withCredentialHelpers(credentialHelpers): { features+: { registryClient+: { credentialHelpers: if std.isArray(v=credentialHelpers) then credentialHelpers else [credentialHelpers] } } },
      // Enable registry client helpers
      //
      // **Note:** This function appends passed data to existing values
      withCredentialHelpersMixin(credentialHelpers): { features+: { registryClient+: { credentialHelpers+: if std.isArray(v=credentialHelpers) then credentialHelpers else [credentialHelpers] } } },
    },
    reporting: {
      // Enables the feature
      //
      // Default: `true`
      withGenerate(generate): { features+: { reporting+: { generate: generate } } },
      // Enables the feature
      //
      // Default: `true`
      withImageVerify(imageVerify): { features+: { reporting+: { imageVerify: imageVerify } } },
      // Enables the feature
      //
      // Default: `true`
      withMutate(mutate): { features+: { reporting+: { mutate: mutate } } },
      // Enables the feature
      //
      // Default: `true`
      withMutateExisting(mutateExisting): { features+: { reporting+: { mutateExisting: mutateExisting } } },
      // Enables the feature
      //
      // Default: `true`
      withValidate(validate): { features+: { reporting+: { validate: validate } } },
    },
    ttlController: {
      // Reconciliation interval for the label based cleanup manager
      //
      // Default: `"1m"`
      withReconciliationInterval(reconciliationInterval): { features+: { ttlController+: { reconciliationInterval: reconciliationInterval } } },
    },
    tuf: {
      // Enables the feature
      //
      // Default: `false`
      withEnabled(enabled): { features+: { tuf+: { enabled: enabled } } },
      // (string) Tuf mirror
      withMirror(mirror): { features+: { tuf+: { mirror: mirror } } },
      // (string) Path to Tuf root
      withRoot(root): { features+: { tuf+: { root: root } } },
      // (string) Raw Tuf root
      withRootRaw(rootRaw): { features+: { tuf+: { rootRaw: rootRaw } } },
    },
    validatingAdmissionPolicyReports: {
      // Enables the feature
      //
      // Default: `true`
      withEnabled(enabled): { features+: { validatingAdmissionPolicyReports+: { enabled: enabled } } },
    },
    withAdmissionReports(admissionReports): { features+: { admissionReports: admissionReports } },
    // **Note:** This function merges passed data with existing values
    withAdmissionReportsMixin(admissionReports): { features+: { admissionReports+: admissionReports } },
    withAggregateReports(aggregateReports): { features+: { aggregateReports: aggregateReports } },
    // **Note:** This function merges passed data with existing values
    withAggregateReportsMixin(aggregateReports): { features+: { aggregateReports+: aggregateReports } },
    withAutoUpdateWebhooks(autoUpdateWebhooks): { features+: { autoUpdateWebhooks: autoUpdateWebhooks } },
    // **Note:** This function merges passed data with existing values
    withAutoUpdateWebhooksMixin(autoUpdateWebhooks): { features+: { autoUpdateWebhooks+: autoUpdateWebhooks } },
    withBackgroundScan(backgroundScan): { features+: { backgroundScan: backgroundScan } },
    // **Note:** This function merges passed data with existing values
    withBackgroundScanMixin(backgroundScan): { features+: { backgroundScan+: backgroundScan } },
    withConfigMapCaching(configMapCaching): { features+: { configMapCaching: configMapCaching } },
    // **Note:** This function merges passed data with existing values
    withConfigMapCachingMixin(configMapCaching): { features+: { configMapCaching+: configMapCaching } },
    withControllerRuntimeMetrics(controllerRuntimeMetrics): { features+: { controllerRuntimeMetrics: controllerRuntimeMetrics } },
    // **Note:** This function merges passed data with existing values
    withControllerRuntimeMetricsMixin(controllerRuntimeMetrics): { features+: { controllerRuntimeMetrics+: controllerRuntimeMetrics } },
    withDeferredLoading(deferredLoading): { features+: { deferredLoading: deferredLoading } },
    // **Note:** This function merges passed data with existing values
    withDeferredLoadingMixin(deferredLoading): { features+: { deferredLoading+: deferredLoading } },
    withDumpPatches(dumpPatches): { features+: { dumpPatches: dumpPatches } },
    // **Note:** This function merges passed data with existing values
    withDumpPatchesMixin(dumpPatches): { features+: { dumpPatches+: dumpPatches } },
    withDumpPayload(dumpPayload): { features+: { dumpPayload: dumpPayload } },
    // **Note:** This function merges passed data with existing values
    withDumpPayloadMixin(dumpPayload): { features+: { dumpPayload+: dumpPayload } },
    withExcludeBootstrapResources(excludeBootstrapResources): { features+: { excludeBootstrapResources: excludeBootstrapResources } },
    // **Note:** This function merges passed data with existing values
    withExcludeBootstrapResourcesMixin(excludeBootstrapResources): { features+: { excludeBootstrapResources+: excludeBootstrapResources } },
    withForceFailurePolicyIgnore(forceFailurePolicyIgnore): { features+: { forceFailurePolicyIgnore: forceFailurePolicyIgnore } },
    // **Note:** This function merges passed data with existing values
    withForceFailurePolicyIgnoreMixin(forceFailurePolicyIgnore): { features+: { forceFailurePolicyIgnore+: forceFailurePolicyIgnore } },
    withGenerateMutatingAdmissionPolicy(generateMutatingAdmissionPolicy): { features+: { generateMutatingAdmissionPolicy: generateMutatingAdmissionPolicy } },
    // **Note:** This function merges passed data with existing values
    withGenerateMutatingAdmissionPolicyMixin(generateMutatingAdmissionPolicy): { features+: { generateMutatingAdmissionPolicy+: generateMutatingAdmissionPolicy } },
    withGenerateValidatingAdmissionPolicy(generateValidatingAdmissionPolicy): { features+: { generateValidatingAdmissionPolicy: generateValidatingAdmissionPolicy } },
    // **Note:** This function merges passed data with existing values
    withGenerateValidatingAdmissionPolicyMixin(generateValidatingAdmissionPolicy): { features+: { generateValidatingAdmissionPolicy+: generateValidatingAdmissionPolicy } },
    withGlobalContext(globalContext): { features+: { globalContext: globalContext } },
    // **Note:** This function merges passed data with existing values
    withGlobalContextMixin(globalContext): { features+: { globalContext+: globalContext } },
    withLogging(logging): { features+: { logging: logging } },
    // **Note:** This function merges passed data with existing values
    withLoggingMixin(logging): { features+: { logging+: logging } },
    withMutatingAdmissionPolicyReports(mutatingAdmissionPolicyReports): { features+: { mutatingAdmissionPolicyReports: mutatingAdmissionPolicyReports } },
    // **Note:** This function merges passed data with existing values
    withMutatingAdmissionPolicyReportsMixin(mutatingAdmissionPolicyReports): { features+: { mutatingAdmissionPolicyReports+: mutatingAdmissionPolicyReports } },
    withOmitEvents(omitEvents): { features+: { omitEvents: omitEvents } },
    // **Note:** This function merges passed data with existing values
    withOmitEventsMixin(omitEvents): { features+: { omitEvents+: omitEvents } },
    withPolicyExceptions(policyExceptions): { features+: { policyExceptions: policyExceptions } },
    // **Note:** This function merges passed data with existing values
    withPolicyExceptionsMixin(policyExceptions): { features+: { policyExceptions+: policyExceptions } },
    withPolicyReports(policyReports): { features+: { policyReports: policyReports } },
    // **Note:** This function merges passed data with existing values
    withPolicyReportsMixin(policyReports): { features+: { policyReports+: policyReports } },
    withProtectGenerationLabels(protectGenerationLabels): { features+: { protectGenerationLabels: protectGenerationLabels } },
    // **Note:** This function merges passed data with existing values
    withProtectGenerationLabelsMixin(protectGenerationLabels): { features+: { protectGenerationLabels+: protectGenerationLabels } },
    withProtectManagedResources(protectManagedResources): { features+: { protectManagedResources: protectManagedResources } },
    // **Note:** This function merges passed data with existing values
    withProtectManagedResourcesMixin(protectManagedResources): { features+: { protectManagedResources+: protectManagedResources } },
    withRegistryClient(registryClient): { features+: { registryClient: registryClient } },
    // **Note:** This function merges passed data with existing values
    withRegistryClientMixin(registryClient): { features+: { registryClient+: registryClient } },
    withReporting(reporting): { features+: { reporting: reporting } },
    // **Note:** This function merges passed data with existing values
    withReportingMixin(reporting): { features+: { reporting+: reporting } },
    withTtlController(ttlController): { features+: { ttlController: ttlController } },
    // **Note:** This function merges passed data with existing values
    withTtlControllerMixin(ttlController): { features+: { ttlController+: ttlController } },
    withTuf(tuf): { features+: { tuf: tuf } },
    // **Note:** This function merges passed data with existing values
    withTufMixin(tuf): { features+: { tuf+: tuf } },
    withValidatingAdmissionPolicyReports(validatingAdmissionPolicyReports): { features+: { validatingAdmissionPolicyReports: validatingAdmissionPolicyReports } },
    // **Note:** This function merges passed data with existing values
    withValidatingAdmissionPolicyReportsMixin(validatingAdmissionPolicyReports): { features+: { validatingAdmissionPolicyReports+: validatingAdmissionPolicyReports } },
  },
  global: {
    caCertificates: {
      // Global CA certificates to use with Kyverno deployments This value is expected to be one large string of CA certificates Individual controller values will override this global value
      withData(data): { global+: { caCertificates+: { data: data } } },
      // Global value to set single volume to be mounted for CA certificates for all deployments. Not used when `.Values.global.caCertificates.data` is defined Individual  controller values will override this global value
      withVolume(volume): { global+: { caCertificates+: { volume: volume } } },
      // Global value to set single volume to be mounted for CA certificates for all deployments. Not used when `.Values.global.caCertificates.data` is defined Individual  controller values will override this global value
      //
      // **Note:** This function merges passed data with existing values
      withVolumeMixin(volume): { global+: { caCertificates+: { volume+: volume } } },
    },
    image: {
      // (string) Global value that allows to set a single image registry across all deployments. When set, it will override any values set under `.image.registry` across the chart.
      withRegistry(registry): { global+: { image+: { registry: registry } } },
    },
    // Transforms each element using the function f.
    mapExtraEnvVars(f): { global+: { extraEnvVars: std.map(f, super.extraEnvVars) } },
    // Transforms each element using the function f.
    mapImagePullSecrets(f): { global+: { imagePullSecrets: std.map(f, super.imagePullSecrets) } },
    // Transforms each element using the function f.
    mapTolerations(f): { global+: { tolerations: std.map(f, super.tolerations) } },
    // Global node labels for pod assignment, applied to all chart workloads including controller Deployments, hook Jobs, and Helm test Pods. Non-global (controller) values will override the global value when non-empty. The default `kubernetes.io/os: linux` key is always merged into any user-supplied value and cannot be unset by design, because Kyverno images only run on Linux nodes.
    nodeSelector: {
      // Default: `"linux"`
      withKubernetesIoOs(kubernetesIoOs): { global+: { nodeSelector+: { 'kubernetes.io/os': kubernetesIoOs } } },
    },
    // Internal settings used with `helm template` to generate install manifest
    templating: {
      // Default: `false`
      withDebug(debug): { global+: { templating+: { debug: debug } } },
      // Default: `false`
      withEnabled(enabled): { global+: { templating+: { enabled: enabled } } },
      withVersion(version): { global+: { templating+: { version: version } } },
    },
    withCaCertificates(caCertificates): { global+: { caCertificates: caCertificates } },
    // **Note:** This function merges passed data with existing values
    withCaCertificatesMixin(caCertificates): { global+: { caCertificates+: caCertificates } },
    // Enable/Disable custom resource watcher to invalidate cache
    //
    // Default: `false`
    withCrdWatcher(crdWatcher): { global+: { crdWatcher: crdWatcher } },
    // Additional container environment variables to apply to all containers and init containers
    withExtraEnvVars(extraEnvVars): { global+: { extraEnvVars: if std.isArray(v=extraEnvVars) then extraEnvVars else [extraEnvVars] } },
    // Additional container environment variables to apply to all containers and init containers
    //
    // **Note:** This function appends passed data to existing values
    withExtraEnvVarsMixin(extraEnvVars): { global+: { extraEnvVars+: if std.isArray(v=extraEnvVars) then extraEnvVars else [extraEnvVars] } },
    withImage(image): { global+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { global+: { image+: image } },
    // (list) Global list of Image pull secrets When set, it will override any values set under `imagePullSecrets` under different components across the chart.
    withImagePullSecrets(imagePullSecrets): { global+: { imagePullSecrets: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // (list) Global list of Image pull secrets When set, it will override any values set under `imagePullSecrets` under different components across the chart.
    //
    // **Note:** This function appends passed data to existing values
    withImagePullSecretsMixin(imagePullSecrets): { global+: { imagePullSecrets+: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // Global node labels for pod assignment, applied to all chart workloads including controller Deployments, hook Jobs, and Helm test Pods. Non-global (controller) values will override the global value when non-empty. The default `kubernetes.io/os: linux` key is always merged into any user-supplied value and cannot be unset by design, because Kyverno images only run on Linux nodes.
    withNodeSelector(nodeSelector): { global+: { nodeSelector: nodeSelector } },
    // Global node labels for pod assignment, applied to all chart workloads including controller Deployments, hook Jobs, and Helm test Pods. Non-global (controller) values will override the global value when non-empty. The default `kubernetes.io/os: linux` key is always merged into any user-supplied value and cannot be unset by design, because Kyverno images only run on Linux nodes.
    //
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { global+: { nodeSelector+: nodeSelector } },
    // Global priority class name for pod priority. Non-global values will override the global value.
    //
    // Default: `""`
    withPriorityClassName(priorityClassName): { global+: { priorityClassName: priorityClassName } },
    // Resync period for informers
    //
    // Default: `"15m"`
    withResyncPeriod(resyncPeriod): { global+: { resyncPeriod: resyncPeriod } },
    // Internal settings used with `helm template` to generate install manifest
    withTemplating(templating): { global+: { templating: templating } },
    // Internal settings used with `helm template` to generate install manifest
    //
    // **Note:** This function merges passed data with existing values
    withTemplatingMixin(templating): { global+: { templating+: templating } },
    // Global List of node taints to tolerate. Non-global values will override the global value.
    withTolerations(tolerations): { global+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // Global List of node taints to tolerate. Non-global values will override the global value.
    //
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { global+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
  },
  grafana: {
    // create GrafanaDashboard custom resource referencing to the configMap. according to https://grafana-operator.github.io/grafana-operator/docs/examples/dashboard_from_configmap/readme/
    grafanaDashboard: {
      matchLabels: {
        // Default: `"grafana"`
        withDashboards(dashboards): { grafana+: { grafanaDashboard+: { matchLabels+: { dashboards: dashboards } } } },
      },
      // Default: `true`
      withAllowCrossNamespaceImport(allowCrossNamespaceImport): { grafana+: { grafanaDashboard+: { allowCrossNamespaceImport: allowCrossNamespaceImport } } },
      // Default: `false`
      withCreate(create): { grafana+: { grafanaDashboard+: { create: create } } },
      // Default: `"kyverno"`
      withFolder(folder): { grafana+: { grafanaDashboard+: { folder: folder } } },
      withMatchLabels(matchLabels): { grafana+: { grafanaDashboard+: { matchLabels: matchLabels } } },
      // **Note:** This function merges passed data with existing values
      withMatchLabelsMixin(matchLabels): { grafana+: { grafanaDashboard+: { matchLabels+: matchLabels } } },
    },
    // Grafana dashboard configmap labels
    labels: {
      // Default: `"1"`
      withGrafanaDashboard(grafanaDashboard): { grafana+: { labels+: { grafana_dashboard: grafanaDashboard } } },
    },
    // Grafana dashboard configmap annotations.
    withAnnotations(annotations): { grafana+: { annotations: annotations } },
    // Grafana dashboard configmap annotations.
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { grafana+: { annotations+: annotations } },
    // Configmap name template.
    //
    // Default: `"{{ include \"kyverno.fullname\" . }}-grafana"`
    withConfigMapName(configMapName): { grafana+: { configMapName: configMapName } },
    // Enable grafana dashboard creation.
    //
    // Default: `false`
    withEnabled(enabled): { grafana+: { enabled: enabled } },
    // create GrafanaDashboard custom resource referencing to the configMap. according to https://grafana-operator.github.io/grafana-operator/docs/examples/dashboard_from_configmap/readme/
    withGrafanaDashboard(grafanaDashboard): { grafana+: { grafanaDashboard: grafanaDashboard } },
    // create GrafanaDashboard custom resource referencing to the configMap. according to https://grafana-operator.github.io/grafana-operator/docs/examples/dashboard_from_configmap/readme/
    //
    // **Note:** This function merges passed data with existing values
    withGrafanaDashboardMixin(grafanaDashboard): { grafana+: { grafanaDashboard+: grafanaDashboard } },
    // Grafana dashboard configmap labels
    withLabels(labels): { grafana+: { labels: labels } },
    // Grafana dashboard configmap labels
    //
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { grafana+: { labels+: labels } },
    // (string) Namespace to create the grafana dashboard configmap. If not set, it will be created in the same namespace where the chart is deployed.
    withNamespace(namespace): { grafana+: { namespace: namespace } },
  },
  // Values of the `kyverno-api` subchart.
  kyvernoApi: {
    // Additional CRDs annotations
    withAnnotations(annotations): { 'kyverno-api'+: { annotations: annotations } },
    // Additional CRDs annotations
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { 'kyverno-api'+: { annotations+: annotations } },
    // Additional CRDs labels
    withLabels(labels): { 'kyverno-api'+: { labels: labels } },
    // Additional CRDs labels
    //
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { 'kyverno-api'+: { labels+: labels } },
  },
  // Transforms each element using the function f.
  mapExistingImagePullSecrets(f): { existingImagePullSecrets: std.map(f, super.existingImagePullSecrets) },
  metricsConfig: {
    // Transforms each element using the function f.
    mapBucketBoundaries(f): { metricsConfig+: { bucketBoundaries: std.map(f, super.bucketBoundaries) } },
    // (map) Configures the exposure of individual metrics, by default all metrics and all labels are exported, changing this configuration requires restart of the kyverno admission controller
    metricsExposure: {
      kyvernoAdmissionRequestsTotal: {
        // Transforms each element using the function f.
        mapDisabledLabelDimensions(f): { metricsConfig+: { metricsExposure+: { kyverno_admission_requests_total+: { disabledLabelDimensions: std.map(f, super.disabledLabelDimensions) } } } },
        withDisabledLabelDimensions(disabledLabelDimensions): { metricsConfig+: { metricsExposure+: { kyverno_admission_requests_total+: { disabledLabelDimensions: if std.isArray(v=disabledLabelDimensions) then disabledLabelDimensions else [disabledLabelDimensions] } } } },
        // **Note:** This function appends passed data to existing values
        withDisabledLabelDimensionsMixin(disabledLabelDimensions): { metricsConfig+: { metricsExposure+: { kyverno_admission_requests_total+: { disabledLabelDimensions+: if std.isArray(v=disabledLabelDimensions) then disabledLabelDimensions else [disabledLabelDimensions] } } } },
      },
      kyvernoAdmissionReviewDurationSeconds: {
        // Transforms each element using the function f.
        mapDisabledLabelDimensions(f): { metricsConfig+: { metricsExposure+: { kyverno_admission_review_duration_seconds+: { disabledLabelDimensions: std.map(f, super.disabledLabelDimensions) } } } },
        withDisabledLabelDimensions(disabledLabelDimensions): { metricsConfig+: { metricsExposure+: { kyverno_admission_review_duration_seconds+: { disabledLabelDimensions: if std.isArray(v=disabledLabelDimensions) then disabledLabelDimensions else [disabledLabelDimensions] } } } },
        // **Note:** This function appends passed data to existing values
        withDisabledLabelDimensionsMixin(disabledLabelDimensions): { metricsConfig+: { metricsExposure+: { kyverno_admission_review_duration_seconds+: { disabledLabelDimensions+: if std.isArray(v=disabledLabelDimensions) then disabledLabelDimensions else [disabledLabelDimensions] } } } },
      },
      kyvernoGeneratingPolicyExecutionDurationSeconds: {
        // Transforms each element using the function f.
        mapDisabledLabelDimensions(f): { metricsConfig+: { metricsExposure+: { kyverno_generating_policy_execution_duration_seconds+: { disabledLabelDimensions: std.map(f, super.disabledLabelDimensions) } } } },
        withDisabledLabelDimensions(disabledLabelDimensions): { metricsConfig+: { metricsExposure+: { kyverno_generating_policy_execution_duration_seconds+: { disabledLabelDimensions: if std.isArray(v=disabledLabelDimensions) then disabledLabelDimensions else [disabledLabelDimensions] } } } },
        // **Note:** This function appends passed data to existing values
        withDisabledLabelDimensionsMixin(disabledLabelDimensions): { metricsConfig+: { metricsExposure+: { kyverno_generating_policy_execution_duration_seconds+: { disabledLabelDimensions+: if std.isArray(v=disabledLabelDimensions) then disabledLabelDimensions else [disabledLabelDimensions] } } } },
      },
      kyvernoGeneratingPolicyResultsTotal: {
        // Transforms each element using the function f.
        mapDisabledLabelDimensions(f): { metricsConfig+: { metricsExposure+: { kyverno_generating_policy_results_total+: { disabledLabelDimensions: std.map(f, super.disabledLabelDimensions) } } } },
        withDisabledLabelDimensions(disabledLabelDimensions): { metricsConfig+: { metricsExposure+: { kyverno_generating_policy_results_total+: { disabledLabelDimensions: if std.isArray(v=disabledLabelDimensions) then disabledLabelDimensions else [disabledLabelDimensions] } } } },
        // **Note:** This function appends passed data to existing values
        withDisabledLabelDimensionsMixin(disabledLabelDimensions): { metricsConfig+: { metricsExposure+: { kyverno_generating_policy_results_total+: { disabledLabelDimensions+: if std.isArray(v=disabledLabelDimensions) then disabledLabelDimensions else [disabledLabelDimensions] } } } },
      },
      kyvernoImageValidatingPolicyExecutionDurationSeconds: {
        // Transforms each element using the function f.
        mapDisabledLabelDimensions(f): { metricsConfig+: { metricsExposure+: { kyverno_image_validating_policy_execution_duration_seconds+: { disabledLabelDimensions: std.map(f, super.disabledLabelDimensions) } } } },
        withDisabledLabelDimensions(disabledLabelDimensions): { metricsConfig+: { metricsExposure+: { kyverno_image_validating_policy_execution_duration_seconds+: { disabledLabelDimensions: if std.isArray(v=disabledLabelDimensions) then disabledLabelDimensions else [disabledLabelDimensions] } } } },
        // **Note:** This function appends passed data to existing values
        withDisabledLabelDimensionsMixin(disabledLabelDimensions): { metricsConfig+: { metricsExposure+: { kyverno_image_validating_policy_execution_duration_seconds+: { disabledLabelDimensions+: if std.isArray(v=disabledLabelDimensions) then disabledLabelDimensions else [disabledLabelDimensions] } } } },
      },
      kyvernoImageValidatingPolicyResultsTotal: {
        // Transforms each element using the function f.
        mapDisabledLabelDimensions(f): { metricsConfig+: { metricsExposure+: { kyverno_image_validating_policy_results_total+: { disabledLabelDimensions: std.map(f, super.disabledLabelDimensions) } } } },
        withDisabledLabelDimensions(disabledLabelDimensions): { metricsConfig+: { metricsExposure+: { kyverno_image_validating_policy_results_total+: { disabledLabelDimensions: if std.isArray(v=disabledLabelDimensions) then disabledLabelDimensions else [disabledLabelDimensions] } } } },
        // **Note:** This function appends passed data to existing values
        withDisabledLabelDimensionsMixin(disabledLabelDimensions): { metricsConfig+: { metricsExposure+: { kyverno_image_validating_policy_results_total+: { disabledLabelDimensions+: if std.isArray(v=disabledLabelDimensions) then disabledLabelDimensions else [disabledLabelDimensions] } } } },
      },
      kyvernoMutatingPolicyExecutionDurationSeconds: {
        // Transforms each element using the function f.
        mapDisabledLabelDimensions(f): { metricsConfig+: { metricsExposure+: { kyverno_mutating_policy_execution_duration_seconds+: { disabledLabelDimensions: std.map(f, super.disabledLabelDimensions) } } } },
        withDisabledLabelDimensions(disabledLabelDimensions): { metricsConfig+: { metricsExposure+: { kyverno_mutating_policy_execution_duration_seconds+: { disabledLabelDimensions: if std.isArray(v=disabledLabelDimensions) then disabledLabelDimensions else [disabledLabelDimensions] } } } },
        // **Note:** This function appends passed data to existing values
        withDisabledLabelDimensionsMixin(disabledLabelDimensions): { metricsConfig+: { metricsExposure+: { kyverno_mutating_policy_execution_duration_seconds+: { disabledLabelDimensions+: if std.isArray(v=disabledLabelDimensions) then disabledLabelDimensions else [disabledLabelDimensions] } } } },
      },
      kyvernoMutatingPolicyResultsTotal: {
        // Transforms each element using the function f.
        mapDisabledLabelDimensions(f): { metricsConfig+: { metricsExposure+: { kyverno_mutating_policy_results_total+: { disabledLabelDimensions: std.map(f, super.disabledLabelDimensions) } } } },
        withDisabledLabelDimensions(disabledLabelDimensions): { metricsConfig+: { metricsExposure+: { kyverno_mutating_policy_results_total+: { disabledLabelDimensions: if std.isArray(v=disabledLabelDimensions) then disabledLabelDimensions else [disabledLabelDimensions] } } } },
        // **Note:** This function appends passed data to existing values
        withDisabledLabelDimensionsMixin(disabledLabelDimensions): { metricsConfig+: { metricsExposure+: { kyverno_mutating_policy_results_total+: { disabledLabelDimensions+: if std.isArray(v=disabledLabelDimensions) then disabledLabelDimensions else [disabledLabelDimensions] } } } },
      },
      kyvernoValidatingPolicyExecutionDurationSeconds: {
        // Transforms each element using the function f.
        mapDisabledLabelDimensions(f): { metricsConfig+: { metricsExposure+: { kyverno_validating_policy_execution_duration_seconds+: { disabledLabelDimensions: std.map(f, super.disabledLabelDimensions) } } } },
        withDisabledLabelDimensions(disabledLabelDimensions): { metricsConfig+: { metricsExposure+: { kyverno_validating_policy_execution_duration_seconds+: { disabledLabelDimensions: if std.isArray(v=disabledLabelDimensions) then disabledLabelDimensions else [disabledLabelDimensions] } } } },
        // **Note:** This function appends passed data to existing values
        withDisabledLabelDimensionsMixin(disabledLabelDimensions): { metricsConfig+: { metricsExposure+: { kyverno_validating_policy_execution_duration_seconds+: { disabledLabelDimensions+: if std.isArray(v=disabledLabelDimensions) then disabledLabelDimensions else [disabledLabelDimensions] } } } },
      },
      kyvernoValidatingPolicyResultsTotal: {
        // Transforms each element using the function f.
        mapDisabledLabelDimensions(f): { metricsConfig+: { metricsExposure+: { kyverno_validating_policy_results_total+: { disabledLabelDimensions: std.map(f, super.disabledLabelDimensions) } } } },
        withDisabledLabelDimensions(disabledLabelDimensions): { metricsConfig+: { metricsExposure+: { kyverno_validating_policy_results_total+: { disabledLabelDimensions: if std.isArray(v=disabledLabelDimensions) then disabledLabelDimensions else [disabledLabelDimensions] } } } },
        // **Note:** This function appends passed data to existing values
        withDisabledLabelDimensionsMixin(disabledLabelDimensions): { metricsConfig+: { metricsExposure+: { kyverno_validating_policy_results_total+: { disabledLabelDimensions+: if std.isArray(v=disabledLabelDimensions) then disabledLabelDimensions else [disabledLabelDimensions] } } } },
      },
      withKyvernoAdmissionRequestsTotal(kyvernoAdmissionRequestsTotal): { metricsConfig+: { metricsExposure+: { kyverno_admission_requests_total: kyvernoAdmissionRequestsTotal } } },
      // **Note:** This function merges passed data with existing values
      withKyvernoAdmissionRequestsTotalMixin(kyvernoAdmissionRequestsTotal): { metricsConfig+: { metricsExposure+: { kyverno_admission_requests_total+: kyvernoAdmissionRequestsTotal } } },
      withKyvernoAdmissionReviewDurationSeconds(kyvernoAdmissionReviewDurationSeconds): { metricsConfig+: { metricsExposure+: { kyverno_admission_review_duration_seconds: kyvernoAdmissionReviewDurationSeconds } } },
      // **Note:** This function merges passed data with existing values
      withKyvernoAdmissionReviewDurationSecondsMixin(kyvernoAdmissionReviewDurationSeconds): { metricsConfig+: { metricsExposure+: { kyverno_admission_review_duration_seconds+: kyvernoAdmissionReviewDurationSeconds } } },
      withKyvernoGeneratingPolicyExecutionDurationSeconds(kyvernoGeneratingPolicyExecutionDurationSeconds): { metricsConfig+: { metricsExposure+: { kyverno_generating_policy_execution_duration_seconds: kyvernoGeneratingPolicyExecutionDurationSeconds } } },
      // **Note:** This function merges passed data with existing values
      withKyvernoGeneratingPolicyExecutionDurationSecondsMixin(kyvernoGeneratingPolicyExecutionDurationSeconds): { metricsConfig+: { metricsExposure+: { kyverno_generating_policy_execution_duration_seconds+: kyvernoGeneratingPolicyExecutionDurationSeconds } } },
      withKyvernoGeneratingPolicyResultsTotal(kyvernoGeneratingPolicyResultsTotal): { metricsConfig+: { metricsExposure+: { kyverno_generating_policy_results_total: kyvernoGeneratingPolicyResultsTotal } } },
      // **Note:** This function merges passed data with existing values
      withKyvernoGeneratingPolicyResultsTotalMixin(kyvernoGeneratingPolicyResultsTotal): { metricsConfig+: { metricsExposure+: { kyverno_generating_policy_results_total+: kyvernoGeneratingPolicyResultsTotal } } },
      withKyvernoImageValidatingPolicyExecutionDurationSeconds(kyvernoImageValidatingPolicyExecutionDurationSeconds): { metricsConfig+: { metricsExposure+: { kyverno_image_validating_policy_execution_duration_seconds: kyvernoImageValidatingPolicyExecutionDurationSeconds } } },
      // **Note:** This function merges passed data with existing values
      withKyvernoImageValidatingPolicyExecutionDurationSecondsMixin(kyvernoImageValidatingPolicyExecutionDurationSeconds): { metricsConfig+: { metricsExposure+: { kyverno_image_validating_policy_execution_duration_seconds+: kyvernoImageValidatingPolicyExecutionDurationSeconds } } },
      withKyvernoImageValidatingPolicyResultsTotal(kyvernoImageValidatingPolicyResultsTotal): { metricsConfig+: { metricsExposure+: { kyverno_image_validating_policy_results_total: kyvernoImageValidatingPolicyResultsTotal } } },
      // **Note:** This function merges passed data with existing values
      withKyvernoImageValidatingPolicyResultsTotalMixin(kyvernoImageValidatingPolicyResultsTotal): { metricsConfig+: { metricsExposure+: { kyverno_image_validating_policy_results_total+: kyvernoImageValidatingPolicyResultsTotal } } },
      withKyvernoMutatingPolicyExecutionDurationSeconds(kyvernoMutatingPolicyExecutionDurationSeconds): { metricsConfig+: { metricsExposure+: { kyverno_mutating_policy_execution_duration_seconds: kyvernoMutatingPolicyExecutionDurationSeconds } } },
      // **Note:** This function merges passed data with existing values
      withKyvernoMutatingPolicyExecutionDurationSecondsMixin(kyvernoMutatingPolicyExecutionDurationSeconds): { metricsConfig+: { metricsExposure+: { kyverno_mutating_policy_execution_duration_seconds+: kyvernoMutatingPolicyExecutionDurationSeconds } } },
      withKyvernoMutatingPolicyResultsTotal(kyvernoMutatingPolicyResultsTotal): { metricsConfig+: { metricsExposure+: { kyverno_mutating_policy_results_total: kyvernoMutatingPolicyResultsTotal } } },
      // **Note:** This function merges passed data with existing values
      withKyvernoMutatingPolicyResultsTotalMixin(kyvernoMutatingPolicyResultsTotal): { metricsConfig+: { metricsExposure+: { kyverno_mutating_policy_results_total+: kyvernoMutatingPolicyResultsTotal } } },
      withKyvernoValidatingPolicyExecutionDurationSeconds(kyvernoValidatingPolicyExecutionDurationSeconds): { metricsConfig+: { metricsExposure+: { kyverno_validating_policy_execution_duration_seconds: kyvernoValidatingPolicyExecutionDurationSeconds } } },
      // **Note:** This function merges passed data with existing values
      withKyvernoValidatingPolicyExecutionDurationSecondsMixin(kyvernoValidatingPolicyExecutionDurationSeconds): { metricsConfig+: { metricsExposure+: { kyverno_validating_policy_execution_duration_seconds+: kyvernoValidatingPolicyExecutionDurationSeconds } } },
      withKyvernoValidatingPolicyResultsTotal(kyvernoValidatingPolicyResultsTotal): { metricsConfig+: { metricsExposure+: { kyverno_validating_policy_results_total: kyvernoValidatingPolicyResultsTotal } } },
      // **Note:** This function merges passed data with existing values
      withKyvernoValidatingPolicyResultsTotalMixin(kyvernoValidatingPolicyResultsTotal): { metricsConfig+: { metricsExposure+: { kyverno_validating_policy_results_total+: kyvernoValidatingPolicyResultsTotal } } },
    },
    namespaces: {
      // Transforms each element using the function f.
      mapExclude(f): { metricsConfig+: { namespaces+: { exclude: std.map(f, super.exclude) } } },
      // Transforms each element using the function f.
      mapInclude(f): { metricsConfig+: { namespaces+: { include: std.map(f, super.include) } } },
      // list of namespaces to NOT capture metrics for.
      withExclude(exclude): { metricsConfig+: { namespaces+: { exclude: if std.isArray(v=exclude) then exclude else [exclude] } } },
      // list of namespaces to NOT capture metrics for.
      //
      // **Note:** This function appends passed data to existing values
      withExcludeMixin(exclude): { metricsConfig+: { namespaces+: { exclude+: if std.isArray(v=exclude) then exclude else [exclude] } } },
      // List of namespaces to capture metrics for.
      withInclude(include): { metricsConfig+: { namespaces+: { include: if std.isArray(v=include) then include else [include] } } },
      // List of namespaces to capture metrics for.
      //
      // **Note:** This function appends passed data to existing values
      withIncludeMixin(include): { metricsConfig+: { namespaces+: { include+: if std.isArray(v=include) then include else [include] } } },
    },
    // Additional annotations to add to the configmap.
    withAnnotations(annotations): { metricsConfig+: { annotations: annotations } },
    // Additional annotations to add to the configmap.
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { metricsConfig+: { annotations+: annotations } },
    // (list) Configures the bucket boundaries for all Histogram metrics, changing this configuration requires restart of the kyverno admission controller
    withBucketBoundaries(bucketBoundaries): { metricsConfig+: { bucketBoundaries: if std.isArray(v=bucketBoundaries) then bucketBoundaries else [bucketBoundaries] } },
    // (list) Configures the bucket boundaries for all Histogram metrics, changing this configuration requires restart of the kyverno admission controller
    //
    // **Note:** This function appends passed data to existing values
    withBucketBoundariesMixin(bucketBoundaries): { metricsConfig+: { bucketBoundaries+: if std.isArray(v=bucketBoundaries) then bucketBoundaries else [bucketBoundaries] } },
    // Create the configmap.
    //
    // Default: `true`
    withCreate(create): { metricsConfig+: { create: create } },
    // (map) Configures the exposure of individual metrics, by default all metrics and all labels are exported, changing this configuration requires restart of the kyverno admission controller
    withMetricsExposure(metricsExposure): { metricsConfig+: { metricsExposure: metricsExposure } },
    // (map) Configures the exposure of individual metrics, by default all metrics and all labels are exported, changing this configuration requires restart of the kyverno admission controller
    //
    // **Note:** This function merges passed data with existing values
    withMetricsExposureMixin(metricsExposure): { metricsConfig+: { metricsExposure+: metricsExposure } },
    // (string) Rate at which metrics should reset so as to clean up the memory footprint of kyverno metrics, if you might be expecting high memory footprint of Kyverno's metrics. Default: 0, no refresh of metrics. WARNING: This flag is not working since Kyverno 1.8.0
    withMetricsRefreshInterval(metricsRefreshInterval): { metricsConfig+: { metricsRefreshInterval: metricsRefreshInterval } },
    // (string) The configmap name (required if `create` is `false`).
    withName(name): { metricsConfig+: { name: name } },
    withNamespaces(namespaces): { metricsConfig+: { namespaces: namespaces } },
    // **Note:** This function merges passed data with existing values
    withNamespacesMixin(namespaces): { metricsConfig+: { namespaces+: namespaces } },
  },
  openreports: {
    // Enable OpenReports feature in controllers
    //
    // Default: `false`
    withEnabled(enabled): { openreports+: { enabled: enabled } },
    // Whether to install CRDs from the upstream OpenReports chart. Setting this to true requires enabled to also be true.
    //
    // Default: `false`
    withInstallCrds(installCrds): { openreports+: { installCrds: installCrds } },
  },
  prometheusRule: {
    // Transforms each element using the function f.
    mapSpec(f): { prometheusRule+: { spec: std.map(f, super.spec) } },
    // Additional annotations to add to the PrometheusRule.
    withAdditionalAnnotations(additionalAnnotations): { prometheusRule+: { additionalAnnotations: additionalAnnotations } },
    // Additional annotations to add to the PrometheusRule.
    //
    // **Note:** This function merges passed data with existing values
    withAdditionalAnnotationsMixin(additionalAnnotations): { prometheusRule+: { additionalAnnotations+: additionalAnnotations } },
    // Additional labels to add to the PrometheusRule. Must match the `ruleSelector` configured on your Prometheus instance (e.g. `release: prometheus` for kube-prometheus-stack).
    withAdditionalLabels(additionalLabels): { prometheusRule+: { additionalLabels: additionalLabels } },
    // Additional labels to add to the PrometheusRule. Must match the `ruleSelector` configured on your Prometheus instance (e.g. `release: prometheus` for kube-prometheus-stack).
    //
    // **Note:** This function merges passed data with existing values
    withAdditionalLabelsMixin(additionalLabels): { prometheusRule+: { additionalLabels+: additionalLabels } },
    // Enable PrometheusRule resource creation. Requires prometheus-operator (monitoring.coreos.com/v1 CRD) to be installed — the same prerequisite as serviceMonitor.enabled. The resource is only created when `enabled: true` and `spec` is non-empty.
    //
    // Default: `false`
    withEnabled(enabled): { prometheusRule+: { enabled: enabled } },
    // (string) Namespace to create the PrometheusRule in. If not set, it will be created in the same namespace as the chart.
    withNamespace(namespace): { prometheusRule+: { namespace: namespace } },
    // Alert rule groups. Provide your own rules here; the examples below use Kyverno's histogram metrics and can serve as starting points. Thresholds MUST be tuned to your environment's measured baseline — see https://kyverno.io/docs/guides/monitoring/#alerting for guidance.
    withSpec(spec): { prometheusRule+: { spec: if std.isArray(v=spec) then spec else [spec] } },
    // Alert rule groups. Provide your own rules here; the examples below use Kyverno's histogram metrics and can serve as starting points. Thresholds MUST be tuned to your environment's measured baseline — see https://kyverno.io/docs/guides/monitoring/#alerting for guidance.
    //
    // **Note:** This function appends passed data to existing values
    withSpecMixin(spec): { prometheusRule+: { spec+: if std.isArray(v=spec) then spec else [spec] } },
  },
  rbac: {
    roles: {
      // Aggregate ClusterRoles to Kubernetes default user-facing roles. For more information, see [User-facing roles](https://kubernetes.io/docs/reference/access-authn-authz/rbac/#user-facing-roles)
      aggregate: {
        // Default: `true`
        withAdmin(admin): { rbac+: { roles+: { aggregate+: { admin: admin } } } },
        // Default: `true`
        withView(view): { rbac+: { roles+: { aggregate+: { view: view } } } },
      },
      // Aggregate ClusterRoles to Kubernetes default user-facing roles. For more information, see [User-facing roles](https://kubernetes.io/docs/reference/access-authn-authz/rbac/#user-facing-roles)
      withAggregate(aggregate): { rbac+: { roles+: { aggregate: aggregate } } },
      // Aggregate ClusterRoles to Kubernetes default user-facing roles. For more information, see [User-facing roles](https://kubernetes.io/docs/reference/access-authn-authz/rbac/#user-facing-roles)
      //
      // **Note:** This function merges passed data with existing values
      withAggregateMixin(aggregate): { rbac+: { roles+: { aggregate+: aggregate } } },
    },
    withRoles(roles): { rbac+: { roles: roles } },
    // **Note:** This function merges passed data with existing values
    withRolesMixin(roles): { rbac+: { roles+: roles } },
  },
  reportsController: {
    antiAffinity: {
      // Pod antiAffinities toggle. Enabled by default but can be disabled if you want to schedule pods to the same node.
      //
      // Default: `true`
      withEnabled(enabled): { reportsController+: { antiAffinity+: { enabled: enabled } } },
    },
    caCertificates: {
      // CA certificates to use with Kyverno deployments This value is expected to be one large string of CA certificates
      withData(data): { reportsController+: { caCertificates+: { data: data } } },
      // Volume to be mounted for CA certificates Not used when `.Values.reportsController.caCertificates.data` is defined
      withVolume(volume): { reportsController+: { caCertificates+: { volume: volume } } },
      // Volume to be mounted for CA certificates Not used when `.Values.reportsController.caCertificates.data` is defined
      //
      // **Note:** This function merges passed data with existing values
      withVolumeMixin(volume): { reportsController+: { caCertificates+: { volume+: volume } } },
    },
    image: {
      // Default: `"reg.kyverno.io"`
      withDefaultRegistry(defaultRegistry): { reportsController+: { image+: { defaultRegistry: defaultRegistry } } },
      // Image pull policy
      //
      // Default: `"IfNotPresent"`
      withPullPolicy(pullPolicy): { reportsController+: { image+: { pullPolicy: pullPolicy } } },
      // Image registry
      withRegistry(registry): { reportsController+: { image+: { registry: registry } } },
      // Image repository
      //
      // Default: `"kyverno/reports-controller"`
      withRepository(repository): { reportsController+: { image+: { repository: repository } } },
      // (string) Image tag Defaults to appVersion in Chart.yaml if omitted
      //
      // Default: `"v1.20.0"`
      withTag(tag): { reportsController+: { image+: { tag: tag } } },
    },
    // Transforms each element using the function f.
    mapExtraEnvVars(f): { reportsController+: { extraEnvVars: std.map(f, super.extraEnvVars) } },
    // Transforms each element using the function f.
    mapExtraVolumeMounts(f): { reportsController+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } },
    // Transforms each element using the function f.
    mapExtraVolumes(f): { reportsController+: { extraVolumes: std.map(f, super.extraVolumes) } },
    // Transforms each element using the function f.
    mapImagePullSecrets(f): { reportsController+: { imagePullSecrets: std.map(f, super.imagePullSecrets) } },
    // Transforms each element using the function f.
    mapTolerations(f): { reportsController+: { tolerations: std.map(f, super.tolerations) } },
    // Transforms each element using the function f.
    mapTopologySpreadConstraints(f): { reportsController+: { topologySpreadConstraints: std.map(f, super.topologySpreadConstraints) } },
    metering: {
      // (string) Otel collector endpoint
      withCollector(collector): { reportsController+: { metering+: { collector: collector } } },
      // Otel configuration, can be `prometheus` or `grpc`
      //
      // Default: `"prometheus"`
      withConfig(config): { reportsController+: { metering+: { config: config } } },
      // (string) Otel collector credentials
      withCreds(creds): { reportsController+: { metering+: { creds: creds } } },
      // Disable metrics export
      //
      // Default: `false`
      withDisabled(disabled): { reportsController+: { metering+: { disabled: disabled } } },
      // Prometheus endpoint port
      //
      // Default: `8000`
      withPort(port): { reportsController+: { metering+: { port: port } } },
      // Is TLS required for endpoint
      //
      // Default: `false`
      withSecure(secure): { reportsController+: { metering+: { secure: secure } } },
      // Key algorithm for self-signed TLS certificates. Supported values: RSA, ECDSA, Ed25519
      //
      // Default: `"RSA"`
      withTlsKeyAlgorithm(tlsKeyAlgorithm): { reportsController+: { metering+: { tlsKeyAlgorithm: tlsKeyAlgorithm } } },
    },
    metricsService: {
      // Service annotations.
      withAnnotations(annotations): { reportsController+: { metricsService+: { annotations: annotations } } },
      // Service annotations.
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { reportsController+: { metricsService+: { annotations+: annotations } } },
      // Create service.
      //
      // Default: `true`
      withCreate(create): { reportsController+: { metricsService+: { create: create } } },
      // (string) Service node port. Only used if `type` is `NodePort`.
      withNodePort(nodePort): { reportsController+: { metricsService+: { nodePort: nodePort } } },
      // Service port. Metrics server will be exposed at this port.
      //
      // Default: `8000`
      withPort(port): { reportsController+: { metricsService+: { port: port } } },
      // (string) Service traffic distribution policy. Set to `PreferClose` to route traffic to nearby endpoints, reducing latency and cross-zone costs.
      withTrafficDistribution(trafficDistribution): { reportsController+: { metricsService+: { trafficDistribution: trafficDistribution } } },
      // Service type.
      //
      // Default: `"ClusterIP"`
      withType(type): { reportsController+: { metricsService+: { type: type } } },
    },
    networkPolicy: {
      // Transforms each element using the function f.
      mapIngressFrom(f): { reportsController+: { networkPolicy+: { ingressFrom: std.map(f, super.ingressFrom) } } },
      // When true, use a NetworkPolicy to allow ingress to the webhook This is useful on clusters using Calico and/or native k8s network policies in a default-deny setup.
      //
      // Default: `false`
      withEnabled(enabled): { reportsController+: { networkPolicy+: { enabled: enabled } } },
      // A list of valid from selectors according to https://kubernetes.io/docs/concepts/services-networking/network-policies.
      withIngressFrom(ingressFrom): { reportsController+: { networkPolicy+: { ingressFrom: if std.isArray(v=ingressFrom) then ingressFrom else [ingressFrom] } } },
      // A list of valid from selectors according to https://kubernetes.io/docs/concepts/services-networking/network-policies.
      //
      // **Note:** This function appends passed data to existing values
      withIngressFromMixin(ingressFrom): { reportsController+: { networkPolicy+: { ingressFrom+: if std.isArray(v=ingressFrom) then ingressFrom else [ingressFrom] } } },
    },
    // Pod anti affinity constraints. (default: See [values.yaml](values.yaml))
    podAntiAffinity: {
      // Transforms each element using the function f.
      mapPreferredDuringSchedulingIgnoredDuringExecution(f): { reportsController+: { podAntiAffinity+: { preferredDuringSchedulingIgnoredDuringExecution: std.map(f, super.preferredDuringSchedulingIgnoredDuringExecution) } } },
      // Helpers to construct a single item of `preferredDuringSchedulingIgnoredDuringExecution`.
      preferredDuringSchedulingIgnoredDuringExecution: {
        podAffinityTerm: {
          labelSelector: {
            // Transforms each element using the function f.
            mapMatchExpressions(f): { podAffinityTerm+: { labelSelector+: { matchExpressions: std.map(f, super.matchExpressions) } } },
            // Helpers to construct a single item of `matchExpressions`.
            matchExpressions: {
              // Transforms each element using the function f.
              mapValues(f): { values: std.map(f, super.values) },
              // Default: `"app.kubernetes.io/component"`
              withKey(key): { key: key },
              // Default: `"In"`
              withOperator(operator): { operator: operator },
              withValues(values): { values: if std.isArray(v=values) then values else [values] },
              // **Note:** This function appends passed data to existing values
              withValuesMixin(values): { values+: if std.isArray(v=values) then values else [values] },
            },
            withMatchExpressions(matchExpressions): { podAffinityTerm+: { labelSelector+: { matchExpressions: if std.isArray(v=matchExpressions) then matchExpressions else [matchExpressions] } } },
            // **Note:** This function appends passed data to existing values
            withMatchExpressionsMixin(matchExpressions): { podAffinityTerm+: { labelSelector+: { matchExpressions+: if std.isArray(v=matchExpressions) then matchExpressions else [matchExpressions] } } },
          },
          withLabelSelector(labelSelector): { podAffinityTerm+: { labelSelector: labelSelector } },
          // **Note:** This function merges passed data with existing values
          withLabelSelectorMixin(labelSelector): { podAffinityTerm+: { labelSelector+: labelSelector } },
          // Default: `"kubernetes.io/hostname"`
          withTopologyKey(topologyKey): { podAffinityTerm+: { topologyKey: topologyKey } },
        },
        withPodAffinityTerm(podAffinityTerm): { podAffinityTerm: podAffinityTerm },
        // **Note:** This function merges passed data with existing values
        withPodAffinityTermMixin(podAffinityTerm): { podAffinityTerm+: podAffinityTerm },
        // Default: `1`
        withWeight(weight): { weight: weight },
      },
      withPreferredDuringSchedulingIgnoredDuringExecution(preferredDuringSchedulingIgnoredDuringExecution): { reportsController+: { podAntiAffinity+: { preferredDuringSchedulingIgnoredDuringExecution: if std.isArray(v=preferredDuringSchedulingIgnoredDuringExecution) then preferredDuringSchedulingIgnoredDuringExecution else [preferredDuringSchedulingIgnoredDuringExecution] } } },
      // **Note:** This function appends passed data to existing values
      withPreferredDuringSchedulingIgnoredDuringExecutionMixin(preferredDuringSchedulingIgnoredDuringExecution): { reportsController+: { podAntiAffinity+: { preferredDuringSchedulingIgnoredDuringExecution+: if std.isArray(v=preferredDuringSchedulingIgnoredDuringExecution) then preferredDuringSchedulingIgnoredDuringExecution else [preferredDuringSchedulingIgnoredDuringExecution] } } },
    },
    podDisruptionBudget: {
      // Enable PodDisruptionBudget. Will always be enabled if replicas > 1. This non-declarative behavior should ideally be avoided, but changing it now would be breaking.
      //
      // Default: `false`
      withEnabled(enabled): { reportsController+: { podDisruptionBudget+: { enabled: enabled } } },
      // Configures the maximum unavailable pods for disruptions. Cannot be used if `minAvailable` is set.
      withMaxUnavailable(maxUnavailable): { reportsController+: { podDisruptionBudget+: { maxUnavailable: maxUnavailable } } },
      // Configures the minimum available pods for disruptions. Cannot be used if `maxUnavailable` is set.
      //
      // Default: `1`
      withMinAvailable(minAvailable): { reportsController+: { podDisruptionBudget+: { minAvailable: minAvailable } } },
      // Unhealthy pod eviction policy to be used. Possible values are `IfHealthyBudget` or `AlwaysAllow`.
      withUnhealthyPodEvictionPolicy(unhealthyPodEvictionPolicy): { reportsController+: { podDisruptionBudget+: { unhealthyPodEvictionPolicy: unhealthyPodEvictionPolicy } } },
    },
    // Priority level configuration. The block is directly forwarded into the priorityLevelConfiguration, so you can use whatever specification you want. ref: https://kubernetes.io/docs/concepts/cluster-administration/flow-control/#prioritylevelconfiguration (default: See [values.yaml](values.yaml))
    priorityLevelConfigurationSpec: {
      limited: {
        limitResponse: {
          queuing: {
            // Default: `50`
            withQueueLengthLimit(queueLengthLimit): { reportsController+: { priorityLevelConfigurationSpec+: { limited+: { limitResponse+: { queuing+: { queueLengthLimit: queueLengthLimit } } } } } },
          },
          withQueuing(queuing): { reportsController+: { priorityLevelConfigurationSpec+: { limited+: { limitResponse+: { queuing: queuing } } } } },
          // **Note:** This function merges passed data with existing values
          withQueuingMixin(queuing): { reportsController+: { priorityLevelConfigurationSpec+: { limited+: { limitResponse+: { queuing+: queuing } } } } },
          // Default: `"Queue"`
          withType(type): { reportsController+: { priorityLevelConfigurationSpec+: { limited+: { limitResponse+: { type: type } } } } },
        },
        withLimitResponse(limitResponse): { reportsController+: { priorityLevelConfigurationSpec+: { limited+: { limitResponse: limitResponse } } } },
        // **Note:** This function merges passed data with existing values
        withLimitResponseMixin(limitResponse): { reportsController+: { priorityLevelConfigurationSpec+: { limited+: { limitResponse+: limitResponse } } } },
        // Default: `10`
        withNominalConcurrencyShares(nominalConcurrencyShares): { reportsController+: { priorityLevelConfigurationSpec+: { limited+: { nominalConcurrencyShares: nominalConcurrencyShares } } } },
      },
      withLimited(limited): { reportsController+: { priorityLevelConfigurationSpec+: { limited: limited } } },
      // **Note:** This function merges passed data with existing values
      withLimitedMixin(limited): { reportsController+: { priorityLevelConfigurationSpec+: { limited+: limited } } },
      // Default: `"Limited"`
      withType(type): { reportsController+: { priorityLevelConfigurationSpec+: { type: type } } },
    },
    profiling: {
      // Enable profiling
      //
      // Default: `false`
      withEnabled(enabled): { reportsController+: { profiling+: { enabled: enabled } } },
      // Service node port. Only used if `type` is `NodePort`.
      withNodePort(nodePort): { reportsController+: { profiling+: { nodePort: nodePort } } },
      // Profiling endpoint port
      //
      // Default: `6060`
      withPort(port): { reportsController+: { profiling+: { port: port } } },
      // Service type.
      //
      // Default: `"ClusterIP"`
      withServiceType(serviceType): { reportsController+: { profiling+: { serviceType: serviceType } } },
    },
    rbac: {
      clusterRole: {
        // Transforms each element using the function f.
        mapExtraResources(f): { reportsController+: { rbac+: { clusterRole+: { extraResources: std.map(f, super.extraResources) } } } },
        // Extra resource permissions to add in the cluster role (granted get/list/watch). Required for background-scan/PolicyReport coverage of custom workload CRDs (e.g. Argo Rollout, JobSet) referenced by a CEL policy's `spec.autogen.podControllers.controllers` - Kyverno cannot self-grant RBAC for arbitrary CRDs, so list/watch access for each such CRD must be added here.
        withExtraResources(extraResources): { reportsController+: { rbac+: { clusterRole+: { extraResources: if std.isArray(v=extraResources) then extraResources else [extraResources] } } } },
        // Extra resource permissions to add in the cluster role (granted get/list/watch). Required for background-scan/PolicyReport coverage of custom workload CRDs (e.g. Argo Rollout, JobSet) referenced by a CEL policy's `spec.autogen.podControllers.controllers` - Kyverno cannot self-grant RBAC for arbitrary CRDs, so list/watch access for each such CRD must be added here.
        //
        // **Note:** This function appends passed data to existing values
        withExtraResourcesMixin(extraResources): { reportsController+: { rbac+: { clusterRole+: { extraResources+: if std.isArray(v=extraResources) then extraResources else [extraResources] } } } },
      },
      coreClusterRole: {
        // Transforms each element using the function f.
        mapExtraResources(f): { reportsController+: { rbac+: { coreClusterRole+: { extraResources: std.map(f, super.extraResources) } } } },
        // Extra resource permissions to add in the core cluster role. This was introduced to avoid breaking change in the chart but should ideally be moved in `clusterRole.extraResources`. (default: See [values.yaml](values.yaml))
        withExtraResources(extraResources): { reportsController+: { rbac+: { coreClusterRole+: { extraResources: if std.isArray(v=extraResources) then extraResources else [extraResources] } } } },
        // Extra resource permissions to add in the core cluster role. This was introduced to avoid breaking change in the chart but should ideally be moved in `clusterRole.extraResources`. (default: See [values.yaml](values.yaml))
        //
        // **Note:** This function appends passed data to existing values
        withExtraResourcesMixin(extraResources): { reportsController+: { rbac+: { coreClusterRole+: { extraResources+: if std.isArray(v=extraResources) then extraResources else [extraResources] } } } },
      },
      serviceAccount: {
        // Projected service account token configuration (only used when automountServiceAccountToken is false)
        projectedServiceAccountToken: {
          // Audience for the projected service account token. If not set, the token will have no audience restriction.
          //
          // Default: `""`
          withAudience(audience): { reportsController+: { rbac+: { serviceAccount+: { projectedServiceAccountToken+: { audience: audience } } } } },
          // Token expiration time in seconds. The kubelet will request a new token before the token expires.
          //
          // Default: `3600`
          withExpirationSeconds(expirationSeconds): { reportsController+: { rbac+: { serviceAccount+: { projectedServiceAccountToken+: { expirationSeconds: expirationSeconds } } } } },
        },
        // Annotations for the ServiceAccount
        withAnnotations(annotations): { reportsController+: { rbac+: { serviceAccount+: { annotations: annotations } } } },
        // Annotations for the ServiceAccount
        //
        // **Note:** This function merges passed data with existing values
        withAnnotationsMixin(annotations): { reportsController+: { rbac+: { serviceAccount+: { annotations+: annotations } } } },
        // Toggle automounting of the ServiceAccount. When set to false, a projected service account token is used instead which provides time-limited and audience-bound tokens for improved security.
        //
        // Default: `true`
        withAutomountServiceAccountToken(automountServiceAccountToken): { reportsController+: { rbac+: { serviceAccount+: { automountServiceAccountToken: automountServiceAccountToken } } } },
        // Service account name
        withName(name): { reportsController+: { rbac+: { serviceAccount+: { name: name } } } },
        // Projected service account token configuration (only used when automountServiceAccountToken is false)
        withProjectedServiceAccountToken(projectedServiceAccountToken): { reportsController+: { rbac+: { serviceAccount+: { projectedServiceAccountToken: projectedServiceAccountToken } } } },
        // Projected service account token configuration (only used when automountServiceAccountToken is false)
        //
        // **Note:** This function merges passed data with existing values
        withProjectedServiceAccountTokenMixin(projectedServiceAccountToken): { reportsController+: { rbac+: { serviceAccount+: { projectedServiceAccountToken+: projectedServiceAccountToken } } } },
      },
      withClusterRole(clusterRole): { reportsController+: { rbac+: { clusterRole: clusterRole } } },
      // **Note:** This function merges passed data with existing values
      withClusterRoleMixin(clusterRole): { reportsController+: { rbac+: { clusterRole+: clusterRole } } },
      withCoreClusterRole(coreClusterRole): { reportsController+: { rbac+: { coreClusterRole: coreClusterRole } } },
      // **Note:** This function merges passed data with existing values
      withCoreClusterRoleMixin(coreClusterRole): { reportsController+: { rbac+: { coreClusterRole+: coreClusterRole } } },
      // Create RBAC resources
      //
      // Default: `true`
      withCreate(create): { reportsController+: { rbac+: { create: create } } },
      // Create rolebinding to view role
      //
      // Default: `true`
      withCreateViewRoleBinding(createViewRoleBinding): { reportsController+: { rbac+: { createViewRoleBinding: createViewRoleBinding } } },
      withServiceAccount(serviceAccount): { reportsController+: { rbac+: { serviceAccount: serviceAccount } } },
      // **Note:** This function merges passed data with existing values
      withServiceAccountMixin(serviceAccount): { reportsController+: { rbac+: { serviceAccount+: serviceAccount } } },
      // The view role to use in the rolebinding
      //
      // Default: `"view"`
      withViewRoleName(viewRoleName): { reportsController+: { rbac+: { viewRoleName: viewRoleName } } },
    },
    resources: {
      // Pod resource limits
      limits: {
        // Default: `"128Mi"`
        withMemory(memory): { reportsController+: { resources+: { limits+: { memory: memory } } } },
      },
      // Pod resource requests
      requests: {
        // Default: `"100m"`
        withCpu(cpu): { reportsController+: { resources+: { requests+: { cpu: cpu } } } },
        // Default: `"64Mi"`
        withMemory(memory): { reportsController+: { resources+: { requests+: { memory: memory } } } },
      },
      // Pod resource limits
      withLimits(limits): { reportsController+: { resources+: { limits: limits } } },
      // Pod resource limits
      //
      // **Note:** This function merges passed data with existing values
      withLimitsMixin(limits): { reportsController+: { resources+: { limits+: limits } } },
      // Pod resource requests
      withRequests(requests): { reportsController+: { resources+: { requests: requests } } },
      // Pod resource requests
      //
      // **Note:** This function merges passed data with existing values
      withRequestsMixin(requests): { reportsController+: { resources+: { requests+: requests } } },
    },
    // Security context for the containers
    securityContext: {
      capabilities: {
        // Transforms each element using the function f.
        mapDrop(f): { reportsController+: { securityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } },
        withDrop(drop): { reportsController+: { securityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } },
        // **Note:** This function appends passed data to existing values
        withDropMixin(drop): { reportsController+: { securityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } },
      },
      seccompProfile: {
        // Default: `"RuntimeDefault"`
        withType(type): { reportsController+: { securityContext+: { seccompProfile+: { type: type } } } },
      },
      // Default: `false`
      withAllowPrivilegeEscalation(allowPrivilegeEscalation): { reportsController+: { securityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } },
      withCapabilities(capabilities): { reportsController+: { securityContext+: { capabilities: capabilities } } },
      // **Note:** This function merges passed data with existing values
      withCapabilitiesMixin(capabilities): { reportsController+: { securityContext+: { capabilities+: capabilities } } },
      // Default: `false`
      withPrivileged(privileged): { reportsController+: { securityContext+: { privileged: privileged } } },
      // Default: `true`
      withReadOnlyRootFilesystem(readOnlyRootFilesystem): { reportsController+: { securityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } },
      // Default: `65534`
      withRunAsGroup(runAsGroup): { reportsController+: { securityContext+: { runAsGroup: runAsGroup } } },
      // Default: `true`
      withRunAsNonRoot(runAsNonRoot): { reportsController+: { securityContext+: { runAsNonRoot: runAsNonRoot } } },
      // Default: `65534`
      withRunAsUser(runAsUser): { reportsController+: { securityContext+: { runAsUser: runAsUser } } },
      withSeccompProfile(seccompProfile): { reportsController+: { securityContext+: { seccompProfile: seccompProfile } } },
      // **Note:** This function merges passed data with existing values
      withSeccompProfileMixin(seccompProfile): { reportsController+: { securityContext+: { seccompProfile+: seccompProfile } } },
    },
    // reportsController server port in case you are using hostNetwork: true, you might want to change the port the reportsController is listening to
    server: {
      // Default: `9443`
      withPort(port): { reportsController+: { server+: { port: port } } },
    },
    serviceMonitor: {
      // Transforms each element using the function f.
      mapMetricRelabelings(f): { reportsController+: { serviceMonitor+: { metricRelabelings: std.map(f, super.metricRelabelings) } } },
      // Transforms each element using the function f.
      mapRelabelings(f): { reportsController+: { serviceMonitor+: { relabelings: std.map(f, super.relabelings) } } },
      // Additional annotations
      withAdditionalAnnotations(additionalAnnotations): { reportsController+: { serviceMonitor+: { additionalAnnotations: additionalAnnotations } } },
      // Additional annotations
      //
      // **Note:** This function merges passed data with existing values
      withAdditionalAnnotationsMixin(additionalAnnotations): { reportsController+: { serviceMonitor+: { additionalAnnotations+: additionalAnnotations } } },
      // Additional labels
      withAdditionalLabels(additionalLabels): { reportsController+: { serviceMonitor+: { additionalLabels: additionalLabels } } },
      // Additional labels
      //
      // **Note:** This function merges passed data with existing values
      withAdditionalLabelsMixin(additionalLabels): { reportsController+: { serviceMonitor+: { additionalLabels+: additionalLabels } } },
      // Create a `ServiceMonitor` to collect Prometheus metrics.
      //
      // Default: `false`
      withEnabled(enabled): { reportsController+: { serviceMonitor+: { enabled: enabled } } },
      // Interval to scrape metrics
      //
      // Default: `"30s"`
      withInterval(interval): { reportsController+: { serviceMonitor+: { interval: interval } } },
      // MetricRelabelConfigs to apply to samples before ingestion.
      withMetricRelabelings(metricRelabelings): { reportsController+: { serviceMonitor+: { metricRelabelings: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } },
      // MetricRelabelConfigs to apply to samples before ingestion.
      //
      // **Note:** This function appends passed data to existing values
      withMetricRelabelingsMixin(metricRelabelings): { reportsController+: { serviceMonitor+: { metricRelabelings+: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } },
      // (string) Override namespace
      withNamespace(namespace): { reportsController+: { serviceMonitor+: { namespace: namespace } } },
      // RelabelConfigs to apply to samples before scraping
      withRelabelings(relabelings): { reportsController+: { serviceMonitor+: { relabelings: if std.isArray(v=relabelings) then relabelings else [relabelings] } } },
      // RelabelConfigs to apply to samples before scraping
      //
      // **Note:** This function appends passed data to existing values
      withRelabelingsMixin(relabelings): { reportsController+: { serviceMonitor+: { relabelings+: if std.isArray(v=relabelings) then relabelings else [relabelings] } } },
      // Timeout if metrics can't be retrieved in given time interval
      //
      // Default: `"25s"`
      withScrapeTimeout(scrapeTimeout): { reportsController+: { serviceMonitor+: { scrapeTimeout: scrapeTimeout } } },
      // Is TLS required for endpoint
      //
      // Default: `false`
      withSecure(secure): { reportsController+: { serviceMonitor+: { secure: secure } } },
      // TLS Configuration for endpoint
      withTlsConfig(tlsConfig): { reportsController+: { serviceMonitor+: { tlsConfig: tlsConfig } } },
      // TLS Configuration for endpoint
      //
      // **Note:** This function merges passed data with existing values
      withTlsConfigMixin(tlsConfig): { reportsController+: { serviceMonitor+: { tlsConfig+: tlsConfig } } },
    },
    // Volume to be mounted in pods for TUF/cosign work.
    sigstoreVolume: {
      withEmptyDir(emptyDir): { reportsController+: { sigstoreVolume+: { emptyDir: emptyDir } } },
      // **Note:** This function merges passed data with existing values
      withEmptyDirMixin(emptyDir): { reportsController+: { sigstoreVolume+: { emptyDir+: emptyDir } } },
    },
    tracing: {
      // (string) Traces receiver address
      withAddress(address): { reportsController+: { tracing+: { address: address } } },
      // (string) Traces receiver credentials
      withCreds(creds): { reportsController+: { tracing+: { creds: creds } } },
      // Enable tracing
      //
      // Default: `false`
      withEnabled(enabled): { reportsController+: { tracing+: { enabled: enabled } } },
      // (string) Traces receiver port
      withPort(port): { reportsController+: { tracing+: { port: port } } },
    },
    // Deployment update strategy. Ref: https://kubernetes.io/docs/concepts/workloads/controllers/deployment/#strategy (default: See [values.yaml](values.yaml))
    updateStrategy: {
      rollingUpdate: {
        // Default: `1`
        withMaxSurge(maxSurge): { reportsController+: { updateStrategy+: { rollingUpdate+: { maxSurge: maxSurge } } } },
        // Default: `"40%"`
        withMaxUnavailable(maxUnavailable): { reportsController+: { updateStrategy+: { rollingUpdate+: { maxUnavailable: maxUnavailable } } } },
      },
      withRollingUpdate(rollingUpdate): { reportsController+: { updateStrategy+: { rollingUpdate: rollingUpdate } } },
      // **Note:** This function merges passed data with existing values
      withRollingUpdateMixin(rollingUpdate): { reportsController+: { updateStrategy+: { rollingUpdate+: rollingUpdate } } },
      // Default: `"RollingUpdate"`
      withType(type): { reportsController+: { updateStrategy+: { type: type } } },
    },
    // Deployment annotations.
    withAnnotations(annotations): { reportsController+: { annotations: annotations } },
    // Deployment annotations.
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { reportsController+: { annotations+: annotations } },
    withAntiAffinity(antiAffinity): { reportsController+: { antiAffinity: antiAffinity } },
    // **Note:** This function merges passed data with existing values
    withAntiAffinityMixin(antiAffinity): { reportsController+: { antiAffinity+: antiAffinity } },
    // Change `apiPriorityAndFairness` to `true` if you want to insulate the API calls made by Kyverno reports controller activities. This will help ensure Kyverno reports stability in busy clusters. Ref: https://kubernetes.io/docs/concepts/cluster-administration/flow-control/
    //
    // Default: `false`
    withApiPriorityAndFairness(apiPriorityAndFairness): { reportsController+: { apiPriorityAndFairness: apiPriorityAndFairness } },
    withCaCertificates(caCertificates): { reportsController+: { caCertificates: caCertificates } },
    // **Note:** This function merges passed data with existing values
    withCaCertificatesMixin(caCertificates): { reportsController+: { caCertificates+: caCertificates } },
    // `dnsConfig` allows to specify DNS configuration for the pod. For further reference: https://kubernetes.io/docs/concepts/services-networking/dns-pod-service/#pod-dns-config.
    withDnsConfig(dnsConfig): { reportsController+: { dnsConfig: dnsConfig } },
    // `dnsConfig` allows to specify DNS configuration for the pod. For further reference: https://kubernetes.io/docs/concepts/services-networking/dns-pod-service/#pod-dns-config.
    //
    // **Note:** This function merges passed data with existing values
    withDnsConfigMixin(dnsConfig): { reportsController+: { dnsConfig+: dnsConfig } },
    // `dnsPolicy` determines the manner in which DNS resolution happens in the cluster. In case of `hostNetwork: true`, usually, the `dnsPolicy` is suitable to be `ClusterFirstWithHostNet`. For further reference: https://kubernetes.io/docs/concepts/services-networking/dns-pod-service/#pod-s-dns-policy.
    //
    // Default: `"ClusterFirst"`
    withDnsPolicy(dnsPolicy): { reportsController+: { dnsPolicy: dnsPolicy } },
    // Enable reports controller.
    //
    // Default: `true`
    withEnabled(enabled): { reportsController+: { enabled: enabled } },
    // Extra arguments passed to the container on the command line
    withExtraArgs(extraArgs): { reportsController+: { extraArgs: extraArgs } },
    // Extra arguments passed to the container on the command line
    //
    // **Note:** This function merges passed data with existing values
    withExtraArgsMixin(extraArgs): { reportsController+: { extraArgs+: extraArgs } },
    // Additional container environment variables.
    withExtraEnvVars(extraEnvVars): { reportsController+: { extraEnvVars: if std.isArray(v=extraEnvVars) then extraEnvVars else [extraEnvVars] } },
    // Additional container environment variables.
    //
    // **Note:** This function appends passed data to existing values
    withExtraEnvVarsMixin(extraEnvVars): { reportsController+: { extraEnvVars+: if std.isArray(v=extraEnvVars) then extraEnvVars else [extraEnvVars] } },
    // Additional volumeMounts to be mounted to the main container
    withExtraVolumeMounts(extraVolumeMounts): { reportsController+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // Additional volumeMounts to be mounted to the main container
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumeMountsMixin(extraVolumeMounts): { reportsController+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // Additional volumes to be mounted in the pod
    withExtraVolumes(extraVolumes): { reportsController+: { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // Additional volumes to be mounted in the pod
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumesMixin(extraVolumes): { reportsController+: { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // Overrides features defined at the root level
    withFeaturesOverride(featuresOverride): { reportsController+: { featuresOverride: featuresOverride } },
    // Overrides features defined at the root level
    //
    // **Note:** This function merges passed data with existing values
    withFeaturesOverrideMixin(featuresOverride): { reportsController+: { featuresOverride+: featuresOverride } },
    // Change `hostNetwork` to `true` when you want the pod to share its host's network namespace. Useful for situations like when you end up dealing with a custom CNI over Amazon EKS. Update the `dnsPolicy` accordingly as well to suit the host network mode.
    //
    // Default: `false`
    withHostNetwork(hostNetwork): { reportsController+: { hostNetwork: hostNetwork } },
    withImage(image): { reportsController+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { reportsController+: { image+: image } },
    // Image pull secrets
    withImagePullSecrets(imagePullSecrets): { reportsController+: { imagePullSecrets: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // Image pull secrets
    //
    // **Note:** This function appends passed data to existing values
    withImagePullSecretsMixin(imagePullSecrets): { reportsController+: { imagePullSecrets+: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // Deployment labels.
    withLabels(labels): { reportsController+: { labels: labels } },
    // Deployment labels.
    //
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { reportsController+: { labels+: labels } },
    // Container lifecycle hooks (e.g. a preStop sleep for graceful shutdown). The sleep action requires Kubernetes 1.30+.
    withLifecycle(lifecycle): { reportsController+: { lifecycle: lifecycle } },
    // Container lifecycle hooks (e.g. a preStop sleep for graceful shutdown). The sleep action requires Kubernetes 1.30+.
    //
    // **Note:** This function merges passed data with existing values
    withLifecycleMixin(lifecycle): { reportsController+: { lifecycle+: lifecycle } },
    withMetering(metering): { reportsController+: { metering: metering } },
    // **Note:** This function merges passed data with existing values
    withMeteringMixin(metering): { reportsController+: { metering+: metering } },
    withMetricsService(metricsService): { reportsController+: { metricsService: metricsService } },
    // **Note:** This function merges passed data with existing values
    withMetricsServiceMixin(metricsService): { reportsController+: { metricsService+: metricsService } },
    withNetworkPolicy(networkPolicy): { reportsController+: { networkPolicy: networkPolicy } },
    // **Note:** This function merges passed data with existing values
    withNetworkPolicyMixin(networkPolicy): { reportsController+: { networkPolicy+: networkPolicy } },
    // Node affinity constraints.
    withNodeAffinity(nodeAffinity): { reportsController+: { nodeAffinity: nodeAffinity } },
    // Node affinity constraints.
    //
    // **Note:** This function merges passed data with existing values
    withNodeAffinityMixin(nodeAffinity): { reportsController+: { nodeAffinity+: nodeAffinity } },
    // Node labels for pod assignment. Overrides `global.nodeSelector` when non-empty. When empty, the default is `kubernetes.io/os: linux`.
    withNodeSelector(nodeSelector): { reportsController+: { nodeSelector: nodeSelector } },
    // Node labels for pod assignment. Overrides `global.nodeSelector` when non-empty. When empty, the default is `kubernetes.io/os: linux`.
    //
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { reportsController+: { nodeSelector+: nodeSelector } },
    // Pod affinity constraints.
    withPodAffinity(podAffinity): { reportsController+: { podAffinity: podAffinity } },
    // Pod affinity constraints.
    //
    // **Note:** This function merges passed data with existing values
    withPodAffinityMixin(podAffinity): { reportsController+: { podAffinity+: podAffinity } },
    // Additional annotations to add to each pod
    withPodAnnotations(podAnnotations): { reportsController+: { podAnnotations: podAnnotations } },
    // Additional annotations to add to each pod
    //
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { reportsController+: { podAnnotations+: podAnnotations } },
    // Pod anti affinity constraints. (default: See [values.yaml](values.yaml))
    withPodAntiAffinity(podAntiAffinity): { reportsController+: { podAntiAffinity: podAntiAffinity } },
    // Pod anti affinity constraints. (default: See [values.yaml](values.yaml))
    //
    // **Note:** This function merges passed data with existing values
    withPodAntiAffinityMixin(podAntiAffinity): { reportsController+: { podAntiAffinity+: podAntiAffinity } },
    withPodDisruptionBudget(podDisruptionBudget): { reportsController+: { podDisruptionBudget: podDisruptionBudget } },
    // **Note:** This function merges passed data with existing values
    withPodDisruptionBudgetMixin(podDisruptionBudget): { reportsController+: { podDisruptionBudget+: podDisruptionBudget } },
    // Additional labels to add to each pod
    withPodLabels(podLabels): { reportsController+: { podLabels: podLabels } },
    // Additional labels to add to each pod
    //
    // **Note:** This function merges passed data with existing values
    withPodLabelsMixin(podLabels): { reportsController+: { podLabels+: podLabels } },
    // Security context for the pod
    withPodSecurityContext(podSecurityContext): { reportsController+: { podSecurityContext: podSecurityContext } },
    // Security context for the pod
    //
    // **Note:** This function merges passed data with existing values
    withPodSecurityContextMixin(podSecurityContext): { reportsController+: { podSecurityContext+: podSecurityContext } },
    // Optional priority class
    //
    // Default: `""`
    withPriorityClassName(priorityClassName): { reportsController+: { priorityClassName: priorityClassName } },
    // Priority level configuration. The block is directly forwarded into the priorityLevelConfiguration, so you can use whatever specification you want. ref: https://kubernetes.io/docs/concepts/cluster-administration/flow-control/#prioritylevelconfiguration (default: See [values.yaml](values.yaml))
    withPriorityLevelConfigurationSpec(priorityLevelConfigurationSpec): { reportsController+: { priorityLevelConfigurationSpec: priorityLevelConfigurationSpec } },
    // Priority level configuration. The block is directly forwarded into the priorityLevelConfiguration, so you can use whatever specification you want. ref: https://kubernetes.io/docs/concepts/cluster-administration/flow-control/#prioritylevelconfiguration (default: See [values.yaml](values.yaml))
    //
    // **Note:** This function merges passed data with existing values
    withPriorityLevelConfigurationSpecMixin(priorityLevelConfigurationSpec): { reportsController+: { priorityLevelConfigurationSpec+: priorityLevelConfigurationSpec } },
    withProfiling(profiling): { reportsController+: { profiling: profiling } },
    // **Note:** This function merges passed data with existing values
    withProfilingMixin(profiling): { reportsController+: { profiling+: profiling } },
    withRbac(rbac): { reportsController+: { rbac: rbac } },
    // **Note:** This function merges passed data with existing values
    withRbacMixin(rbac): { reportsController+: { rbac+: rbac } },
    // (int) Desired number of pods
    withReplicas(replicas): { reportsController+: { replicas: replicas } },
    withResources(resources): { reportsController+: { resources: resources } },
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { reportsController+: { resources+: resources } },
    // Resync period for informers
    //
    // Default: `"15m"`
    withResyncPeriod(resyncPeriod): { reportsController+: { resyncPeriod: resyncPeriod } },
    // The number of revisions to keep
    //
    // Default: `10`
    withRevisionHistoryLimit(revisionHistoryLimit): { reportsController+: { revisionHistoryLimit: revisionHistoryLimit } },
    // Enable sanity check for reports CRDs
    //
    // Default: `true`
    withSanityChecks(sanityChecks): { reportsController+: { sanityChecks: sanityChecks } },
    // Security context for the containers
    withSecurityContext(securityContext): { reportsController+: { securityContext: securityContext } },
    // Security context for the containers
    //
    // **Note:** This function merges passed data with existing values
    withSecurityContextMixin(securityContext): { reportsController+: { securityContext+: securityContext } },
    // reportsController server port in case you are using hostNetwork: true, you might want to change the port the reportsController is listening to
    withServer(server): { reportsController+: { server: server } },
    // reportsController server port in case you are using hostNetwork: true, you might want to change the port the reportsController is listening to
    //
    // **Note:** This function merges passed data with existing values
    withServerMixin(server): { reportsController+: { server+: server } },
    withServiceMonitor(serviceMonitor): { reportsController+: { serviceMonitor: serviceMonitor } },
    // **Note:** This function merges passed data with existing values
    withServiceMonitorMixin(serviceMonitor): { reportsController+: { serviceMonitor+: serviceMonitor } },
    // Volume to be mounted in pods for TUF/cosign work.
    withSigstoreVolume(sigstoreVolume): { reportsController+: { sigstoreVolume: sigstoreVolume } },
    // Volume to be mounted in pods for TUF/cosign work.
    //
    // **Note:** This function merges passed data with existing values
    withSigstoreVolumeMixin(sigstoreVolume): { reportsController+: { sigstoreVolume+: sigstoreVolume } },
    // List of node taints to tolerate
    withTolerations(tolerations): { reportsController+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // List of node taints to tolerate
    //
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { reportsController+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // Topology spread constraints.
    withTopologySpreadConstraints(topologySpreadConstraints): { reportsController+: { topologySpreadConstraints: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    // Topology spread constraints.
    //
    // **Note:** This function appends passed data to existing values
    withTopologySpreadConstraintsMixin(topologySpreadConstraints): { reportsController+: { topologySpreadConstraints+: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    withTracing(tracing): { reportsController+: { tracing: tracing } },
    // **Note:** This function merges passed data with existing values
    withTracingMixin(tracing): { reportsController+: { tracing+: tracing } },
    // A writable volume to use for the TUF root initialization.
    //
    // Default: `"/.sigstore"`
    withTufRootMountPath(tufRootMountPath): { reportsController+: { tufRootMountPath: tufRootMountPath } },
    // Deployment update strategy. Ref: https://kubernetes.io/docs/concepts/workloads/controllers/deployment/#strategy (default: See [values.yaml](values.yaml))
    withUpdateStrategy(updateStrategy): { reportsController+: { updateStrategy: updateStrategy } },
    // Deployment update strategy. Ref: https://kubernetes.io/docs/concepts/workloads/controllers/deployment/#strategy (default: See [values.yaml](values.yaml))
    //
    // **Note:** This function merges passed data with existing values
    withUpdateStrategyMixin(updateStrategy): { reportsController+: { updateStrategy+: updateStrategy } },
  },
  reportsServer: {
    // Enable reports-server deployment alongside Kyverno
    //
    // Default: `false`
    withEnabled(enabled): { reportsServer+: { enabled: enabled } },
    // Timeout for waiting for reports-server readiness (as duration string, e.g. 300s, 5m)
    //
    // Default: `"300s"`
    withReadinessTimeout(readinessTimeout): { reportsServer+: { readinessTimeout: readinessTimeout } },
    // Wait for reports-server to be ready before starting Kyverno components
    //
    // Default: `true`
    withWaitForReady(waitForReady): { reportsServer+: { waitForReady: waitForReady } },
  },
  // Values of the `reports-server` subchart.
  reportsServer2: {
    apiServicesManagement: {
      image: {
        // (string) Image pull policy Defaults to image.pullPolicy if omitted
        withPullPolicy(pullPolicy): { 'reports-server'+: { apiServicesManagement+: { image+: { pullPolicy: pullPolicy } } } },
        // (string) Image registry
        //
        // Default: `"registry.k8s.io"`
        withRegistry(registry): { 'reports-server'+: { apiServicesManagement+: { image+: { registry: registry } } } },
        // Image repository
        //
        // Default: `"kubectl"`
        withRepository(repository): { 'reports-server'+: { apiServicesManagement+: { image+: { repository: repository } } } },
        // Image tag
        //
        // Default: `"v1.34.1"`
        withTag(tag): { 'reports-server'+: { apiServicesManagement+: { image+: { tag: tag } } } },
      },
      // Install api services in manifest
      installApiServices: {
        // Store reports in reports-server
        //
        // Default: `true`
        withEnabled(enabled): { 'reports-server'+: { apiServicesManagement+: { installApiServices+: { enabled: enabled } } } },
        // Store ephemeral reports in reports-server
        //
        // Default: `true`
        withInstallEphemeralReportsService(installEphemeralReportsService): { 'reports-server'+: { apiServicesManagement+: { installApiServices+: { installEphemeralReportsService: installEphemeralReportsService } } } },
        // Store open reports in reports-server
        //
        // Default: `true`
        withInstallOpenreportsService(installOpenreportsService): { 'reports-server'+: { apiServicesManagement+: { installApiServices+: { installOpenreportsService: installOpenreportsService } } } },
      },
      // Transforms each element using the function f.
      mapImagePullSecrets(f): { 'reports-server'+: { apiServicesManagement+: { imagePullSecrets: std.map(f, super.imagePullSecrets) } } },
      // Transforms each element using the function f.
      mapTolerations(f): { 'reports-server'+: { apiServicesManagement+: { tolerations: std.map(f, super.tolerations) } } },
      // Security context for the hook containers
      securityContext: {
        capabilities: {
          // Transforms each element using the function f.
          mapDrop(f): { 'reports-server'+: { apiServicesManagement+: { securityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } } },
          withDrop(drop): { 'reports-server'+: { apiServicesManagement+: { securityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } } },
          // **Note:** This function appends passed data to existing values
          withDropMixin(drop): { 'reports-server'+: { apiServicesManagement+: { securityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } } },
        },
        seccompProfile: {
          // Default: `"RuntimeDefault"`
          withType(type): { 'reports-server'+: { apiServicesManagement+: { securityContext+: { seccompProfile+: { type: type } } } } },
        },
        // Default: `false`
        withAllowPrivilegeEscalation(allowPrivilegeEscalation): { 'reports-server'+: { apiServicesManagement+: { securityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } } },
        withCapabilities(capabilities): { 'reports-server'+: { apiServicesManagement+: { securityContext+: { capabilities: capabilities } } } },
        // **Note:** This function merges passed data with existing values
        withCapabilitiesMixin(capabilities): { 'reports-server'+: { apiServicesManagement+: { securityContext+: { capabilities+: capabilities } } } },
        // Default: `false`
        withPrivileged(privileged): { 'reports-server'+: { apiServicesManagement+: { securityContext+: { privileged: privileged } } } },
        // Default: `true`
        withReadOnlyRootFilesystem(readOnlyRootFilesystem): { 'reports-server'+: { apiServicesManagement+: { securityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } } },
        // Default: `65534`
        withRunAsGroup(runAsGroup): { 'reports-server'+: { apiServicesManagement+: { securityContext+: { runAsGroup: runAsGroup } } } },
        // Default: `true`
        withRunAsNonRoot(runAsNonRoot): { 'reports-server'+: { apiServicesManagement+: { securityContext+: { runAsNonRoot: runAsNonRoot } } } },
        // Default: `65534`
        withRunAsUser(runAsUser): { 'reports-server'+: { apiServicesManagement+: { securityContext+: { runAsUser: runAsUser } } } },
        withSeccompProfile(seccompProfile): { 'reports-server'+: { apiServicesManagement+: { securityContext+: { seccompProfile: seccompProfile } } } },
        // **Note:** This function merges passed data with existing values
        withSeccompProfileMixin(seccompProfile): { 'reports-server'+: { apiServicesManagement+: { securityContext+: { seccompProfile+: seccompProfile } } } },
      },
      // Create a helm hooks to delete api services on uninstall
      //
      // Default: `true`
      withEnabled(enabled): { 'reports-server'+: { apiServicesManagement+: { enabled: enabled } } },
      withImage(image): { 'reports-server'+: { apiServicesManagement+: { image: image } } },
      // **Note:** This function merges passed data with existing values
      withImageMixin(image): { 'reports-server'+: { apiServicesManagement+: { image+: image } } },
      // Image pull secrets
      withImagePullSecrets(imagePullSecrets): { 'reports-server'+: { apiServicesManagement+: { imagePullSecrets: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } } },
      // Image pull secrets
      //
      // **Note:** This function appends passed data to existing values
      withImagePullSecretsMixin(imagePullSecrets): { 'reports-server'+: { apiServicesManagement+: { imagePullSecrets+: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } } },
      // Install api services in manifest
      withInstallApiServices(installApiServices): { 'reports-server'+: { apiServicesManagement+: { installApiServices: installApiServices } } },
      // Install api services in manifest
      //
      // **Note:** This function merges passed data with existing values
      withInstallApiServicesMixin(installApiServices): { 'reports-server'+: { apiServicesManagement+: { installApiServices+: installApiServices } } },
      // Node affinity constraints.
      withNodeAffinity(nodeAffinity): { 'reports-server'+: { apiServicesManagement+: { nodeAffinity: nodeAffinity } } },
      // Node affinity constraints.
      //
      // **Note:** This function merges passed data with existing values
      withNodeAffinityMixin(nodeAffinity): { 'reports-server'+: { apiServicesManagement+: { nodeAffinity+: nodeAffinity } } },
      // Node labels for pod assignment
      withNodeSelector(nodeSelector): { 'reports-server'+: { apiServicesManagement+: { nodeSelector: nodeSelector } } },
      // Node labels for pod assignment
      //
      // **Note:** This function merges passed data with existing values
      withNodeSelectorMixin(nodeSelector): { 'reports-server'+: { apiServicesManagement+: { nodeSelector+: nodeSelector } } },
      // Pod affinity constraints.
      withPodAffinity(podAffinity): { 'reports-server'+: { apiServicesManagement+: { podAffinity: podAffinity } } },
      // Pod affinity constraints.
      //
      // **Note:** This function merges passed data with existing values
      withPodAffinityMixin(podAffinity): { 'reports-server'+: { apiServicesManagement+: { podAffinity+: podAffinity } } },
      // Pod annotations.
      withPodAnnotations(podAnnotations): { 'reports-server'+: { apiServicesManagement+: { podAnnotations: podAnnotations } } },
      // Pod annotations.
      //
      // **Note:** This function merges passed data with existing values
      withPodAnnotationsMixin(podAnnotations): { 'reports-server'+: { apiServicesManagement+: { podAnnotations+: podAnnotations } } },
      // Pod anti affinity constraints.
      withPodAntiAffinity(podAntiAffinity): { 'reports-server'+: { apiServicesManagement+: { podAntiAffinity: podAntiAffinity } } },
      // Pod anti affinity constraints.
      //
      // **Note:** This function merges passed data with existing values
      withPodAntiAffinityMixin(podAntiAffinity): { 'reports-server'+: { apiServicesManagement+: { podAntiAffinity+: podAntiAffinity } } },
      // Pod labels.
      withPodLabels(podLabels): { 'reports-server'+: { apiServicesManagement+: { podLabels: podLabels } } },
      // Pod labels.
      //
      // **Note:** This function merges passed data with existing values
      withPodLabelsMixin(podLabels): { 'reports-server'+: { apiServicesManagement+: { podLabels+: podLabels } } },
      // Security context for the pod
      withPodSecurityContext(podSecurityContext): { 'reports-server'+: { apiServicesManagement+: { podSecurityContext: podSecurityContext } } },
      // Security context for the pod
      //
      // **Note:** This function merges passed data with existing values
      withPodSecurityContextMixin(podSecurityContext): { 'reports-server'+: { apiServicesManagement+: { podSecurityContext+: podSecurityContext } } },
      // Security context for the hook containers
      withSecurityContext(securityContext): { 'reports-server'+: { apiServicesManagement+: { securityContext: securityContext } } },
      // Security context for the hook containers
      //
      // **Note:** This function merges passed data with existing values
      withSecurityContextMixin(securityContext): { 'reports-server'+: { apiServicesManagement+: { securityContext+: securityContext } } },
      // List of node taints to tolerate
      withTolerations(tolerations): { 'reports-server'+: { apiServicesManagement+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } } },
      // List of node taints to tolerate
      //
      // **Note:** This function appends passed data to existing values
      withTolerationsMixin(tolerations): { 'reports-server'+: { apiServicesManagement+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } } },
    },
    autoscaling: {
      // Transforms each element using the function f.
      mapMetrics(f): { 'reports-server'+: { autoscaling+: { metrics: std.map(f, super.metrics) } } },
      // Configures the scaling behavior of the target in both Up and Down directions.
      withBehavior(behavior): { 'reports-server'+: { autoscaling+: { behavior: behavior } } },
      // Configures the scaling behavior of the target in both Up and Down directions.
      //
      // **Note:** This function merges passed data with existing values
      withBehaviorMixin(behavior): { 'reports-server'+: { autoscaling+: { behavior+: behavior } } },
      // Enable autoscaling
      //
      // Default: `false`
      withEnabled(enabled): { 'reports-server'+: { autoscaling+: { enabled: enabled } } },
      // Max number of replicas
      //
      // Default: `100`
      withMaxReplicas(maxReplicas): { 'reports-server'+: { autoscaling+: { maxReplicas: maxReplicas } } },
      // Configures custom HPA metrics Ref: https://kubernetes.io/docs/tasks/run-application/horizontal-pod-autoscale/
      withMetrics(metrics): { 'reports-server'+: { autoscaling+: { metrics: if std.isArray(v=metrics) then metrics else [metrics] } } },
      // Configures custom HPA metrics Ref: https://kubernetes.io/docs/tasks/run-application/horizontal-pod-autoscale/
      //
      // **Note:** This function appends passed data to existing values
      withMetricsMixin(metrics): { 'reports-server'+: { autoscaling+: { metrics+: if std.isArray(v=metrics) then metrics else [metrics] } } },
      // Min number of replicas
      //
      // Default: `1`
      withMinReplicas(minReplicas): { 'reports-server'+: { autoscaling+: { minReplicas: minReplicas } } },
      // Target CPU utilisation percentage
      //
      // Default: `80`
      withTargetCPUUtilizationPercentage(targetCPUUtilizationPercentage): { 'reports-server'+: { autoscaling+: { targetCPUUtilizationPercentage: targetCPUUtilizationPercentage } } },
      // Target memory utilization percentage
      withTargetMemoryUtilizationPercentage(targetMemoryUtilizationPercentage): { 'reports-server'+: { autoscaling+: { targetMemoryUtilizationPercentage: targetMemoryUtilizationPercentage } } },
    },
    config: {
      db: {
        // The database name will be read from this `key` in the specified Secret, when `db.secretName` is set.
        //
        // Default: `"dbname"`
        withDbNameSecretKeyName(dbNameSecretKeyName): { 'reports-server'+: { config+: { db+: { dbNameSecretKeyName: dbNameSecretKeyName } } } },
        // Database host
        //
        // Default: `""`
        withHost(host): { 'reports-server'+: { config+: { db+: { host: host } } } },
        // The database host will be read from this `key` in the specified Secret, when `db.secretName` is set.
        //
        // Default: `"host"`
        withHostSecretKeyName(hostSecretKeyName): { 'reports-server'+: { config+: { db+: { hostSecretKeyName: hostSecretKeyName } } } },
        // Database name
        //
        // Default: `"reportsdb"`
        withName(name): { 'reports-server'+: { config+: { db+: { name: name } } } },
        // Database password
        //
        // Default: `"reports"`
        withPassword(password): { 'reports-server'+: { config+: { db+: { password: password } } } },
        // The database password will be read from this `key` in the specified Secret, when `db.secretName` is set.
        //
        // Default: `"password"`
        withPasswordSecretKeyName(passwordSecretKeyName): { 'reports-server'+: { config+: { db+: { passwordSecretKeyName: passwordSecretKeyName } } } },
        // Database port
        //
        // Default: `5432`
        withPort(port): { 'reports-server'+: { config+: { db+: { port: port } } } },
        // The database port will be read from this `key` in the specified Secret, when `db.secretName` is set.
        //
        // Default: `"port"`
        withPortSecretKeyName(portSecretKeyName): { 'reports-server'+: { config+: { db+: { portSecretKeyName: portSecretKeyName } } } },
        // If set, database connection information will be read from the Secret with this name. Overrides `db.host`, `db.name`, `db.user`, and `db.password`.
        //
        // Default: `""`
        withSecretName(secretName): { 'reports-server'+: { config+: { db+: { secretName: secretName } } } },
        // Database SSL cert
        //
        // Default: `""`
        withSslcert(sslcert): { 'reports-server'+: { config+: { db+: { sslcert: sslcert } } } },
        // Database SSL key
        //
        // Default: `""`
        withSslkey(sslkey): { 'reports-server'+: { config+: { db+: { sslkey: sslkey } } } },
        // Database SSL
        //
        // Default: `"disable"`
        withSslmode(sslmode): { 'reports-server'+: { config+: { db+: { sslmode: sslmode } } } },
        // Database SSL root cert
        //
        // Default: `""`
        withSslrootcert(sslrootcert): { 'reports-server'+: { config+: { db+: { sslrootcert: sslrootcert } } } },
        // Database user
        //
        // Default: `"postgres"`
        withUser(user): { 'reports-server'+: { config+: { db+: { user: user } } } },
        // The database username will be read from this `key` in the specified Secret, when `db.secretName` is set.
        //
        // Default: `"username"`
        withUserSecretKeyName(userSecretKeyName): { 'reports-server'+: { config+: { db+: { userSecretKeyName: userSecretKeyName } } } },
      },
      etcd: {
        // Default: `false`
        withEnabled(enabled): { 'reports-server'+: { config+: { etcd+: { enabled: enabled } } } },
        withEndpoints(endpoints): { 'reports-server'+: { config+: { etcd+: { endpoints: endpoints } } } },
        // Default: `true`
        withInsecure(insecure): { 'reports-server'+: { config+: { etcd+: { insecure: insecure } } } },
      },
      withDb(db): { 'reports-server'+: { config+: { db: db } } },
      // **Note:** This function merges passed data with existing values
      withDbMixin(db): { 'reports-server'+: { config+: { db+: db } } },
      withEtcd(etcd): { 'reports-server'+: { config+: { etcd: etcd } } },
      // **Note:** This function merges passed data with existing values
      withEtcdMixin(etcd): { 'reports-server'+: { config+: { etcd+: etcd } } },
      // Skip database migration on startup
      //
      // Default: `false`
      withSkipMigration(skipMigration): { 'reports-server'+: { config+: { skipMigration: skipMigration } } },
    },
    image: {
      // Image pull policy
      //
      // Default: `"IfNotPresent"`
      withPullPolicy(pullPolicy): { 'reports-server'+: { image+: { pullPolicy: pullPolicy } } },
      // Image registry
      //
      // Default: `"ghcr.io"`
      withRegistry(registry): { 'reports-server'+: { image+: { registry: registry } } },
      // Image repository
      //
      // Default: `"kyverno/reports-server"`
      withRepository(repository): { 'reports-server'+: { image+: { repository: repository } } },
      // Image tag (will default to app version if not set)
      withTag(tag): { 'reports-server'+: { image+: { tag: tag } } },
    },
    // Liveness probe
    livenessProbe: {
      httpGet: {
        // Default: `"/livez"`
        withPath(path): { 'reports-server'+: { livenessProbe+: { httpGet+: { path: path } } } },
        // Default: `"https"`
        withPort(port): { 'reports-server'+: { livenessProbe+: { httpGet+: { port: port } } } },
        // Default: `"HTTPS"`
        withScheme(scheme): { 'reports-server'+: { livenessProbe+: { httpGet+: { scheme: scheme } } } },
      },
      // Default: `10`
      withFailureThreshold(failureThreshold): { 'reports-server'+: { livenessProbe+: { failureThreshold: failureThreshold } } },
      withHttpGet(httpGet): { 'reports-server'+: { livenessProbe+: { httpGet: httpGet } } },
      // **Note:** This function merges passed data with existing values
      withHttpGetMixin(httpGet): { 'reports-server'+: { livenessProbe+: { httpGet+: httpGet } } },
      // Default: `20`
      withInitialDelaySeconds(initialDelaySeconds): { 'reports-server'+: { livenessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Default: `10`
      withPeriodSeconds(periodSeconds): { 'reports-server'+: { livenessProbe+: { periodSeconds: periodSeconds } } },
    },
    // Transforms each element using the function f.
    mapExtraObjects(f): { 'reports-server'+: { extraObjects: std.map(f, super.extraObjects) } },
    // Transforms each element using the function f.
    mapImagePullSecrets(f): { 'reports-server'+: { imagePullSecrets: std.map(f, super.imagePullSecrets) } },
    // Transforms each element using the function f.
    mapTolerations(f): { 'reports-server'+: { tolerations: std.map(f, super.tolerations) } },
    metrics: {
      serviceMonitor: {
        // Transforms each element using the function f.
        mapMetricRelabelings(f): { 'reports-server'+: { metrics+: { serviceMonitor+: { metricRelabelings: std.map(f, super.metricRelabelings) } } } },
        // Transforms each element using the function f.
        mapRelabelings(f): { 'reports-server'+: { metrics+: { serviceMonitor+: { relabelings: std.map(f, super.relabelings) } } } },
        // Service monitor additional labels
        withAdditionalLabels(additionalLabels): { 'reports-server'+: { metrics+: { serviceMonitor+: { additionalLabels: additionalLabels } } } },
        // Service monitor additional labels
        //
        // **Note:** This function merges passed data with existing values
        withAdditionalLabelsMixin(additionalLabels): { 'reports-server'+: { metrics+: { serviceMonitor+: { additionalLabels+: additionalLabels } } } },
        // Enable service monitor for scraping prometheus metrics
        //
        // Default: `false`
        withEnabled(enabled): { 'reports-server'+: { metrics+: { serviceMonitor+: { enabled: enabled } } } },
        // Service monitor scrape interval
        //
        // Default: `""`
        withInterval(interval): { 'reports-server'+: { metrics+: { serviceMonitor+: { interval: interval } } } },
        // Service monitor metric relabelings
        withMetricRelabelings(metricRelabelings): { 'reports-server'+: { metrics+: { serviceMonitor+: { metricRelabelings: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } } },
        // Service monitor metric relabelings
        //
        // **Note:** This function appends passed data to existing values
        withMetricRelabelingsMixin(metricRelabelings): { 'reports-server'+: { metrics+: { serviceMonitor+: { metricRelabelings+: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } } },
        // Service monitor relabelings
        withRelabelings(relabelings): { 'reports-server'+: { metrics+: { serviceMonitor+: { relabelings: if std.isArray(v=relabelings) then relabelings else [relabelings] } } } },
        // Service monitor relabelings
        //
        // **Note:** This function appends passed data to existing values
        withRelabelingsMixin(relabelings): { 'reports-server'+: { metrics+: { serviceMonitor+: { relabelings+: if std.isArray(v=relabelings) then relabelings else [relabelings] } } } },
        // Service monitor scrape timeout
        //
        // Default: `""`
        withScrapeTimeout(scrapeTimeout): { 'reports-server'+: { metrics+: { serviceMonitor+: { scrapeTimeout: scrapeTimeout } } } },
      },
      // Enable prometheus metrics
      //
      // Default: `true`
      withEnabled(enabled): { 'reports-server'+: { metrics+: { enabled: enabled } } },
      withServiceMonitor(serviceMonitor): { 'reports-server'+: { metrics+: { serviceMonitor: serviceMonitor } } },
      // **Note:** This function merges passed data with existing values
      withServiceMonitorMixin(serviceMonitor): { 'reports-server'+: { metrics+: { serviceMonitor+: serviceMonitor } } },
    },
    openreports: {
      // Deploy openreports-api CRDs
      //
      // Default: `false`
      withEnabled(enabled): { 'reports-server'+: { openreports+: { enabled: enabled } } },
    },
    // Using a PDB is highly recommended for highly available deployments. Defaults to enabled. The default configuration doesn't prevent disruption when using a single replica
    pdb: {
      // Enable PodDisruptionBudget
      //
      // Default: `true`
      withEnabled(enabled): { 'reports-server'+: { pdb+: { enabled: enabled } } },
      // maxUnavailable pods for PDB, will take precedence over minAvailable if both are defined
      //
      // Default: `"50%"`
      withMaxUnavailable(maxUnavailable): { 'reports-server'+: { pdb+: { maxUnavailable: maxUnavailable } } },
      // minAvailable pods for PDB, cannot be used together with maxUnavailable
      withMinAvailable(minAvailable): { 'reports-server'+: { pdb+: { minAvailable: minAvailable } } },
    },
    // Pod security context
    podSecurityContext: {
      // Default: `2000`
      withFsGroup(fsGroup): { 'reports-server'+: { podSecurityContext+: { fsGroup: fsGroup } } },
    },
    postgresql: {
      auth: {
        // Default: `"reportsdb"`
        withDatabase(database): { 'reports-server'+: { postgresql+: { auth+: { database: database } } } },
        // Default: `"reports"`
        withPostgresPassword(postgresPassword): { 'reports-server'+: { postgresql+: { auth+: { postgresPassword: postgresPassword } } } },
      },
      image: {
        // Default: `""`
        withDigest(digest): { 'reports-server'+: { postgresql+: { image+: { digest: digest } } } },
        // Default: `"docker.io"`
        withRegistry(registry): { 'reports-server'+: { postgresql+: { image+: { registry: registry } } } },
        // Default: `"bitnamilegacy/postgresql"`
        withRepository(repository): { 'reports-server'+: { postgresql+: { image+: { repository: repository } } } },
        // Default: `"16.1.0-debian-11-r22"`
        withTag(tag): { 'reports-server'+: { postgresql+: { image+: { tag: tag } } } },
      },
      withAuth(auth): { 'reports-server'+: { postgresql+: { auth: auth } } },
      // **Note:** This function merges passed data with existing values
      withAuthMixin(auth): { 'reports-server'+: { postgresql+: { auth+: auth } } },
      // Deploy postgresql dependency chart
      //
      // Default: `true`
      withEnabled(enabled): { 'reports-server'+: { postgresql+: { enabled: enabled } } },
      withImage(image): { 'reports-server'+: { postgresql+: { image: image } } },
      // **Note:** This function merges passed data with existing values
      withImageMixin(image): { 'reports-server'+: { postgresql+: { image+: image } } },
    },
    // Readiness probe
    readinessProbe: {
      httpGet: {
        // Default: `"/readyz"`
        withPath(path): { 'reports-server'+: { readinessProbe+: { httpGet+: { path: path } } } },
        // Default: `"https"`
        withPort(port): { 'reports-server'+: { readinessProbe+: { httpGet+: { port: port } } } },
        // Default: `"HTTPS"`
        withScheme(scheme): { 'reports-server'+: { readinessProbe+: { httpGet+: { scheme: scheme } } } },
      },
      // Default: `10`
      withFailureThreshold(failureThreshold): { 'reports-server'+: { readinessProbe+: { failureThreshold: failureThreshold } } },
      withHttpGet(httpGet): { 'reports-server'+: { readinessProbe+: { httpGet: httpGet } } },
      // **Note:** This function merges passed data with existing values
      withHttpGetMixin(httpGet): { 'reports-server'+: { readinessProbe+: { httpGet+: httpGet } } },
      // Default: `30`
      withInitialDelaySeconds(initialDelaySeconds): { 'reports-server'+: { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Default: `10`
      withPeriodSeconds(periodSeconds): { 'reports-server'+: { readinessProbe+: { periodSeconds: periodSeconds } } },
    },
    resources: {
      // Container resource limits
      withLimits(limits): { 'reports-server'+: { resources+: { limits: limits } } },
      // Container resource requests
      withRequests(requests): { 'reports-server'+: { resources+: { requests: requests } } },
    },
    // Container security context (default: See [values.yaml](values.yaml))
    securityContext: {
      capabilities: {
        // Transforms each element using the function f.
        mapDrop(f): { 'reports-server'+: { securityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } },
        withDrop(drop): { 'reports-server'+: { securityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } },
        // **Note:** This function appends passed data to existing values
        withDropMixin(drop): { 'reports-server'+: { securityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } },
      },
      seccompProfile: {
        // Default: `"RuntimeDefault"`
        withType(type): { 'reports-server'+: { securityContext+: { seccompProfile+: { type: type } } } },
      },
      // Default: `false`
      withAllowPrivilegeEscalation(allowPrivilegeEscalation): { 'reports-server'+: { securityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } },
      withCapabilities(capabilities): { 'reports-server'+: { securityContext+: { capabilities: capabilities } } },
      // **Note:** This function merges passed data with existing values
      withCapabilitiesMixin(capabilities): { 'reports-server'+: { securityContext+: { capabilities+: capabilities } } },
      // Default: `false`
      withPrivileged(privileged): { 'reports-server'+: { securityContext+: { privileged: privileged } } },
      // Default: `true`
      withReadOnlyRootFilesystem(readOnlyRootFilesystem): { 'reports-server'+: { securityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } },
      // Default: `true`
      withRunAsNonRoot(runAsNonRoot): { 'reports-server'+: { securityContext+: { runAsNonRoot: runAsNonRoot } } },
      // Default: `1000`
      withRunAsUser(runAsUser): { 'reports-server'+: { securityContext+: { runAsUser: runAsUser } } },
      withSeccompProfile(seccompProfile): { 'reports-server'+: { securityContext+: { seccompProfile: seccompProfile } } },
      // **Note:** This function merges passed data with existing values
      withSeccompProfileMixin(seccompProfile): { 'reports-server'+: { securityContext+: { seccompProfile+: seccompProfile } } },
    },
    service: {
      // Service port
      //
      // Default: `443`
      withPort(port): { 'reports-server'+: { service+: { port: port } } },
      // Service type
      //
      // Default: `"ClusterIP"`
      withType(type): { 'reports-server'+: { service+: { type: type } } },
    },
    serviceAccount: {
      // Service account annotations
      withAnnotations(annotations): { 'reports-server'+: { serviceAccount+: { annotations: annotations } } },
      // Service account annotations
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { 'reports-server'+: { serviceAccount+: { annotations+: annotations } } },
      // Create service account
      //
      // Default: `true`
      withCreate(create): { 'reports-server'+: { serviceAccount+: { create: create } } },
      // Service account name (required if `serviceAccount.create` is `false`)
      //
      // Default: `""`
      withName(name): { 'reports-server'+: { serviceAccount+: { name: name } } },
    },
    // Internal settings used with `helm template` to generate install manifest
    templating: {
      // Default: `false`
      withEnabled(enabled): { 'reports-server'+: { templating+: { enabled: enabled } } },
    },
    // Affinity
    withAffinity(affinity): { 'reports-server'+: { affinity: affinity } },
    // Affinity
    //
    // **Note:** This function merges passed data with existing values
    withAffinityMixin(affinity): { 'reports-server'+: { affinity+: affinity } },
    withApiServicesManagement(apiServicesManagement): { 'reports-server'+: { apiServicesManagement: apiServicesManagement } },
    // **Note:** This function merges passed data with existing values
    withApiServicesManagementMixin(apiServicesManagement): { 'reports-server'+: { apiServicesManagement+: apiServicesManagement } },
    withAutoscaling(autoscaling): { 'reports-server'+: { autoscaling: autoscaling } },
    // **Note:** This function merges passed data with existing values
    withAutoscalingMixin(autoscaling): { 'reports-server'+: { autoscaling+: autoscaling } },
    // Optional cluster name, used to easily identify database records when querying the database directly
    //
    // Default: `""`
    withClusterName(clusterName): { 'reports-server'+: { clusterName: clusterName } },
    // Labels to add to resources managed by the chart
    withCommonLabels(commonLabels): { 'reports-server'+: { commonLabels: commonLabels } },
    // Labels to add to resources managed by the chart
    //
    // **Note:** This function merges passed data with existing values
    withCommonLabelsMixin(commonLabels): { 'reports-server'+: { commonLabels+: commonLabels } },
    withConfig(config): { 'reports-server'+: { config: config } },
    // **Note:** This function merges passed data with existing values
    withConfigMixin(config): { 'reports-server'+: { config+: config } },
    withExtraObjects(extraObjects): { 'reports-server'+: { extraObjects: if std.isArray(v=extraObjects) then extraObjects else [extraObjects] } },
    // **Note:** This function appends passed data to existing values
    withExtraObjectsMixin(extraObjects): { 'reports-server'+: { extraObjects+: if std.isArray(v=extraObjects) then extraObjects else [extraObjects] } },
    // Full name override
    //
    // Default: `""`
    withFullnameOverride(fullnameOverride): { 'reports-server'+: { fullnameOverride: fullnameOverride } },
    withImage(image): { 'reports-server'+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { 'reports-server'+: { image+: image } },
    // Image pull secrets
    withImagePullSecrets(imagePullSecrets): { 'reports-server'+: { imagePullSecrets: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // Image pull secrets
    //
    // **Note:** This function appends passed data to existing values
    withImagePullSecretsMixin(imagePullSecrets): { 'reports-server'+: { imagePullSecrets+: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // Liveness probe
    withLivenessProbe(livenessProbe): { 'reports-server'+: { livenessProbe: livenessProbe } },
    // Liveness probe
    //
    // **Note:** This function merges passed data with existing values
    withLivenessProbeMixin(livenessProbe): { 'reports-server'+: { livenessProbe+: livenessProbe } },
    withMetrics(metrics): { 'reports-server'+: { metrics: metrics } },
    // **Note:** This function merges passed data with existing values
    withMetricsMixin(metrics): { 'reports-server'+: { metrics+: metrics } },
    // Name override
    //
    // Default: `""`
    withNameOverride(nameOverride): { 'reports-server'+: { nameOverride: nameOverride } },
    // Node selector
    withNodeSelector(nodeSelector): { 'reports-server'+: { nodeSelector: nodeSelector } },
    // Node selector
    //
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { 'reports-server'+: { nodeSelector+: nodeSelector } },
    withOpenreports(openreports): { 'reports-server'+: { openreports: openreports } },
    // **Note:** This function merges passed data with existing values
    withOpenreportsMixin(openreports): { 'reports-server'+: { openreports+: openreports } },
    // Using a PDB is highly recommended for highly available deployments. Defaults to enabled. The default configuration doesn't prevent disruption when using a single replica
    withPdb(pdb): { 'reports-server'+: { pdb: pdb } },
    // Using a PDB is highly recommended for highly available deployments. Defaults to enabled. The default configuration doesn't prevent disruption when using a single replica
    //
    // **Note:** This function merges passed data with existing values
    withPdbMixin(pdb): { 'reports-server'+: { pdb+: pdb } },
    // Pod annotations
    withPodAnnotations(podAnnotations): { 'reports-server'+: { podAnnotations: podAnnotations } },
    // Pod annotations
    //
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { 'reports-server'+: { podAnnotations+: podAnnotations } },
    // Provide additional environment variables to the pods. Map with the same format as kubernetes deployment spec's env.
    withPodEnv(podEnv): { 'reports-server'+: { podEnv: podEnv } },
    // Provide additional environment variables to the pods. Map with the same format as kubernetes deployment spec's env.
    //
    // **Note:** This function merges passed data with existing values
    withPodEnvMixin(podEnv): { 'reports-server'+: { podEnv+: podEnv } },
    // Pod security context
    withPodSecurityContext(podSecurityContext): { 'reports-server'+: { podSecurityContext: podSecurityContext } },
    // Pod security context
    //
    // **Note:** This function merges passed data with existing values
    withPodSecurityContextMixin(podSecurityContext): { 'reports-server'+: { podSecurityContext+: podSecurityContext } },
    withPostgresql(postgresql): { 'reports-server'+: { postgresql: postgresql } },
    // **Note:** This function merges passed data with existing values
    withPostgresqlMixin(postgresql): { 'reports-server'+: { postgresql+: postgresql } },
    // Priority class name
    //
    // Default: `"system-cluster-critical"`
    withPriorityClassName(priorityClassName): { 'reports-server'+: { priorityClassName: priorityClassName } },
    // Readiness probe
    withReadinessProbe(readinessProbe): { 'reports-server'+: { readinessProbe: readinessProbe } },
    // Readiness probe
    //
    // **Note:** This function merges passed data with existing values
    withReadinessProbeMixin(readinessProbe): { 'reports-server'+: { readinessProbe+: readinessProbe } },
    // Number of pod replicas
    //
    // Default: `1`
    withReplicaCount(replicaCount): { 'reports-server'+: { replicaCount: replicaCount } },
    withResources(resources): { 'reports-server'+: { resources: resources } },
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { 'reports-server'+: { resources+: resources } },
    // Container security context (default: See [values.yaml](values.yaml))
    withSecurityContext(securityContext): { 'reports-server'+: { securityContext: securityContext } },
    // Container security context (default: See [values.yaml](values.yaml))
    //
    // **Note:** This function merges passed data with existing values
    withSecurityContextMixin(securityContext): { 'reports-server'+: { securityContext+: securityContext } },
    withService(service): { 'reports-server'+: { service: service } },
    withServiceAccount(serviceAccount): { 'reports-server'+: { serviceAccount: serviceAccount } },
    // **Note:** This function merges passed data with existing values
    withServiceAccountMixin(serviceAccount): { 'reports-server'+: { serviceAccount+: serviceAccount } },
    // **Note:** This function merges passed data with existing values
    withServiceMixin(service): { 'reports-server'+: { service+: service } },
    // Internal settings used with `helm template` to generate install manifest
    withTemplating(templating): { 'reports-server'+: { templating: templating } },
    // Internal settings used with `helm template` to generate install manifest
    //
    // **Note:** This function merges passed data with existing values
    withTemplatingMixin(templating): { 'reports-server'+: { templating+: templating } },
    // Tolerations
    withTolerations(tolerations): { 'reports-server'+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // Tolerations
    //
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { 'reports-server'+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
  },
  test: {
    image: {
      // (string) Image pull policy Defaults to image.pullPolicy if omitted
      withPullPolicy(pullPolicy): { test+: { image+: { pullPolicy: pullPolicy } } },
      // (string) Image registry
      //
      // Default: `"ghcr.io"`
      withRegistry(registry): { test+: { image+: { registry: registry } } },
      // Image repository
      //
      // Default: `"kyverno/readiness-checker"`
      withRepository(repository): { test+: { image+: { repository: repository } } },
      // Image tag Defaults to `latest` if omitted
      //
      // Default: `"v1.20.0"`
      withTag(tag): { test+: { image+: { tag: tag } } },
    },
    // Transforms each element using the function f.
    mapImagePullSecrets(f): { test+: { imagePullSecrets: std.map(f, super.imagePullSecrets) } },
    // Transforms each element using the function f.
    mapTolerations(f): { test+: { tolerations: std.map(f, super.tolerations) } },
    // Projected service account token configuration (only used when automountServiceAccountToken is false)
    projectedServiceAccountToken: {
      // Audience for the projected service account token. If not set, the token will have no audience restriction.
      //
      // Default: `""`
      withAudience(audience): { test+: { projectedServiceAccountToken+: { audience: audience } } },
      // Token expiration time in seconds. The kubelet will request a new token before the token expires.
      //
      // Default: `3600`
      withExpirationSeconds(expirationSeconds): { test+: { projectedServiceAccountToken+: { expirationSeconds: expirationSeconds } } },
    },
    resources: {
      // Pod resource limits
      limits: {
        // Default: `"100m"`
        withCpu(cpu): { test+: { resources+: { limits+: { cpu: cpu } } } },
        // Default: `"256Mi"`
        withMemory(memory): { test+: { resources+: { limits+: { memory: memory } } } },
      },
      // Pod resource requests
      requests: {
        // Default: `"10m"`
        withCpu(cpu): { test+: { resources+: { requests+: { cpu: cpu } } } },
        // Default: `"64Mi"`
        withMemory(memory): { test+: { resources+: { requests+: { memory: memory } } } },
      },
      // Pod resource limits
      withLimits(limits): { test+: { resources+: { limits: limits } } },
      // Pod resource limits
      //
      // **Note:** This function merges passed data with existing values
      withLimitsMixin(limits): { test+: { resources+: { limits+: limits } } },
      // Pod resource requests
      withRequests(requests): { test+: { resources+: { requests: requests } } },
      // Pod resource requests
      //
      // **Note:** This function merges passed data with existing values
      withRequestsMixin(requests): { test+: { resources+: { requests+: requests } } },
    },
    // Security context for the test containers
    securityContext: {
      capabilities: {
        // Transforms each element using the function f.
        mapDrop(f): { test+: { securityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } },
        withDrop(drop): { test+: { securityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } },
        // **Note:** This function appends passed data to existing values
        withDropMixin(drop): { test+: { securityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } },
      },
      seccompProfile: {
        // Default: `"RuntimeDefault"`
        withType(type): { test+: { securityContext+: { seccompProfile+: { type: type } } } },
      },
      // Default: `false`
      withAllowPrivilegeEscalation(allowPrivilegeEscalation): { test+: { securityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } },
      withCapabilities(capabilities): { test+: { securityContext+: { capabilities: capabilities } } },
      // **Note:** This function merges passed data with existing values
      withCapabilitiesMixin(capabilities): { test+: { securityContext+: { capabilities+: capabilities } } },
      // Default: `false`
      withPrivileged(privileged): { test+: { securityContext+: { privileged: privileged } } },
      // Default: `true`
      withReadOnlyRootFilesystem(readOnlyRootFilesystem): { test+: { securityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } },
      // Default: `65534`
      withRunAsGroup(runAsGroup): { test+: { securityContext+: { runAsGroup: runAsGroup } } },
      // Default: `true`
      withRunAsNonRoot(runAsNonRoot): { test+: { securityContext+: { runAsNonRoot: runAsNonRoot } } },
      // Default: `65534`
      withRunAsUser(runAsUser): { test+: { securityContext+: { runAsUser: runAsUser } } },
      withSeccompProfile(seccompProfile): { test+: { securityContext+: { seccompProfile: seccompProfile } } },
      // **Note:** This function merges passed data with existing values
      withSeccompProfileMixin(seccompProfile): { test+: { securityContext+: { seccompProfile+: seccompProfile } } },
    },
    // Toggle automounting of the ServiceAccount. When set to false, a projected service account token is used instead which provides time-limited and audience-bound tokens for improved security.
    //
    // Default: `true`
    withAutomountServiceAccountToken(automountServiceAccountToken): { test+: { automountServiceAccountToken: automountServiceAccountToken } },
    withImage(image): { test+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { test+: { image+: image } },
    // Image pull secrets
    withImagePullSecrets(imagePullSecrets): { test+: { imagePullSecrets: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // Image pull secrets
    //
    // **Note:** This function appends passed data to existing values
    withImagePullSecretsMixin(imagePullSecrets): { test+: { imagePullSecrets+: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // Node labels for pod assignment. Overrides `global.nodeSelector` when non-empty. When empty, the default is `kubernetes.io/os: linux`.
    withNodeSelector(nodeSelector): { test+: { nodeSelector: nodeSelector } },
    // Node labels for pod assignment. Overrides `global.nodeSelector` when non-empty. When empty, the default is `kubernetes.io/os: linux`.
    //
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { test+: { nodeSelector+: nodeSelector } },
    // Additional Pod annotations
    withPodAnnotations(podAnnotations): { test+: { podAnnotations: podAnnotations } },
    // Additional Pod annotations
    //
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { test+: { podAnnotations+: podAnnotations } },
    // Projected service account token configuration (only used when automountServiceAccountToken is false)
    withProjectedServiceAccountToken(projectedServiceAccountToken): { test+: { projectedServiceAccountToken: projectedServiceAccountToken } },
    // Projected service account token configuration (only used when automountServiceAccountToken is false)
    //
    // **Note:** This function merges passed data with existing values
    withProjectedServiceAccountTokenMixin(projectedServiceAccountToken): { test+: { projectedServiceAccountToken+: projectedServiceAccountToken } },
    withResources(resources): { test+: { resources: resources } },
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { test+: { resources+: resources } },
    // Security context for the test containers
    withSecurityContext(securityContext): { test+: { securityContext: securityContext } },
    // Security context for the test containers
    //
    // **Note:** This function merges passed data with existing values
    withSecurityContextMixin(securityContext): { test+: { securityContext+: securityContext } },
    // Sleep time before running test
    //
    // Default: `20`
    withSleep(sleep): { test+: { sleep: sleep } },
    // List of node taints to tolerate
    withTolerations(tolerations): { test+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // List of node taints to tolerate
    //
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { test+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
  },
  upgrade: {
    legacyPolicyCheck: {
      image: {
        // Default: `"reg.kyverno.io"`
        withDefaultRegistry(defaultRegistry): { upgrade+: { legacyPolicyCheck+: { image+: { defaultRegistry: defaultRegistry } } } },
        // (string) Image pull policy
        //
        // Default: `"IfNotPresent"`
        withPullPolicy(pullPolicy): { upgrade+: { legacyPolicyCheck+: { image+: { pullPolicy: pullPolicy } } } },
        // (string) Image registry
        withRegistry(registry): { upgrade+: { legacyPolicyCheck+: { image+: { registry: registry } } } },
        // (string) Image repository
        //
        // Default: `"kyverno/kyverno-cli"`
        withRepository(repository): { upgrade+: { legacyPolicyCheck+: { image+: { repository: repository } } } },
        // (string) Image tag Defaults to appVersion in Chart.yaml if omitted
        //
        // Default: `"v1.20.0"`
        withTag(tag): { upgrade+: { legacyPolicyCheck+: { image+: { tag: tag } } } },
      },
      // Transforms each element using the function f.
      mapImagePullSecrets(f): { upgrade+: { legacyPolicyCheck+: { imagePullSecrets: std.map(f, super.imagePullSecrets) } } },
      // Transforms each element using the function f.
      mapTolerations(f): { upgrade+: { legacyPolicyCheck+: { tolerations: std.map(f, super.tolerations) } } },
      podResources: {
        // Pod resource limits
        limits: {
          // Default: `"100m"`
          withCpu(cpu): { upgrade+: { legacyPolicyCheck+: { podResources+: { limits+: { cpu: cpu } } } } },
          // Default: `"256Mi"`
          withMemory(memory): { upgrade+: { legacyPolicyCheck+: { podResources+: { limits+: { memory: memory } } } } },
        },
        // Pod resource requests
        requests: {
          // Default: `"10m"`
          withCpu(cpu): { upgrade+: { legacyPolicyCheck+: { podResources+: { requests+: { cpu: cpu } } } } },
          // Default: `"64Mi"`
          withMemory(memory): { upgrade+: { legacyPolicyCheck+: { podResources+: { requests+: { memory: memory } } } } },
        },
        // Pod resource limits
        withLimits(limits): { upgrade+: { legacyPolicyCheck+: { podResources+: { limits: limits } } } },
        // Pod resource limits
        //
        // **Note:** This function merges passed data with existing values
        withLimitsMixin(limits): { upgrade+: { legacyPolicyCheck+: { podResources+: { limits+: limits } } } },
        // Pod resource requests
        withRequests(requests): { upgrade+: { legacyPolicyCheck+: { podResources+: { requests: requests } } } },
        // Pod resource requests
        //
        // **Note:** This function merges passed data with existing values
        withRequestsMixin(requests): { upgrade+: { legacyPolicyCheck+: { podResources+: { requests+: requests } } } },
      },
      // Security context for the hook container
      securityContext: {
        capabilities: {
          // Transforms each element using the function f.
          mapDrop(f): { upgrade+: { legacyPolicyCheck+: { securityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } } },
          withDrop(drop): { upgrade+: { legacyPolicyCheck+: { securityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } } },
          // **Note:** This function appends passed data to existing values
          withDropMixin(drop): { upgrade+: { legacyPolicyCheck+: { securityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } } },
        },
        seccompProfile: {
          // Default: `"RuntimeDefault"`
          withType(type): { upgrade+: { legacyPolicyCheck+: { securityContext+: { seccompProfile+: { type: type } } } } },
        },
        // Default: `false`
        withAllowPrivilegeEscalation(allowPrivilegeEscalation): { upgrade+: { legacyPolicyCheck+: { securityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } } },
        withCapabilities(capabilities): { upgrade+: { legacyPolicyCheck+: { securityContext+: { capabilities: capabilities } } } },
        // **Note:** This function merges passed data with existing values
        withCapabilitiesMixin(capabilities): { upgrade+: { legacyPolicyCheck+: { securityContext+: { capabilities+: capabilities } } } },
        // Default: `false`
        withPrivileged(privileged): { upgrade+: { legacyPolicyCheck+: { securityContext+: { privileged: privileged } } } },
        // Default: `true`
        withReadOnlyRootFilesystem(readOnlyRootFilesystem): { upgrade+: { legacyPolicyCheck+: { securityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } } },
        // Default: `65534`
        withRunAsGroup(runAsGroup): { upgrade+: { legacyPolicyCheck+: { securityContext+: { runAsGroup: runAsGroup } } } },
        // Default: `true`
        withRunAsNonRoot(runAsNonRoot): { upgrade+: { legacyPolicyCheck+: { securityContext+: { runAsNonRoot: runAsNonRoot } } } },
        // Default: `65534`
        withRunAsUser(runAsUser): { upgrade+: { legacyPolicyCheck+: { securityContext+: { runAsUser: runAsUser } } } },
        withSeccompProfile(seccompProfile): { upgrade+: { legacyPolicyCheck+: { securityContext+: { seccompProfile: seccompProfile } } } },
        // **Note:** This function merges passed data with existing values
        withSeccompProfileMixin(seccompProfile): { upgrade+: { legacyPolicyCheck+: { securityContext+: { seccompProfile+: seccompProfile } } } },
      },
      serviceAccount: {
        // Projected service account token configuration (only used when automountServiceAccountToken is false)
        projectedServiceAccountToken: {
          // Audience for the projected service account token. If not set, the token will have no audience restriction.
          //
          // Default: `""`
          withAudience(audience): { upgrade+: { legacyPolicyCheck+: { serviceAccount+: { projectedServiceAccountToken+: { audience: audience } } } } },
          // Token expiration time in seconds. The kubelet will request a new token before the token expires.
          //
          // Default: `3600`
          withExpirationSeconds(expirationSeconds): { upgrade+: { legacyPolicyCheck+: { serviceAccount+: { projectedServiceAccountToken+: { expirationSeconds: expirationSeconds } } } } },
        },
        // Toggle automounting of the ServiceAccount. When set to false, a projected service account token is used instead which provides time-limited and audience-bound tokens for improved security.
        //
        // Default: `true`
        withAutomountServiceAccountToken(automountServiceAccountToken): { upgrade+: { legacyPolicyCheck+: { serviceAccount+: { automountServiceAccountToken: automountServiceAccountToken } } } },
        // Projected service account token configuration (only used when automountServiceAccountToken is false)
        withProjectedServiceAccountToken(projectedServiceAccountToken): { upgrade+: { legacyPolicyCheck+: { serviceAccount+: { projectedServiceAccountToken: projectedServiceAccountToken } } } },
        // Projected service account token configuration (only used when automountServiceAccountToken is false)
        //
        // **Note:** This function merges passed data with existing values
        withProjectedServiceAccountTokenMixin(projectedServiceAccountToken): { upgrade+: { legacyPolicyCheck+: { serviceAccount+: { projectedServiceAccountToken+: projectedServiceAccountToken } } } },
      },
      // Maximum seconds the hook Job may run before it is failed, so a stalled or unreachable API server can't hang the install/upgrade. Set to 0 or null to disable.
      //
      // Default: `120`
      withActiveDeadlineSeconds(activeDeadlineSeconds): { upgrade+: { legacyPolicyCheck+: { activeDeadlineSeconds: activeDeadlineSeconds } } },
      // Enable the pre-install/pre-upgrade hook Job that checks for legacy kyverno.io policy resources on the cluster. This is a second, server-side check for GitOps tools that honor Helm hooks; it is independent from the render-time `lookup` check, which some GitOps tools and `helm template`/`--dry-run` do not evaluate against a live cluster.
      //
      // Default: `true`
      withEnabled(enabled): { upgrade+: { legacyPolicyCheck+: { enabled: enabled } } },
      withImage(image): { upgrade+: { legacyPolicyCheck+: { image: image } } },
      // **Note:** This function merges passed data with existing values
      withImageMixin(image): { upgrade+: { legacyPolicyCheck+: { image+: image } } },
      // Image pull secrets
      withImagePullSecrets(imagePullSecrets): { upgrade+: { legacyPolicyCheck+: { imagePullSecrets: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } } },
      // Image pull secrets
      //
      // **Note:** This function appends passed data to existing values
      withImagePullSecretsMixin(imagePullSecrets): { upgrade+: { legacyPolicyCheck+: { imagePullSecrets+: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } } },
      // Node affinity constraints.
      withNodeAffinity(nodeAffinity): { upgrade+: { legacyPolicyCheck+: { nodeAffinity: nodeAffinity } } },
      // Node affinity constraints.
      //
      // **Note:** This function merges passed data with existing values
      withNodeAffinityMixin(nodeAffinity): { upgrade+: { legacyPolicyCheck+: { nodeAffinity+: nodeAffinity } } },
      // Node labels for pod assignment. Overrides `global.nodeSelector` when non-empty. When empty, the default is `kubernetes.io/os: linux`.
      withNodeSelector(nodeSelector): { upgrade+: { legacyPolicyCheck+: { nodeSelector: nodeSelector } } },
      // Node labels for pod assignment. Overrides `global.nodeSelector` when non-empty. When empty, the default is `kubernetes.io/os: linux`.
      //
      // **Note:** This function merges passed data with existing values
      withNodeSelectorMixin(nodeSelector): { upgrade+: { legacyPolicyCheck+: { nodeSelector+: nodeSelector } } },
      // Pod affinity constraints.
      withPodAffinity(podAffinity): { upgrade+: { legacyPolicyCheck+: { podAffinity: podAffinity } } },
      // Pod affinity constraints.
      //
      // **Note:** This function merges passed data with existing values
      withPodAffinityMixin(podAffinity): { upgrade+: { legacyPolicyCheck+: { podAffinity+: podAffinity } } },
      // Pod annotations.
      withPodAnnotations(podAnnotations): { upgrade+: { legacyPolicyCheck+: { podAnnotations: podAnnotations } } },
      // Pod annotations.
      //
      // **Note:** This function merges passed data with existing values
      withPodAnnotationsMixin(podAnnotations): { upgrade+: { legacyPolicyCheck+: { podAnnotations+: podAnnotations } } },
      // Pod anti affinity constraints.
      withPodAntiAffinity(podAntiAffinity): { upgrade+: { legacyPolicyCheck+: { podAntiAffinity: podAntiAffinity } } },
      // Pod anti affinity constraints.
      //
      // **Note:** This function merges passed data with existing values
      withPodAntiAffinityMixin(podAntiAffinity): { upgrade+: { legacyPolicyCheck+: { podAntiAffinity+: podAntiAffinity } } },
      // Pod labels.
      withPodLabels(podLabels): { upgrade+: { legacyPolicyCheck+: { podLabels: podLabels } } },
      // Pod labels.
      //
      // **Note:** This function merges passed data with existing values
      withPodLabelsMixin(podLabels): { upgrade+: { legacyPolicyCheck+: { podLabels+: podLabels } } },
      withPodResources(podResources): { upgrade+: { legacyPolicyCheck+: { podResources: podResources } } },
      // **Note:** This function merges passed data with existing values
      withPodResourcesMixin(podResources): { upgrade+: { legacyPolicyCheck+: { podResources+: podResources } } },
      // Security context for the pod
      withPodSecurityContext(podSecurityContext): { upgrade+: { legacyPolicyCheck+: { podSecurityContext: podSecurityContext } } },
      // Security context for the pod
      //
      // **Note:** This function merges passed data with existing values
      withPodSecurityContextMixin(podSecurityContext): { upgrade+: { legacyPolicyCheck+: { podSecurityContext+: podSecurityContext } } },
      // Security context for the hook container
      withSecurityContext(securityContext): { upgrade+: { legacyPolicyCheck+: { securityContext: securityContext } } },
      // Security context for the hook container
      //
      // **Note:** This function merges passed data with existing values
      withSecurityContextMixin(securityContext): { upgrade+: { legacyPolicyCheck+: { securityContext+: securityContext } } },
      withServiceAccount(serviceAccount): { upgrade+: { legacyPolicyCheck+: { serviceAccount: serviceAccount } } },
      // **Note:** This function merges passed data with existing values
      withServiceAccountMixin(serviceAccount): { upgrade+: { legacyPolicyCheck+: { serviceAccount+: serviceAccount } } },
      // List of node taints to tolerate
      withTolerations(tolerations): { upgrade+: { legacyPolicyCheck+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } } },
      // List of node taints to tolerate
      //
      // **Note:** This function appends passed data to existing values
      withTolerationsMixin(tolerations): { upgrade+: { legacyPolicyCheck+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } } },
      // Seconds after the hook Job finishes before it (and its Pod) are auto-deleted. A failed Job's logs stay available until then. Set to 0 or null to keep it indefinitely.
      //
      // Default: `300`
      withTtlSecondsAfterFinished(ttlSecondsAfterFinished): { upgrade+: { legacyPolicyCheck+: { ttlSecondsAfterFinished: ttlSecondsAfterFinished } } },
    },
    // Installing or upgrading is blocked by default when legacy kyverno.io policy resources (`ClusterPolicy`, `Policy`, `CleanupPolicy`, `ClusterCleanupPolicy`, `PolicyException`) are found on the cluster. As of 1.20, Kyverno no longer executes these legacy policy types even though their APIs remain available for read, list, export, and delete: setting this to true does not restore enforcement, it only acknowledges that legacy policies found on this cluster are not enforced. Migrate them to the `policies.kyverno.io` policy types (see https://kyverno.io/docs/guides/migration-to-cel/), or set this to true to bypass the check. This disables both the render-time check and the `legacyPolicyCheck` hook Job.
    //
    // Default: `false`
    withAcknowledgeLegacyPoliciesNotEnforced(acknowledgeLegacyPoliciesNotEnforced): { upgrade+: { acknowledgeLegacyPoliciesNotEnforced: acknowledgeLegacyPoliciesNotEnforced } },
    // Upgrading from v2 to v3 is not allowed by default, set this to true once changes have been reviewed.
    //
    // Default: `false`
    withFromV2(fromV2): { upgrade+: { fromV2: fromV2 } },
    withLegacyPolicyCheck(legacyPolicyCheck): { upgrade+: { legacyPolicyCheck: legacyPolicyCheck } },
    // **Note:** This function merges passed data with existing values
    withLegacyPolicyCheckMixin(legacyPolicyCheck): { upgrade+: { legacyPolicyCheck+: legacyPolicyCheck } },
  },
  webhooksCleanup: {
    image: {
      // (string) Default image registry, used only when neither `registry` nor `global.image.registry` is set
      //
      // Default: `"ghcr.io"`
      withDefaultRegistry(defaultRegistry): { webhooksCleanup+: { image+: { defaultRegistry: defaultRegistry } } },
      // (string) Image pull policy Defaults to image.pullPolicy if omitted
      withPullPolicy(pullPolicy): { webhooksCleanup+: { image+: { pullPolicy: pullPolicy } } },
      // (string) Image registry
      withRegistry(registry): { webhooksCleanup+: { image+: { registry: registry } } },
      // Image repository
      //
      // Default: `"kyverno/readiness-checker"`
      withRepository(repository): { webhooksCleanup+: { image+: { repository: repository } } },
      // Image tag Defaults to `latest` if omitted
      //
      // Default: `"v1.20.0"`
      withTag(tag): { webhooksCleanup+: { image+: { tag: tag } } },
    },
    // Transforms each element using the function f.
    mapImagePullSecrets(f): { webhooksCleanup+: { imagePullSecrets: std.map(f, super.imagePullSecrets) } },
    // Transforms each element using the function f.
    mapTolerations(f): { webhooksCleanup+: { tolerations: std.map(f, super.tolerations) } },
    resources: {
      // Pod resource limits
      limits: {
        // Default: `"100m"`
        withCpu(cpu): { webhooksCleanup+: { resources+: { limits+: { cpu: cpu } } } },
        // Default: `"256Mi"`
        withMemory(memory): { webhooksCleanup+: { resources+: { limits+: { memory: memory } } } },
      },
      // Pod resource requests
      requests: {
        // Default: `"10m"`
        withCpu(cpu): { webhooksCleanup+: { resources+: { requests+: { cpu: cpu } } } },
        // Default: `"64Mi"`
        withMemory(memory): { webhooksCleanup+: { resources+: { requests+: { memory: memory } } } },
      },
      // Pod resource limits
      withLimits(limits): { webhooksCleanup+: { resources+: { limits: limits } } },
      // Pod resource limits
      //
      // **Note:** This function merges passed data with existing values
      withLimitsMixin(limits): { webhooksCleanup+: { resources+: { limits+: limits } } },
      // Pod resource requests
      withRequests(requests): { webhooksCleanup+: { resources+: { requests: requests } } },
      // Pod resource requests
      //
      // **Note:** This function merges passed data with existing values
      withRequestsMixin(requests): { webhooksCleanup+: { resources+: { requests+: requests } } },
    },
    // Security context for the hook containers
    securityContext: {
      capabilities: {
        // Transforms each element using the function f.
        mapDrop(f): { webhooksCleanup+: { securityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } },
        withDrop(drop): { webhooksCleanup+: { securityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } },
        // **Note:** This function appends passed data to existing values
        withDropMixin(drop): { webhooksCleanup+: { securityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } },
      },
      seccompProfile: {
        // Default: `"RuntimeDefault"`
        withType(type): { webhooksCleanup+: { securityContext+: { seccompProfile+: { type: type } } } },
      },
      // Default: `false`
      withAllowPrivilegeEscalation(allowPrivilegeEscalation): { webhooksCleanup+: { securityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } },
      withCapabilities(capabilities): { webhooksCleanup+: { securityContext+: { capabilities: capabilities } } },
      // **Note:** This function merges passed data with existing values
      withCapabilitiesMixin(capabilities): { webhooksCleanup+: { securityContext+: { capabilities+: capabilities } } },
      // Default: `false`
      withPrivileged(privileged): { webhooksCleanup+: { securityContext+: { privileged: privileged } } },
      // Default: `true`
      withReadOnlyRootFilesystem(readOnlyRootFilesystem): { webhooksCleanup+: { securityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } },
      // Default: `65534`
      withRunAsGroup(runAsGroup): { webhooksCleanup+: { securityContext+: { runAsGroup: runAsGroup } } },
      // Default: `true`
      withRunAsNonRoot(runAsNonRoot): { webhooksCleanup+: { securityContext+: { runAsNonRoot: runAsNonRoot } } },
      // Default: `65534`
      withRunAsUser(runAsUser): { webhooksCleanup+: { securityContext+: { runAsUser: runAsUser } } },
      withSeccompProfile(seccompProfile): { webhooksCleanup+: { securityContext+: { seccompProfile: seccompProfile } } },
      // **Note:** This function merges passed data with existing values
      withSeccompProfileMixin(seccompProfile): { webhooksCleanup+: { securityContext+: { seccompProfile+: seccompProfile } } },
    },
    serviceAccount: {
      // Projected service account token configuration (only used when automountServiceAccountToken is false)
      projectedServiceAccountToken: {
        // Audience for the projected service account token. If not set, the token will have no audience restriction.
        //
        // Default: `""`
        withAudience(audience): { webhooksCleanup+: { serviceAccount+: { projectedServiceAccountToken+: { audience: audience } } } },
        // Token expiration time in seconds. The kubelet will request a new token before the token expires.
        //
        // Default: `3600`
        withExpirationSeconds(expirationSeconds): { webhooksCleanup+: { serviceAccount+: { projectedServiceAccountToken+: { expirationSeconds: expirationSeconds } } } },
      },
      // Toggle automounting of the ServiceAccount. When set to false, a projected service account token is used instead which provides time-limited and audience-bound tokens for improved security.
      //
      // Default: `true`
      withAutomountServiceAccountToken(automountServiceAccountToken): { webhooksCleanup+: { serviceAccount+: { automountServiceAccountToken: automountServiceAccountToken } } },
      // Projected service account token configuration (only used when automountServiceAccountToken is false)
      withProjectedServiceAccountToken(projectedServiceAccountToken): { webhooksCleanup+: { serviceAccount+: { projectedServiceAccountToken: projectedServiceAccountToken } } },
      // Projected service account token configuration (only used when automountServiceAccountToken is false)
      //
      // **Note:** This function merges passed data with existing values
      withProjectedServiceAccountTokenMixin(projectedServiceAccountToken): { webhooksCleanup+: { serviceAccount+: { projectedServiceAccountToken+: projectedServiceAccountToken } } },
    },
    // Create a helm pre-delete hook to cleanup webhooks.
    //
    // Default: `true`
    withEnabled(enabled): { webhooksCleanup+: { enabled: enabled } },
    withImage(image): { webhooksCleanup+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { webhooksCleanup+: { image+: image } },
    // Image pull secrets
    withImagePullSecrets(imagePullSecrets): { webhooksCleanup+: { imagePullSecrets: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // Image pull secrets
    //
    // **Note:** This function appends passed data to existing values
    withImagePullSecretsMixin(imagePullSecrets): { webhooksCleanup+: { imagePullSecrets+: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // Node affinity constraints.
    withNodeAffinity(nodeAffinity): { webhooksCleanup+: { nodeAffinity: nodeAffinity } },
    // Node affinity constraints.
    //
    // **Note:** This function merges passed data with existing values
    withNodeAffinityMixin(nodeAffinity): { webhooksCleanup+: { nodeAffinity+: nodeAffinity } },
    // Node labels for pod assignment. Overrides `global.nodeSelector` when non-empty. When empty, the default is `kubernetes.io/os: linux`.
    withNodeSelector(nodeSelector): { webhooksCleanup+: { nodeSelector: nodeSelector } },
    // Node labels for pod assignment. Overrides `global.nodeSelector` when non-empty. When empty, the default is `kubernetes.io/os: linux`.
    //
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { webhooksCleanup+: { nodeSelector+: nodeSelector } },
    // Pod affinity constraints.
    withPodAffinity(podAffinity): { webhooksCleanup+: { podAffinity: podAffinity } },
    // Pod affinity constraints.
    //
    // **Note:** This function merges passed data with existing values
    withPodAffinityMixin(podAffinity): { webhooksCleanup+: { podAffinity+: podAffinity } },
    // Pod annotations.
    withPodAnnotations(podAnnotations): { webhooksCleanup+: { podAnnotations: podAnnotations } },
    // Pod annotations.
    //
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { webhooksCleanup+: { podAnnotations+: podAnnotations } },
    // Pod anti affinity constraints.
    withPodAntiAffinity(podAntiAffinity): { webhooksCleanup+: { podAntiAffinity: podAntiAffinity } },
    // Pod anti affinity constraints.
    //
    // **Note:** This function merges passed data with existing values
    withPodAntiAffinityMixin(podAntiAffinity): { webhooksCleanup+: { podAntiAffinity+: podAntiAffinity } },
    // Pod labels.
    withPodLabels(podLabels): { webhooksCleanup+: { podLabels: podLabels } },
    // Pod labels.
    //
    // **Note:** This function merges passed data with existing values
    withPodLabelsMixin(podLabels): { webhooksCleanup+: { podLabels+: podLabels } },
    // Security context for the pod
    withPodSecurityContext(podSecurityContext): { webhooksCleanup+: { podSecurityContext: podSecurityContext } },
    // Security context for the pod
    //
    // **Note:** This function merges passed data with existing values
    withPodSecurityContextMixin(podSecurityContext): { webhooksCleanup+: { podSecurityContext+: podSecurityContext } },
    withResources(resources): { webhooksCleanup+: { resources: resources } },
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { webhooksCleanup+: { resources+: resources } },
    // Security context for the hook containers
    withSecurityContext(securityContext): { webhooksCleanup+: { securityContext: securityContext } },
    // Security context for the hook containers
    //
    // **Note:** This function merges passed data with existing values
    withSecurityContextMixin(securityContext): { webhooksCleanup+: { securityContext+: securityContext } },
    withServiceAccount(serviceAccount): { webhooksCleanup+: { serviceAccount: serviceAccount } },
    // **Note:** This function merges passed data with existing values
    withServiceAccountMixin(serviceAccount): { webhooksCleanup+: { serviceAccount+: serviceAccount } },
    // List of node taints to tolerate
    withTolerations(tolerations): { webhooksCleanup+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // List of node taints to tolerate
    //
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { webhooksCleanup+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
  },
  withAdmissionController(admissionController): { admissionController: admissionController },
  // **Note:** This function merges passed data with existing values
  withAdmissionControllerMixin(admissionController): { admissionController+: admissionController },
  // Scoped token injected into outbound APICall and CEL http requests. This token carries a custom audience so that if leaked to an external service it cannot be replayed against the Kubernetes API server.
  withApiCallToken(apiCallToken): { apiCallToken: apiCallToken },
  // Scoped token injected into outbound APICall and CEL http requests. This token carries a custom audience so that if leaked to an external service it cannot be replayed against the Kubernetes API server.
  //
  // **Note:** This function merges passed data with existing values
  withApiCallTokenMixin(apiCallToken): { apiCallToken+: apiCallToken },
  withApiVersionOverride(apiVersionOverride): { apiVersionOverride: apiVersionOverride },
  // **Note:** This function merges passed data with existing values
  withApiVersionOverrideMixin(apiVersionOverride): { apiVersionOverride+: apiVersionOverride },
  withBackgroundController(backgroundController): { backgroundController: backgroundController },
  // **Note:** This function merges passed data with existing values
  withBackgroundControllerMixin(backgroundController): { backgroundController+: backgroundController },
  withCleanupController(cleanupController): { cleanupController: cleanupController },
  // **Note:** This function merges passed data with existing values
  withCleanupControllerMixin(cleanupController): { cleanupController+: cleanupController },
  withConfig(config): { config: config },
  // **Note:** This function merges passed data with existing values
  withConfigMixin(config): { config+: config },
  withCrds(crds): { crds: crds },
  // **Note:** This function merges passed data with existing values
  withCrdsMixin(crds): { crds+: crds },
  // Additional labels
  withCustomLabels(customLabels): { customLabels: customLabels },
  // Additional labels
  //
  // **Note:** This function merges passed data with existing values
  withCustomLabelsMixin(customLabels): { customLabels+: customLabels },
  // Existing Image pull secrets for image verification policies, this will define the `--imagePullSecrets` argument
  withExistingImagePullSecrets(existingImagePullSecrets): { existingImagePullSecrets: if std.isArray(v=existingImagePullSecrets) then existingImagePullSecrets else [existingImagePullSecrets] },
  // Existing Image pull secrets for image verification policies, this will define the `--imagePullSecrets` argument
  //
  // **Note:** This function appends passed data to existing values
  withExistingImagePullSecretsMixin(existingImagePullSecrets): { existingImagePullSecrets+: if std.isArray(v=existingImagePullSecrets) then existingImagePullSecrets else [existingImagePullSecrets] },
  withFeatures(features): { features: features },
  // **Note:** This function merges passed data with existing values
  withFeaturesMixin(features): { features+: features },
  // (string) Override the expanded name of the chart
  withFullnameOverride(fullnameOverride): { fullnameOverride: fullnameOverride },
  withGlobal(global): { global: global },
  // **Note:** This function merges passed data with existing values
  withGlobalMixin(global): { global+: global },
  withGrafana(grafana): { grafana: grafana },
  // **Note:** This function merges passed data with existing values
  withGrafanaMixin(grafana): { grafana+: grafana },
  // Image pull secrets for image verification policies, this will define the `--imagePullSecrets` argument
  withImagePullSecrets(imagePullSecrets): { imagePullSecrets: imagePullSecrets },
  // Image pull secrets for image verification policies, this will define the `--imagePullSecrets` argument
  //
  // **Note:** This function merges passed data with existing values
  withImagePullSecretsMixin(imagePullSecrets): { imagePullSecrets+: imagePullSecrets },
  // Values of the `kyverno-api` subchart.
  withKyvernoApi(kyvernoApi): { 'kyverno-api': kyvernoApi },
  // Values of the `kyverno-api` subchart.
  //
  // **Note:** This function merges passed data with existing values
  withKyvernoApiMixin(kyvernoApi): { 'kyverno-api'+: kyvernoApi },
  withMetricsConfig(metricsConfig): { metricsConfig: metricsConfig },
  // **Note:** This function merges passed data with existing values
  withMetricsConfigMixin(metricsConfig): { metricsConfig+: metricsConfig },
  // (string) Override the name of the chart
  withNameOverride(nameOverride): { nameOverride: nameOverride },
  // (string) Override the namespace the chart deploys to
  withNamespaceOverride(namespaceOverride): { namespaceOverride: namespaceOverride },
  withOpenreports(openreports): { openreports: openreports },
  // **Note:** This function merges passed data with existing values
  withOpenreportsMixin(openreports): { openreports+: openreports },
  withPrometheusRule(prometheusRule): { prometheusRule: prometheusRule },
  // **Note:** This function merges passed data with existing values
  withPrometheusRuleMixin(prometheusRule): { prometheusRule+: prometheusRule },
  withRbac(rbac): { rbac: rbac },
  // **Note:** This function merges passed data with existing values
  withRbacMixin(rbac): { rbac+: rbac },
  withReportsController(reportsController): { reportsController: reportsController },
  // **Note:** This function merges passed data with existing values
  withReportsControllerMixin(reportsController): { reportsController+: reportsController },
  withReportsServer(reportsServer): { reportsServer: reportsServer },
  // Values of the `reports-server` subchart.
  withReportsServer2(reportsServer): { 'reports-server': reportsServer },
  // Values of the `reports-server` subchart.
  //
  // **Note:** This function merges passed data with existing values
  withReportsServer2Mixin(reportsServer): { 'reports-server'+: reportsServer },
  // **Note:** This function merges passed data with existing values
  withReportsServerMixin(reportsServer): { reportsServer+: reportsServer },
  withTest(test): { test: test },
  // **Note:** This function merges passed data with existing values
  withTestMixin(test): { test+: test },
  withUpgrade(upgrade): { upgrade: upgrade },
  // **Note:** This function merges passed data with existing values
  withUpgradeMixin(upgrade): { upgrade+: upgrade },
  withWebhooksCleanup(webhooksCleanup): { webhooksCleanup: webhooksCleanup },
  // **Note:** This function merges passed data with existing values
  withWebhooksCleanupMixin(webhooksCleanup): { webhooksCleanup+: webhooksCleanup },
}
