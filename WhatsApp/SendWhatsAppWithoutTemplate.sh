curl --location --globoff 'https://www.onurix.com/api/v1/whatsapp/send/no-template?key=AQUI_SU_SECRET_KEY&client=AQUI_SU_CLIENT_ID&phone-sender-id=AQUI_EL_ID_DEL_NUMERO_DE_TELEFONO_REMITENTE' --header 'Content-Type: application/json' --data '{"phone":"AQUI_EL_TELEFONO_DESTINO","message":{"type":"text","value":"AQUI_EL_MENSAJE"}}'

# Para enviar un archivo, use esta peticion. Tipos: "image", "document", "video" o "audio".
# - link: o "meta_media_id" con el ID de un archivo ya subido a Meta, nunca ambos
# - filename: solo para "document", donde es obligatorio
# - caption: opcional, hasta 1024 caracteres. No aplica a "audio"
# curl --location --globoff 'https://www.onurix.com/api/v1/whatsapp/send/no-template?key=AQUI_SU_SECRET_KEY&client=AQUI_SU_CLIENT_ID&phone-sender-id=AQUI_EL_ID_DEL_NUMERO_DE_TELEFONO_REMITENTE' --header 'Content-Type: application/json' --data '{"phone":"AQUI_EL_TELEFONO_DESTINO","message":{"type":"document","value":{"link":"AQUI_URL_HTTPS_PUBLICA_DEL_ARCHIVO","filename":"AQUI_NOMBRE_DEL_ARCHIVO.pdf","caption":"AQUI_TEXTO_QUE_ACOMPANA_AL_ARCHIVO"}}}'
