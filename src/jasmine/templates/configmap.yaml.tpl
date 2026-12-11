apiVersion: v1
kind: ConfigMap
metadata:
  {{- include "jasmine.configMapMetadata" . | nindent 2 }}
data:
  JASMINE__APIS__BEAVER__HOST: {{ required "jasmine.apis.beaver.host is required" (((.Values.jasmine).apis).beaver).host | quote }}
  JASMINE__APIS__BEAVER__PATH: {{ (((.Values.jasmine).apis).beaver).path | default "" | quote }}
  JASMINE__APIS__BEAVER__PORT: {{ (((.Values.jasmine).apis).beaver).port | int | default "" | quote }}
  JASMINE__APIS__BEAVER__SCHEME: {{ required "jasmine.apis.beaver.scheme is required" (((.Values.jasmine).apis).beaver).scheme | quote }}
  JASMINE__APIS__ICANHAZDADJOKE__HOST: {{ required "jasmine.apis.icanhazdadjoke.host is required" (((.Values.jasmine).apis).icanhazdadjoke).host | quote }}
  JASMINE__APIS__ICANHAZDADJOKE__PATH: {{ (((.Values.jasmine).apis).icanhazdadjoke).path | default "" | quote }}
  JASMINE__APIS__ICANHAZDADJOKE__PORT: {{ (((.Values.jasmine).apis).icanhazdadjoke).port | int | default "" | quote }}
  JASMINE__APIS__ICANHAZDADJOKE__SCHEME: {{ required "jasmine.apis.icanhazdadjoke.scheme is required" (((.Values.jasmine).apis).icanhazdadjoke).scheme | quote }}
  JASMINE__APIS__NUMBAT__HOST: {{ required "jasmine.apis.numbat.host is required" (((.Values.jasmine).apis).numbat).host | quote }}
  JASMINE__APIS__NUMBAT__PATH: {{ (((.Values.jasmine).apis).numbat).path | default "" | quote }}
  JASMINE__APIS__NUMBAT__PORT: {{ (((.Values.jasmine).apis).numbat).port | int | default "" | quote }}
  JASMINE__APIS__NUMBAT__SCHEME: {{ required "jasmine.apis.numbat.scheme is required" (((.Values.jasmine).apis).numbat).scheme | quote }}
  JASMINE__DEBUG: {{ required "jasmine.debug is required" (.Values.jasmine).debug | quote }}
  JASMINE__IDENTITY__USERS__DEBUG__ID: {{ required "jasmine.identity.users.debug.id is required" ((((.Values.jasmine).identity).users).debug).id | quote }}
  JASMINE__IDENTITY__USERS__DEBUG__TRAITS__LOCALES__PREFERRED: {{ ((((((.Values.jasmine).identity).users).debug).traits).locales).preferred | default "" | quote }}
  JASMINE__IDENTITY__USERS__DEBUG__TRAITS__NAMES__DISPLAY: {{ required "jasmine.identity.users.debug.traits.names.display is required" ((((((.Values.jasmine).identity).users).debug).traits).names).display | quote }}
  JASMINE__IDENTITY__USERS__DEBUG__TRAITS__PICTURES__PROFILE__URL: {{ (((((((.Values.jasmine).identity).users).debug).traits).pictures).profile).url | default "" | quote }}
  JASMINE__LOCALIZATION__LOCALES__DEFAULT: {{ required "jasmine.localization.locales.default is required" (((.Values.jasmine).localization).locales).default | quote }}
  JASMINE__SERVER__PORT: {{ required "jasmine.server.port is required" ((.Values.jasmine).server).port | int | quote }}
  JASMINE__URLS__ORCHID__HOST: {{ required "jasmine.urls.orchid.host is required" (((.Values.jasmine).urls).orchid).host | quote }}
  JASMINE__URLS__ORCHID__PATH: {{ (((.Values.jasmine).urls).orchid).path | default "" | quote }}
  JASMINE__URLS__ORCHID__PORT: {{ (((.Values.jasmine).urls).orchid).port | int | default "" | quote }}
  JASMINE__URLS__ORCHID__SCHEME: {{ required "jasmine.urls.orchid.scheme is required" (((.Values.jasmine).urls).orchid).scheme | quote }}
  JASMINE__URLS__SUNFLOWER__HOST: {{ required "jasmine.urls.sunflower.host is required" (((.Values.jasmine).urls).sunflower).host | quote }}
  JASMINE__URLS__SUNFLOWER__PATH: {{ (((.Values.jasmine).urls).sunflower).path | default "" | quote }}
  JASMINE__URLS__SUNFLOWER__PORT: {{ (((.Values.jasmine).urls).sunflower).port | int | default "" | quote }}
  JASMINE__URLS__SUNFLOWER__SCHEME: {{ required "jasmine.urls.sunflower.scheme is required" (((.Values.jasmine).urls).sunflower).scheme | quote }}
