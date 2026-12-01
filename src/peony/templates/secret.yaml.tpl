apiVersion: v1
kind: Secret
metadata:
  {{- include "peony.secretMetadata" . | nindent 2 }}
stringData:
  PEONY__JADE__S3__PASSWORD: {{ required "peony.jade.s3.password is required" (((.Values.peony).jade).s3).password | quote }}
  PEONY__JADE__S3__USER: {{ required "peony.jade.s3.user is required" (((.Values.peony).jade).s3).user | quote }}
  PEONY__SECRET: {{ required "peony.secret is required" (.Values.peony).secret | quote }}
  PEONY__ZIRCON__SQL__PASSWORD: {{ required "peony.zircon.sql.password is required" (((.Values.peony).zircon).sql).password | quote }}
