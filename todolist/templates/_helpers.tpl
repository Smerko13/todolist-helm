{{- define "todolist.chart" -}}
{{- printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" -}}
{{- end -}}

{{- define "todolist.commonLabels" -}}
helm.sh/chart: {{ include "todolist.chart" . }}
app.kubernetes.io/name: {{ .Chart.Name }}
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end -}}

{{- define "todolist.configMapName" -}}todolist-config{{- end -}}
{{- define "todolist.secretName" -}}todolist-secret{{- end -}}

{{- define "todolist.dbServiceName" -}}
{{- default "backend" .Values.env.MYSQL_HOST -}}
{{- end -}}

{{- define "todolist.dbHeadlessServiceName" -}}mariadb-headless{{- end -}}
{{- define "todolist.dbStatefulSetName" -}}mariadb{{- end -}}

{{- define "todolist.frontendDeploymentName" -}}todolist-app{{- end -}}
{{- define "todolist.frontendServiceName" -}}todolist-service{{- end -}}

{{- define "todolist.apiName" -}}todo-api{{- end -}}
{{- define "todolist.webuiName" -}}todolist-vue{{- end -}}

{{- define "todolist.titleImageConfigMapName" -}}title-image-config{{- end -}}
