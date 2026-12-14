{{/*
URL of the api-authentication (tenant) service, used by the other services.
Usage: include "kbot.tenantServiceUrl" (dict "root" $ "service" "apiFiles")
Order: <service>.tenantServiceUrl, then global.tenantServiceUrl, then the
api-authentication Service in global.namespace.
*/}}
{{- define "kbot.tenantServiceUrl" -}}
{{- $v := .root.Values -}}
{{- dig "tenantServiceUrl" "" (index $v .service | default dict) | default $v.global.tenantServiceUrl | default (printf "http://api-authentication.%s.svc.cluster.local:5000/api/v1" $v.global.namespace) -}}
{{- end -}}
