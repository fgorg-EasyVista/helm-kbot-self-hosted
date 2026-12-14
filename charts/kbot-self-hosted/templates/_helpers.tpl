{{/*
URL of the api-authentication (tenant) service, used by the other services.
global.tenantServiceUrl overrides it; empty means the api-authentication Service in global.namespace.
*/}}
{{- define "kbot.tenantServiceUrl" -}}
{{- .Values.global.tenantServiceUrl | default (printf "http://api-authentication.%s.svc.cluster.local:5000/api/v1" .Values.global.namespace) -}}
{{- end -}}
