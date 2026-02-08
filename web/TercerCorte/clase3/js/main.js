function get_data(data_type){
    let base_url = "https://proyectomonitoreo.deibioctavio.com/api/getFileListByExtension_json/";

    fetch(base_url + data_type)
    .then((response) => response.text())
    .then((result) => console.log(result))
    .catch((error) => console.error(error));
}