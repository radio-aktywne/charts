apiVersion: v1
kind: ConfigMap
metadata:
  {{- include "peony.configMapMetadata" . | nindent 2 }}
data:
  PEONY__APIS__BEAVER__HOST: {{ required "peony.apis.beaver.host is required" (((.Values.peony).apis).beaver).host | quote }}
  PEONY__APIS__BEAVER__PATH: {{ (((.Values.peony).apis).beaver).path | default "" | quote }}
  PEONY__APIS__BEAVER__PORT: {{ (((.Values.peony).apis).beaver).port | int | default "" | quote }}
  PEONY__APIS__BEAVER__SCHEME: {{ required "peony.apis.beaver.scheme is required" (((.Values.peony).apis).beaver).scheme | quote }}
  PEONY__DEBUG: {{ required "peony.debug is required" (.Values.peony).debug | quote }}
  PEONY__IDENTITY__USERS__DEBUG__ID: {{ required "peony.identity.users.debug.id is required" ((((.Values.peony).identity).users).debug).id | quote }}
  PEONY__IDENTITY__USERS__DEBUG__TRAITS__LOCALES__PREFERRED: {{ ((((((.Values.peony).identity).users).debug).traits).locales).preferred | default "" | quote }}
  PEONY__IDENTITY__USERS__DEBUG__TRAITS__NAMES__DISPLAY: {{ required "peony.identity.users.debug.traits.names.display is required" ((((((.Values.peony).identity).users).debug).traits).names).display | quote }}
  PEONY__IDENTITY__USERS__DEBUG__TRAITS__PICTURES__PROFILE__URL: {{ (((((((.Values.peony).identity).users).debug).traits).pictures).profile).url | default "" | quote }}
  PEONY__JADE__S3__HOST: {{ required "peony.jade.s3.host is required" (((.Values.peony).jade).s3).host | quote }}
  PEONY__JADE__S3__PORT: {{ (((.Values.peony).jade).s3).port | int | default "" | quote }}
  PEONY__JADE__S3__SECURE: {{ required "peony.jade.s3.secure is required" (((.Values.peony).jade).s3).secure | quote }}
  PEONY__LOCALIZATION__LOCALES__DEFAULT: {{ required "peony.localization.locales.default is required" (((.Values.peony).localization).locales).default | quote }}
  PEONY__SERVER__PORT: {{ required "peony.server.port is required" ((.Values.peony).server).port | int | quote }}
  PEONY__UPLOADS__LIMIT: {{ required "peony.uploads.limit is required" ((.Values.peony).uploads).limit | int | quote }}
  PEONY__URLS__PUBLIC: {{ required "peony.urls.public is required" ((.Values.peony).urls).public | join "," | quote }}
  PEONY__ZIRCON__SQL__HOST: {{ required "peony.zircon.sql.host is required" (((.Values.peony).zircon).sql).host | quote }}
  PEONY__ZIRCON__SQL__PORT: {{ required "peony.zircon.sql.port is required" (((.Values.peony).zircon).sql).port | int | quote }}
