# id: el primer "id" de la respuesta del envio. No es el "id" que esta dentro de "data".
# limit: mensajes por pagina, maximo 100.
curl -X GET "https://www.onurix.com/api/v1/messages-state?client=AQUI_SU_CLIENT_ID&key=AQUI_SU_KEY&id=AQUI_ID_DEL_ENVIO&limit=50"

# Pagina siguiente: repita la consulta con page igual al next_page de la ultima respuesta, hasta que next_page sea null.
# Una pagina puede llegar vacia y aun asi tener next_page.
# curl -X GET "https://www.onurix.com/api/v1/messages-state?client=AQUI_SU_CLIENT_ID&key=AQUI_SU_KEY&id=AQUI_ID_DEL_ENVIO&limit=50&page=AQUI_EL_NEXT_PAGE"
