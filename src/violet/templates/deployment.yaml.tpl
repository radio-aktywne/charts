apiVersion: apps/v1
kind: Deployment
metadata:
  {{- include "violet.deploymentMetadata" . | nindent 2 }}
spec:
  selector:
    matchLabels:
      {{- include "violet.selector" . | nindent 6 }}
  template:
    metadata:
      {{- include "violet.podMetadata" . | nindent 6 }}
    spec:
      containers:
        - name: {{ include "violet.containerName" . | quote }}
          image: "ghcr.io/radio-aktywne/apps/violet:{{ .Chart.AppVersion }}"
          imagePullPolicy: Always
          ports:
            - name: http
              protocol: TCP
              containerPort: {{ required "violet.server.port is required" ((.Values.violet).server).port | int }}
          envFrom:
            - configMapRef:
                name: {{ include "violet.configMapName" . | quote }}
          livenessProbe:
            httpGet:
              path: /api/ping
              port: http
            failureThreshold: 6
          readinessProbe:
            httpGet:
              path: /api/ping
              port: http
            failureThreshold: 6
          {{- with (.Values.container).spec }}
          {{- toYaml . | nindent 10 }}
          {{- end }}
      {{- with (.Values.pod).spec }}
      {{- toYaml . | nindent 6 }}
      {{- end }}
  {{- with (.Values.deployment).spec }}
  {{- toYaml . | nindent 2 }}
  {{- end }}
