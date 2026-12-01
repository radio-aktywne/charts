apiVersion: apps/v1
kind: Deployment
metadata:
  {{- include "peony.deploymentMetadata" . | nindent 2 }}
spec:
  selector:
    matchLabels:
      {{- include "peony.selector" . | nindent 6 }}
  template:
    metadata:
      {{- include "peony.podMetadata" . | nindent 6 }}
    spec:
      containers:
        - name: {{ include "peony.containerName" . | quote }}
          image: "ghcr.io/radio-aktywne/apps/peony:{{ .Chart.AppVersion }}"
          imagePullPolicy: Always
          ports:
            - name: http
              protocol: TCP
              containerPort: {{ required "peony.server.port is required" ((.Values.peony).server).port | int }}
          envFrom:
            - configMapRef:
                name: {{ include "peony.configMapName" . | quote }}
            - secretRef:
                name: {{ include "peony.secretName" . | quote }}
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
