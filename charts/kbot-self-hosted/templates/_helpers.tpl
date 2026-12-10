{{/*
Name of the ServiceAccount the pods run as. Empty when global.serviceAccount
neither creates one nor names an existing one; the pods then use the
namespace's default ServiceAccount as before.
*/}}
{{- define "kbot.serviceAccountName" -}}
{{- $sa := .Values.global.serviceAccount | default dict -}}
{{- if $sa.create -}}
{{- $sa.name | default "kbot-self-hosted" -}}
{{- else -}}
{{- $sa.name | default "" -}}
{{- end -}}
{{- end -}}
