apiVersion: v1
kind: Service
metadata:
  {{- include "peony.serviceMetadata" . | nindent 2 }}
spec:
  selector:
    {{- include "peony.selector" . | nindent 4 }}
  ports:
    - name: http
      protocol: TCP
      port: {{ required "service.port is required" (.Values.service).port | int }}
      targetPort: http
  {{- with (.Values.service).spec }}
  {{- toYaml . | nindent 2 }}
  {{- end }}
