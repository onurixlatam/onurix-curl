# Ejemplos de Cliente API de Onurix con cURL (Shell Script)

[![CI](https://github.com/onurixlatam/onurix-curl/actions/workflows/ci.yml/badge.svg)](https://github.com/onurixlatam/onurix-curl/actions/workflows/ci.yml)
[![Importar en Postman](https://img.shields.io/badge/Postman-Importar_colección-FF6C37?style=flat&logo=postman&logoColor=white)](https://github.com/onurixlatam/postman#-installation)

[![Shell Script](https://img.shields.io/badge/Shell_Script-4.0+-121011?style=flat&logo=gnu-bash&logoColor=white)](https://www.gnu.org/software/bash/)
[![cURL](https://img.shields.io/badge/cURL-7.0+-000000?style=flat&logo=curl&logoColor=white)](https://curl.se/)

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg?style=flat)](https://opensource.org/licenses/MIT)

![Onurix Logo](https://cdn.onurix.com/web/assets/img/logo50.png)

Este repositorio contiene ejemplos de código en Shell Script utilizando `cURL` para interactuar con la **API de Onurix**. Está diseñado para ayudarte a integrar fácilmente los servicios de Onurix (SMS, Llamadas, WhatsApp, etc.) en tus aplicaciones o scripts de shell.

## 📋 Tabla de Contenido

- [Ejemplos de Cliente API de Onurix con cURL (Shell Script)](#ejemplos-de-cliente-api-de-onurix-con-curl-shell-script)
  - [📋 Tabla de Contenido](#-tabla-de-contenido)
  - [⚙️ Prerrequisitos](#️-prerrequisitos)
  - [📂 Estructura del Repositorio](#-estructura-del-repositorio)
    - [Calls](#calls)
    - [General](#general)
    - [Groups and Contacts](#groups-and-contacts)
    - [SMS](#sms)
    - [URL](#url)
    - [WhatsApp](#whatsapp)
  - [📖 Uso](#-uso)
  - [⚙️ Configuración de Parámetros](#️-configuración-de-parámetros)
    - [Credenciales de Autenticación (Obligatorias) `POST o GET`](#credenciales-de-autenticación-obligatorias-post-o-get)
    - [Parámetros Comunes](#parámetros-comunes)
    - [Parámetros Específicos](#parámetros-específicos)
    - [Ejemplo de Petición para `sms/SendSMS.sh`](#ejemplo-de-petición-para-smssendsmssh)
    - [Ejemplo de petición para `whatsapp/WhatsAppGeneralSend.sh`](#ejemplo-de-petición-para-whatsappwhatsappgeneralsendsh)
  - [🧪 Probar sin código con Postman](#-probar-sin-código-con-postman)
  - [📚 Documentación Completa de la API](#-documentación-completa-de-la-api)
  - [📄 Licencia](#-licencia)
  - [📞 Soporte](#-soporte)

## ⚙️ Prerrequisitos

Antes de empezar, asegúrate de tener instalado lo siguiente:
- **cURL** (generalmente preinstalado en sistemas Unix/Linux y macOS)
- Un entorno de **Shell Script** (Bash, Zsh, etc.)

## 📂 Estructura del Repositorio

Los ejemplos de código están organizados en carpetas que corresponden a las diferentes categorías de la API de Onurix. Las peticiones a la API se realizan comúnmente mediante `HTTP POST` o `GET`. Para los envíos de WhatsApp, es necesario enviar los datos en formato `JSON`.

A continuación, se detalla cada endpoint de ejemplo y el método HTTP que utiliza:

### Calls
| Archivo          | Método | Descripción                                                             |
| :--------------- | :----- | :---------------------------------------------------------------------- |
| `SendCall.sh`    | `POST` | Genera una llamada con un mensaje de voz.                               |
| `SendCALL2FA.sh` | `POST` | Genera y entrega un código de verificación 2FA a través de una llamada. |

### General
| Archivo                  | Método | Descripción                                                   |
| :----------------------- | :----- | :------------------------------------------------------------ |
| `Balance.sh`             | `GET`  | Consulta el saldo de créditos de la cuenta.                   |
| `Security.sh`            | `POST` | Bloquea un número de teléfono para no recibir comunicaciones. |
| `VerificationCode2FA.sh` | `POST` | Realiza la verificación de un código 2FA.                     |
| `VerificationMessage.sh` | `GET`  | Consulta el estado de los mensajes de un envío, página por página. |

### Groups and Contacts
| Archivo                         | Método | Descripción                              |
| :------------------------------ | :----- | :--------------------------------------- |
| `AssociateContactToGroup.sh`    | `POST` | Asocia un contacto a un grupo.           |
| `ContactCreate.sh`              | `POST` | Crea un nuevo contacto.                  |
| `ContactDelete.sh`              | `DELETE` | Elimina un contacto.                     |
| `ContactGroupList.sh`           | `GET`  | Lista los contactos de un grupo.         |
| `ContactUpdate.sh`              | `POST` | Actualiza la información de un contacto. |
| `DissasociateContactToGroup.sh` | `DELETE` | Desasocia un contacto de un grupo.       |
| `GroupCreate.sh`                | `POST` | Crea un nuevo grupo de contactos.        |
| `GroupDelete.sh`                | `DELETE` | Elimina un grupo de contactos.           |
| `GroupList.sh`                  | `GET`  | Lista todos los grupos de la cuenta.     |
| `GroupUpdate.sh`                | `POST` | Actualiza el nombre de un grupo.         |

### SMS
| Archivo         | Método | Descripción                                                        |
| :-------------- | :----- | :----------------------------------------------------------------- |
| `SendSMS.sh`    | `POST` | Envía un mensaje de texto (SMS).                                   |
| `SendSMS2FA.sh` | `POST` | Envía un mensaje de texto (SMS) con un código de verificación 2FA. |

### URL
| Archivo           | Método | Descripción                                |
| :---------------- | :----- | :----------------------------------------- |
| `Statistics.sh`   | `POST` | Obtiene las estadísticas de una URL corta. |
| `URLShortener.sh` | `POST` | Crea una URL corta.                        |

### WhatsApp
| Archivo                          | Método        | Descripción                                                     |
| :------------------------------- | :------------ | :-------------------------------------------------------------- |
| `SendWhatsApp2FA.sh`             | `POST (JSON)` | Envía un mensaje de WhatsApp con un código de verificación 2FA. |
| `WhatsAppGeneralSend.sh`         | `POST (JSON)` | Envía un mensaje de WhatsApp usando una plantilla.              |
| `SendWhatsAppWithoutTemplate.sh` | `POST (JSON)` | Envía un mensaje de WhatsApp sin usar una plantilla: texto, imagen, documento, video o audio. |

## 📖 Uso

1.  **Clona el repositorio:**
    ```bash
    git clone https://github.com/onurixlatam/onurix-curl.git
    cd onurix-curl
    ```

2.  **Navega al archivo** del endpoint que deseas utilizar (ej. `sms/SendSMS.sh`).

3.  **Edita el archivo** y reemplaza los valores de los placeholders como se explica en la sección de [Configuración de Parámetros](#️-configuración-de-parámetros).

4.  **Asegúrate de que el script sea ejecutable** (si no lo es):
    ```bash
    chmod +x sms/SendSMS.sh
    ```

5.  **Ejecuta el script** desde tu terminal:
    ```bash
    ./sms/SendSMS.sh
    ```

6.  **Verifica la respuesta** que se imprimirá en la consola.

## ⚙️ Configuración de Parámetros

Para usar los ejemplos, necesitas reemplazar los valores de los placeholders (`AQUI_...`) con tus datos reales. A continuación, se detallan los parámetros que encontrarás en los scripts:

### Credenciales de Autenticación (Obligatorias) `POST o GET`

| Parámetro | Descripción                                                               |
| :-------- | :------------------------------------------------------------------------ |
| `client`  | Tu ID de Cliente. Lo encuentras en tu panel de Onurix en `Seguridad API`. |
| `key`     | Tu Llave de API. La encuentras en tu panel de Onurix en `Seguridad API`.  |

### Parámetros Comunes

| Parámetro  | Descripción                                                                 | Ejemplo                                      |
| :--------- | :-------------------------------------------------------------------------- | :------------------------------------------- |
| `phone`    | Número de teléfono de destino. Para múltiples números, sepáralos por comas. | `573001234567` o `573001234567,573001234568` |
| `name`     | Nombre para un contacto o grupo.                                            | `Mi Grupo`                                   |
| `lastname` | Apellido para un contacto.                                                  | `Pérez`                                      |
| `email`    | Correo electrónico de un contacto.                                          | `ejemplo@email.com`                          |
| `id`       | ID de un recurso (envío, contacto, grupo).                                  | `12345`                                      |
| `group-id` | ID de un grupo.                                                             | `6789`                                       |
| `groups`   | IDs de grupos separados por comas.                                          | `1,2,3`                                      |
| `app-name` | Nombre de la aplicación 2FA creada en Onurix.                               | `MiApp`                                      |

### Parámetros Específicos

| Servicio     | Parámetro            | Descripción                                           |
| :----------- | :------------------- | :---------------------------------------------------- |
| **SMS**      | `sms`                | Contenido del mensaje de texto a enviar.              |
| **SMS**      | `is-transactional`   | (Opcional) `1` (por defecto): mensaje transaccional. `0`: mensaje comercial; los números inscritos en el Registro de Números Excluidos (RNE) que no aceptan SMS se rechazan con el error `1010`. |
| **Estado del mensaje** | `id` | ID del envío: el primer `id` de la respuesta del envío, no el que está dentro de `data`. |
| **Estado del mensaje** | `limit` | (Opcional) Mensajes por página, máximo `100`. |
| **Estado del mensaje** | `page` | (Opcional) El `next_page` de la respuesta anterior. Repite hasta que sea `null`. |
| **Llamadas** | `message`            | Mensaje que se reproducirá en la llamada.             |
| **Llamadas** | `voice`              | Voz a usar en la llamada (ej. `Mariana`, `Penelope`). |
| **Llamadas** | `audio-code`         | ID de un audio previamente cargado en la plataforma.  |
| **URL**      | `url-long`           | La URL original que deseas acortar.                   |
| **URL**      | `alias`              | (Opcional) Alias personalizado para la URL corta.     |
| **WhatsApp** | `template-id`        | ID de la plantilla de WhatsApp aprobada por Meta.     |
| **WhatsApp** | `data`               | Un objeto JSON con los valores para la plantilla.     |
| **WhatsApp** | `phone-sender-id`    | ID del número remitente registrado en Meta.           |
| **WhatsApp** | `message`            | Objeto JSON con el tipo (`text`, `image`, `document`, `video` o `audio`) y el valor del mensaje. Para un archivo, el valor es un objeto con `link` o `meta_media_id`. |

### Ejemplo de Petición para `sms/SendSMS.sh`

```bash
curl --location 'https://www.onurix.com/api/v1/sms/send' \
--form 'client="1"' \
--form 'key="********************"' \
--form 'phone="30012345678"' \
--form 'sms="Este es un mensaje de prueba del API de Onurix.com"' \
--form 'is-transactional="1"'
```

Con `is-transactional="0"` el mensaje se envía como comercial.

### Ejemplo de petición para `whatsapp/WhatsAppGeneralSend.sh`

```bash
curl --location 'https://www.onurix.com/api/v1/whatsapp/send?key=************&client=1&template-id=123546&phone-sender-id=AQUI_EL_ID_DEL_NUMERO_DE_TELEFONO_REMITENTE' \
--header 'Content-Type: application/json' \
--data '{ "phones": "30012345678", "header": { "1": { "type": "image", "value": { "link": "https://tudominio.com/archivo-video.mp4" } } }, "body": { "1": { "type": "text", "value": "" }, "2": { "type": "text", "value": "" } }, "button": {} }'
```

## 🧪 Probar sin código con Postman

¿Quieres probar la API antes de escribir código? Importa la colección oficial de Postman, que trae todos los endpoints listos:

1. Abre Postman (aplicación de escritorio o [versión web](https://web.postman.co/)).
2. Haz clic en **Import**.
3. Pega este enlace y haz clic en **Import**:
   ```
   https://raw.githubusercontent.com/onurixlatam/postman/main/Onurix-API.postman_collection.json
   ```
4. Guarda tus credenciales en el **Vault** de Postman (botón *Vault*, abajo a la derecha) como `onurix_client_id` y `onurix_key`.

Más detalles en el repositorio [onurixlatam/postman](https://github.com/onurixlatam/postman).

## 📚 Documentación Completa de la API


Para obtener una descripción detallada de todos los endpoints, parámetros y respuestas de la API, por favor consulta nuestra documentación oficial en [https://docs.onurix.com/](https://docs.onurix.com/).

## 📄 Licencia

Este proyecto está bajo la Licencia MIT.

## 📞 Soporte

Para soporte y preguntas, no dudes en contactarnos:
- **Email**: soporte@onurix.com
- **Website**: [https://onurix.com](https://onurix.com)
