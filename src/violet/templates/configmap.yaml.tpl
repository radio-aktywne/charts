apiVersion: v1
kind: ConfigMap
metadata:
  {{- include "violet.configMapMetadata" . | nindent 2 }}
data:
  VIOLET__APIS__BEAVER__HOST: {{ required "violet.apis.beaver.host is required" (((.Values.violet).apis).beaver).host | quote }}
  VIOLET__APIS__BEAVER__PATH: {{ (((.Values.violet).apis).beaver).path | default "" | quote }}
  VIOLET__APIS__BEAVER__PORT: {{ (((.Values.violet).apis).beaver).port | int | default "" | quote }}
  VIOLET__APIS__BEAVER__SCHEME: {{ required "violet.apis.beaver.scheme is required" (((.Values.violet).apis).beaver).scheme | quote }}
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
  VIOLET__URLS__QUOKKA__HOST: {{ required "violet.urls.quokka.host is required" (((.Values.violet).urls).quokka).host | quote }}
  VIOLET__URLS__QUOKKA__MOUNT: {{ required "violet.urls.quokka.mount is required" (((.Values.violet).urls).quokka).mount | quote }}
  VIOLET__URLS__QUOKKA__PATH: {{ (((.Values.violet).urls).quokka).path | default "" | quote }}
  VIOLET__URLS__QUOKKA__PORT: {{ (((.Values.violet).urls).quokka).port | int | default "" | quote }}
  VIOLET__URLS__QUOKKA__SCHEME: {{ required "violet.urls.quokka.scheme is required" (((.Values.violet).urls).quokka).scheme | quote }}
