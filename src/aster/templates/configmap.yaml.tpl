apiVersion: v1
kind: ConfigMap
metadata:
  {{- include "aster.configMapMetadata" . | nindent 2 }}
data:
  ASTER__APIS__DINGO__HOST: {{ required "aster.apis.dingo.host is required" (((.Values.aster).apis).dingo).host | quote }}
  ASTER__APIS__DINGO__PATH: {{ (((.Values.aster).apis).dingo).path | default "" | quote }}
  ASTER__APIS__DINGO__PORT: {{ (((.Values.aster).apis).dingo).port | int | default "" | quote }}
  ASTER__APIS__DINGO__SCHEME: {{ required "aster.apis.dingo.scheme is required" (((.Values.aster).apis).dingo).scheme | quote }}
  ASTER__APIS__ICANHAZDADJOKE__HOST: {{ required "aster.apis.icanhazdadjoke.host is required" (((.Values.aster).apis).icanhazdadjoke).host | quote }}
  ASTER__APIS__ICANHAZDADJOKE__PATH: {{ (((.Values.aster).apis).icanhazdadjoke).path | default "" | quote }}
  ASTER__APIS__ICANHAZDADJOKE__PORT: {{ (((.Values.aster).apis).icanhazdadjoke).port | int | default "" | quote }}
  ASTER__APIS__ICANHAZDADJOKE__SCHEME: {{ required "aster.apis.icanhazdadjoke.scheme is required" (((.Values.aster).apis).icanhazdadjoke).scheme | quote }}
  ASTER__APIS__PELICAN__HOST: {{ required "aster.apis.pelican.host is required" (((.Values.aster).apis).pelican).host | quote }}
  ASTER__APIS__PELICAN__PATH: {{ (((.Values.aster).apis).pelican).path | default "" | quote }}
  ASTER__APIS__PELICAN__PORT: {{ (((.Values.aster).apis).pelican).port | int | default "" | quote }}
  ASTER__APIS__PELICAN__SCHEME: {{ required "aster.apis.pelican.scheme is required" (((.Values.aster).apis).pelican).scheme | quote }}
  ASTER__DEBUG: {{ required "aster.debug is required" (.Values.aster).debug | quote }}
  ASTER__IDENTITY__USERS__DEBUG__ID: {{ required "aster.identity.users.debug.id is required" ((((.Values.aster).identity).users).debug).id | quote }}
  ASTER__IDENTITY__USERS__DEBUG__TRAITS__LOCALES__PREFERRED: {{ ((((((.Values.aster).identity).users).debug).traits).locales).preferred | default "" | quote }}
  ASTER__IDENTITY__USERS__DEBUG__TRAITS__NAMES__DISPLAY: {{ required "aster.identity.users.debug.traits.names.display is required" ((((((.Values.aster).identity).users).debug).traits).names).display | quote }}
  ASTER__IDENTITY__USERS__DEBUG__TRAITS__PICTURES__PROFILE__URL: {{ (((((((.Values.aster).identity).users).debug).traits).pictures).profile).url | default "" | quote }}
  ASTER__LOCALIZATION__LOCALES__DEFAULT: {{ required "aster.localization.locales.default is required" (((.Values.aster).localization).locales).default | quote }}
  ASTER__SERVER__PORT: {{ required "aster.server.port is required" ((.Values.aster).server).port | int | quote }}
  ASTER__URLS__ORCHID__HOST: {{ required "aster.urls.orchid.host is required" (((.Values.aster).urls).orchid).host | quote }}
  ASTER__URLS__ORCHID__PATH: {{ (((.Values.aster).urls).orchid).path | default "" | quote }}
  ASTER__URLS__ORCHID__PORT: {{ (((.Values.aster).urls).orchid).port | int | default "" | quote }}
  ASTER__URLS__ORCHID__SCHEME: {{ required "aster.urls.orchid.scheme is required" (((.Values.aster).urls).orchid).scheme | quote }}
  ASTER__URLS__SUNFLOWER__HOST: {{ required "aster.urls.sunflower.host is required" (((.Values.aster).urls).sunflower).host | quote }}
  ASTER__URLS__SUNFLOWER__PATH: {{ (((.Values.aster).urls).sunflower).path | default "" | quote }}
  ASTER__URLS__SUNFLOWER__PORT: {{ (((.Values.aster).urls).sunflower).port | int | default "" | quote }}
  ASTER__URLS__SUNFLOWER__SCHEME: {{ required "aster.urls.sunflower.scheme is required" (((.Values.aster).urls).sunflower).scheme | quote }}
