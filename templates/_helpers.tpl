{{/* -------------------------------------------------------------------
  Nomes completos dos recursos
------------------------------------------------------------------- */}}

{{- define "monitor-stack.prometheus.fullname" -}}
{{- printf "%s-prometheus" .Release.Name | trunc 63 | trimSuffix "-" -}}
{{- end }}

{{- define "monitor-stack.grafana.fullname" -}}
{{- printf "%s-grafana" .Release.Name | trunc 63 | trimSuffix "-" -}}
{{- end }}

{{- define "monitor-stack.alertmanager.fullname" -}}
{{- printf "%s-alertmanager" .Release.Name | trunc 63 | trimSuffix "-" -}}
{{- end }}

{{- define "monitor-stack.thanos.fullname" -}}
{{- printf "%s-thanos" .Release.Name | trunc 63 | trimSuffix "-" -}}
{{- end }}

{{/* -------------------------------------------------------------------
  Labels comuns
------------------------------------------------------------------- */}}

{{- define "monitor-stack.labels" -}}
app.kubernetes.io/name: {{ .Chart.Name }}
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/version: {{ .Chart.AppVersion }}
helm.sh/chart: {{ .Chart.Name }}-{{ .Chart.Version }}
{{- end }}

{{/* -------------------------------------------------------------------
  Selectors
------------------------------------------------------------------- */}}

{{- define "monitor-stack.prometheus.selectorLabels" -}}
app: prometheus
{{- end }}

{{- define "monitor-stack.grafana.selectorLabels" -}}
app: grafana
{{- end }}

{{- define "monitor-stack.alertmanager.selectorLabels" -}}
app: alertmanager
{{- end }}
