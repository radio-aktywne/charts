apiVersion: v1
kind: ConfigMap
metadata:
  {{- include "violet.configMapMetadata" . | nindent 2 }}
data:
  VIOLET__APIS__ICANHAZDADJOKE__HOST: {{ required "violet.apis.icanhazdadjoke.host is required" (((.Values.violet).apis).icanhazdadjoke).host | quote }}
  VIOLET__APIS__ICANHAZDADJOKE__PATH: {{ (((.Values.violet).apis).icanhazdadjoke).path | default "" | quote }}
  VIOLET__APIS__ICANHAZDADJOKE__PORT: {{ (((.Values.violet).apis).icanhazdadjoke).port | int | default "" | quote }}
  VIOLET__APIS__ICANHAZDADJOKE__SCHEME: {{ required "violet.apis.icanhazdadjoke.scheme is required" (((.Values.violet).apis).icanhazdadjoke).scheme | quote }}
  VIOLET__APIS__PEONY__HOST: {{ required "violet.apis.peony.host is required" (((.Values.violet).apis).peony).host | quote }}
  VIOLET__APIS__PEONY__PATH: {{ (((.Values.violet).apis).peony).path | default "" | quote }}
  VIOLET__APIS__PEONY__PORT: {{ (((.Values.violet).apis).peony).port | int | default "" | quote }}
  VIOLET__APIS__PEONY__SCHEME: {{ required "violet.apis.peony.scheme is required" (((.Values.violet).apis).peony).scheme | quote }}
  VIOLET__DEBUG: {{ required "violet.debug is required" (.Values.violet).debug | quote }}
  VIOLET__LOCALIZATION__LOCALES__DEFAULT: {{ required "violet.localization.locales.default is required" (((.Values.violet).localization).locales).default | quote }}
  VIOLET__SERVER__PORT: {{ required "violet.server.port is required" ((.Values.violet).server).port | int | quote }}
