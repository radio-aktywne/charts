apiVersion: v1
kind: ConfigMap
metadata:
  {{- include "poppy.configMapMetadata" . | nindent 2 }}
data:
  POPPY__APIS__BEAVER__HOST: {{ required "poppy.apis.beaver.host is required" (((.Values.poppy).apis).beaver).host | quote }}
  POPPY__APIS__BEAVER__PATH: {{ (((.Values.poppy).apis).beaver).path | default "" | quote }}
  POPPY__APIS__BEAVER__PORT: {{ (((.Values.poppy).apis).beaver).port | int | default "" | quote }}
  POPPY__APIS__BEAVER__SCHEME: {{ required "poppy.apis.beaver.scheme is required" (((.Values.poppy).apis).beaver).scheme | quote }}
  POPPY__APIS__ICANHAZDADJOKE__HOST: {{ required "poppy.apis.icanhazdadjoke.host is required" (((.Values.poppy).apis).icanhazdadjoke).host | quote }}
  POPPY__APIS__ICANHAZDADJOKE__PATH: {{ (((.Values.poppy).apis).icanhazdadjoke).path | default "" | quote }}
  POPPY__APIS__ICANHAZDADJOKE__PORT: {{ (((.Values.poppy).apis).icanhazdadjoke).port | int | default "" | quote }}
  POPPY__APIS__ICANHAZDADJOKE__SCHEME: {{ required "poppy.apis.icanhazdadjoke.scheme is required" (((.Values.poppy).apis).icanhazdadjoke).scheme | quote }}
  POPPY__APIS__LORIS__HOST: {{ required "poppy.apis.loris.host is required" (((.Values.poppy).apis).loris).host | quote }}
  POPPY__APIS__LORIS__PATH: {{ (((.Values.poppy).apis).loris).path | default "" | quote }}
  POPPY__APIS__LORIS__PORT: {{ (((.Values.poppy).apis).loris).port | int | default "" | quote }}
  POPPY__APIS__LORIS__SCHEME: {{ required "poppy.apis.loris.scheme is required" (((.Values.poppy).apis).loris).scheme | quote }}
  POPPY__APIS__OCTOPUS__HOST: {{ required "poppy.apis.octopus.host is required" (((.Values.poppy).apis).octopus).host | quote }}
  POPPY__APIS__OCTOPUS__PATH: {{ (((.Values.poppy).apis).octopus).path | default "" | quote }}
  POPPY__APIS__OCTOPUS__PORT: {{ (((.Values.poppy).apis).octopus).port | int | default "" | quote }}
  POPPY__APIS__OCTOPUS__SCHEME: {{ required "poppy.apis.octopus.scheme is required" (((.Values.poppy).apis).octopus).scheme | quote }}
  POPPY__APIS__WHIP__HOST: {{ required "poppy.apis.whip.host is required" (((.Values.poppy).apis).whip).host | quote }}
  POPPY__APIS__WHIP__PATH: {{ (((.Values.poppy).apis).whip).path | default "" | quote }}
  POPPY__APIS__WHIP__PORT: {{ (((.Values.poppy).apis).whip).port | int | default "" | quote }}
  POPPY__APIS__WHIP__SCHEME: {{ required "poppy.apis.whip.scheme is required" (((.Values.poppy).apis).whip).scheme | quote }}
  POPPY__DEBUG: {{ required "poppy.debug is required" (.Values.poppy).debug | quote }}
  POPPY__IDENTITY__USERS__DEBUG__ID: {{ required "poppy.identity.users.debug.id is required" ((((.Values.poppy).identity).users).debug).id | quote }}
  POPPY__IDENTITY__USERS__DEBUG__TRAITS__LOCALES__PREFERRED: {{ ((((((.Values.poppy).identity).users).debug).traits).locales).preferred | default "" | quote }}
  POPPY__IDENTITY__USERS__DEBUG__TRAITS__NAMES__DISPLAY: {{ required "poppy.identity.users.debug.traits.names.display is required" ((((((.Values.poppy).identity).users).debug).traits).names).display | quote }}
  POPPY__IDENTITY__USERS__DEBUG__TRAITS__PICTURES__PROFILE__URL: {{ (((((((.Values.poppy).identity).users).debug).traits).pictures).profile).url | default "" | quote }}
  POPPY__LOCALIZATION__LOCALES__DEFAULT: {{ required "poppy.localization.locales.default is required" (((.Values.poppy).localization).locales).default | quote }}
  POPPY__SERVER__PORT: {{ required "poppy.server.port is required" ((.Values.poppy).server).port | int | quote }}
  POPPY__SRT__OCTOPUS__HOST: {{ required "poppy.srt.octopus.host is required" (((.Values.poppy).srt).octopus).host | quote }}
  POPPY__SRT__OCTOPUS__LATENCY: {{ required "poppy.srt.octopus.latency is required" (((.Values.poppy).srt).octopus).latency | quote }}
  POPPY__SRT__OCTOPUS__PORT: {{ required "poppy.srt.octopus.port is required" (((.Values.poppy).srt).octopus).port | int | quote }}
  POPPY__URLS__ORCHID__HOST: {{ required "poppy.urls.orchid.host is required" (((.Values.poppy).urls).orchid).host | quote }}
  POPPY__URLS__ORCHID__PATH: {{ (((.Values.poppy).urls).orchid).path | default "" | quote }}
  POPPY__URLS__ORCHID__PORT: {{ (((.Values.poppy).urls).orchid).port | int | default "" | quote }}
  POPPY__URLS__ORCHID__SCHEME: {{ required "poppy.urls.orchid.scheme is required" (((.Values.poppy).urls).orchid).scheme | quote }}
  POPPY__URLS__SUNFLOWER__HOST: {{ required "poppy.urls.sunflower.host is required" (((.Values.poppy).urls).sunflower).host | quote }}
  POPPY__URLS__SUNFLOWER__PATH: {{ (((.Values.poppy).urls).sunflower).path | default "" | quote }}
  POPPY__URLS__SUNFLOWER__PORT: {{ (((.Values.poppy).urls).sunflower).port | int | default "" | quote }}
  POPPY__URLS__SUNFLOWER__SCHEME: {{ required "poppy.urls.sunflower.scheme is required" (((.Values.poppy).urls).sunflower).scheme | quote }}
